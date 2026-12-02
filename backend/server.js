const express = require('express');
const mysql = require('mysql2/promise');
const cors = require('cors');
const path = require('path');
const crypto = require('crypto');
const nodemailer = require('nodemailer');
const { validate } = require('deep-email-validator');
require('dotenv').config();

const app = express();
app.use(cors());
app.use(express.json());

// Prevent browser Back-Forward Cache (bfcache) on all HTML pages so Back button cannot bypass logout
app.use((req, res, next) => {
    if (req.path.endsWith('.html') || req.path === '/') {
        res.set('Cache-Control', 'no-store, no-cache, must-revalidate, private');
        res.set('Pragma', 'no-cache');
        res.set('Expires', '0');
    }
    next();
});

// Serve welcome.html as the default landing page before login
app.get('/', (req, res) => {
    res.sendFile(path.join(__dirname, '../frontend/welcome.html'));
});

// Serve static 3D models, images, and frontend HTML pages
app.use('/public', express.static(path.join(__dirname, '../frontend/public')));
app.use(express.static(path.join(__dirname, '../frontend')));

// MySQL Connection Pool
const pool = mysql.createPool({
    host: process.env.DB_HOST || 'localhost',
    user: process.env.DB_USER || 'root',
    password: process.env.DB_PASSWORD,
    database: process.env.DB_NAME || 'museum_db',
    waitForConnections: true,
    connectionLimit: 10
});

// Gmail SMTP Transporter (Sender account only)
const transporter = nodemailer.createTransport({
    service: 'gmail',
    auth: {
        user: process.env.SMTP_EMAIL,
        pass: process.env.SMTP_APP_PASSWORD
    }
});

// In-memory OTP store: email -> { otp, expiresAt }
const otpStore = new Map();

// Helper: Secure Salted Scrypt Password Hashing
function hashPassword(password) {
    const salt = crypto.randomBytes(16).toString('hex');
    const hash = crypto.scryptSync(password, salt, 64).toString('hex');
    return `${salt}:${hash}`;
}

function verifyPassword(password, storedHash) {
    if (!storedHash || !storedHash.includes(':')) return false;
    const [salt, key] = storedHash.split(':');
    const hashBuffer = crypto.scryptSync(password, salt, 64);
    const keyBuffer = Buffer.from(key, 'hex');
    if (hashBuffer.length !== keyBuffer.length) return false;
    return crypto.timingSafeEqual(hashBuffer, keyBuffer);
}

// Real Domain & Format Verification (OTP proves actual inbox ownership; validateSMTP disabled to avoid ISP port 25 blocks)
async function verifyGenuineEmail(email) {
    const result = await validate({
        email: email,
        validateRegex: true,
        validateMx: true,
        validateTypo: true,
        validateDisposable: true,
        validateSMTP: false
    });

    if (!result.valid) {
        if (result.reason === 'typo') {
            return { valid: false, error: `Did you mean ${result.validators.typo.reason}? Please fix the email typo.` };
        }
        if (result.reason === 'disposable') {
            return { valid: false, error: 'Temporary/disposable emails are not allowed. Use your personal or college email.' };
        }
        return { valid: false, error: 'Invalid email address or domain. Please enter a valid email ID.' };
    }

    return { valid: true };
}

// --- 1. SEND OTP TO VISITOR'S REAL EMAIL ---
app.post('/api/visitors/send-otp', async (req, res) => {
    const { full_name, email } = req.body;

    if (!full_name || full_name.trim().length < 2) {
        return res.status(400).json({ success: false, error: 'Please enter your full name first.' });
    }

    const cleanEmail = (email || '').trim().toLowerCase();

    try {
        // Check if already registered in MySQL
        const [existing] = await pool.query('SELECT * FROM Visitors WHERE email = ?', [cleanEmail]);
        if (existing.length > 0) {
            return res.status(400).json({ success: false, error: 'This email is already registered. Please switch to Member Login.' });
        }

        // Validate email format, typos, disposable domains & MX records
        const check = await verifyGenuineEmail(cleanEmail);
        if (!check.valid) {
            return res.status(400).json({ success: false, error: check.error });
        }

        // Generate 6-digit OTP valid for 5 minutes
        const otp = Math.floor(100000 + Math.random() * 900000).toString();
        otpStore.set(cleanEmail, { otp, expiresAt: Date.now() + 5 * 60 * 1000 });

        // Send OTP directly to the user's entered email address
        await transporter.sendMail({
            from: `"AR/VR-Based Museum & Heritage Management System" <${process.env.SMTP_EMAIL}>`,
            to: cleanEmail,
            subject: 'Your Heritage Museum Verification Code',
            html: `
                <div style="font-family: sans-serif; padding: 20px; background: #faf8f5; color: #1c1917; border: 1px solid #d97706; border-radius: 12px;">
                    <h2 style="color: #b45309;">AR/VR-Based Museum &amp; Heritage Management System</h2>
                    <p>Hello <strong>${full_name.trim()}</strong>,</p>
                    <p>Your 6-digit verification code is:</p>
                    <div style="font-size: 28px; font-weight: bold; letter-spacing: 6px; color: #d97706; margin: 16px 0;">
                        ${otp}
                    </div>
                    <p style="font-size: 12px; color: #57534e;">This code expires in 5 minutes.</p>
                </div>
            `
        });

        res.json({ success: true, message: `Verification code sent to ${cleanEmail}. Check your inbox!` });
    } catch (err) {
        console.error('OTP Error:', err);
        res.status(500).json({ success: false, error: 'Could not send OTP to this email address. Check your SMTP settings.' });
    }
});

// --- 2. VERIFY OTP, HASH PASSWORD & CREATE VISITOR ACCOUNT ---
app.post('/api/visitors/register', async (req, res) => {
    const { full_name, email, password, otp } = req.body;
    const cleanEmail = (email || '').trim().toLowerCase();

    if (!full_name || full_name.trim().length < 2) {
        return res.status(400).json({ success: false, error: 'Please enter a valid full name.' });
    }
    if (!password || password.length < 6) {
        return res.status(400).json({ success: false, error: 'Password must be at least 6 characters long.' });
    }

    const record = otpStore.get(cleanEmail);
    if (!record) {
        return res.status(400).json({ success: false, error: 'Please click "Send OTP" first.' });
    }
    if (Date.now() > record.expiresAt) {
        otpStore.delete(cleanEmail);
        return res.status(400).json({ success: false, error: 'OTP expired. Please request a new code.' });
    }
    if (record.otp !== String(otp || '').trim()) {
        return res.status(400).json({ success: false, error: 'Invalid OTP. Please enter the exact 6-digit code sent to your email.' });
    }

    try {
        otpStore.delete(cleanEmail);
        const passwordHash = hashPassword(password);
        const [ins] = await pool.query(
            'INSERT INTO Visitors (full_name, email, password_hash) VALUES (?, ?, ?)',
            [full_name.trim(), cleanEmail, passwordHash]
        );
        res.status(201).json({
            success: true,
            visitor: { visitor_id: ins.insertId, full_name: full_name.trim(), email: cleanEmail }
        });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});

// --- 3. VISITOR LOGIN (EMAIL + PASSWORD) ---
app.post('/api/visitors/login', async (req, res) => {
    const { email, password } = req.body;
    const cleanEmail = (email || '').trim().toLowerCase();

    if (!cleanEmail || !password) {
        return res.status(400).json({ success: false, error: 'Please enter both your email address and password.' });
    }

    try {
        const [rows] = await pool.query('SELECT * FROM Visitors WHERE email = ?', [cleanEmail]);
        if (rows.length === 0) {
            return res.status(404).json({ success: false, error: 'Account not found. Please create a New Pass first.' });
        }

        const visitor = rows[0];
        if (!verifyPassword(password, visitor.password_hash)) {
            return res.status(401).json({ success: false, error: 'Incorrect password. Please try again.' });
        }

        delete visitor.password_hash;
        res.json({ success: true, visitor });
    } catch (err) {
        res.status(500).json({ success: false, error: err.message });
    }
});

// --- ARTIFACT CATALOG & SEARCH ---
app.get('/api/artifacts', async (req, res) => {
    try {
        const [rows] = await pool.query(`
            SELECT a.artifact_id, a.title, a.origin_region, a.discovery_year, 
                   e.era_name, g.gallery_name, m.file_path, a.view_count
            FROM Artifacts a
            LEFT JOIN Historical_Eras e ON a.era_id = e.era_id
            LEFT JOIN Galleries g ON a.gallery_id = g.gallery_id
            LEFT JOIN AR_VR_Assets m ON a.artifact_id = m.artifact_id;
        `);
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.get('/api/artifacts/search', async (req, res) => {
    const { q = '', era_id = '', gallery_id = '' } = req.query;
    try {
        let sql = `
            SELECT a.artifact_id, a.title, a.origin_region, a.discovery_year, 
                   e.era_name, g.gallery_name, m.file_path, m.scale_factor, a.view_count
            FROM Artifacts a
            LEFT JOIN Historical_Eras e ON a.era_id = e.era_id
            LEFT JOIN Galleries g ON a.gallery_id = g.gallery_id
            LEFT JOIN AR_VR_Assets m ON a.artifact_id = m.artifact_id
            WHERE (a.title LIKE ? OR a.origin_region LIKE ?)
        `;
        const params = [`%${q}%`, `%${q}%`];
        if (era_id) { sql += ' AND a.era_id = ?'; params.push(era_id); }
        if (gallery_id) { sql += ' AND a.gallery_id = ?'; params.push(gallery_id); }
        sql += ' ORDER BY a.artifact_id ASC;';

        const [rows] = await pool.query(sql, params);
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.get('/api/artifacts/:id', async (req, res) => {
    try {
        const query = `
            SELECT a.*, e.era_name, g.gallery_name, m.file_path, m.scale_factor
            FROM Artifacts a
            LEFT JOIN Historical_Eras e ON a.era_id = e.era_id
            LEFT JOIN Galleries g ON a.gallery_id = g.gallery_id
            LEFT JOIN AR_VR_Assets m ON a.artifact_id = m.artifact_id
            WHERE a.artifact_id = ?;
        `;
        const [rows] = await pool.query(query, [req.params.id]);
        if (rows.length === 0) return res.status(404).json({ error: 'Artifact not found' });
        res.json(rows[0]);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// --- ADMIN CRUD & CONSERVATION LOGS ---
app.post('/api/admin/artifacts', async (req, res) => {
    const { title, origin_region, discovery_year, era_id, gallery_id, file_path, scale_factor } = req.body;
    try {
        const [ins] = await pool.query(
            'INSERT INTO Artifacts (title, origin_region, discovery_year, era_id, gallery_id, view_count) VALUES (?, ?, ?, ?, ?, 0)',
            [title, origin_region, discovery_year || 1200, era_id || 1, gallery_id || 1]
        );
        const newArtifactId = ins.insertId;
        await pool.query(
            'INSERT INTO AR_VR_Assets (artifact_id, model_format, file_path, scale_factor) VALUES (?, ?, ?, ?)',
            [newArtifactId, 'GLB', file_path || 'models/shiva.glb', scale_factor || 0.5]
        );
        res.status(201).json({ success: true, artifact_id: newArtifactId, message: 'Artifact published to catalog!' });
    } catch (err) {
        res.status(400).json({ success: false, error: err.message });
    }
});

app.put('/api/admin/artifacts/:id', async (req, res) => {
    const { title, origin_region, discovery_year, gallery_id } = req.body;
    try {
        await pool.query(
            'UPDATE Artifacts SET title = ?, origin_region = ?, discovery_year = ?, gallery_id = ? WHERE artifact_id = ?',
            [title, origin_region, discovery_year, gallery_id, req.params.id]
        );
        res.json({ success: true, message: 'Artifact updated & audit trigger logged!' });
    } catch (err) {
        res.status(400).json({ success: false, error: err.message });
    }
});

app.delete('/api/admin/artifacts/:id', async (req, res) => {
    try {
        await pool.query('DELETE FROM Artifacts WHERE artifact_id = ?', [req.params.id]);
        res.json({ success: true, message: 'Artifact removed from database.' });
    } catch (err) {
        res.status(400).json({ success: false, error: err.message });
    }
});

app.post('/api/admin/conservation', async (req, res) => {
    const { artifact_id, curator_name, action_type, notes } = req.body;
    try {
        await pool.query(
            'INSERT INTO Conservation_Logs (artifact_id, curator_name, action_type, notes) VALUES (?, ?, ?, ?)',
            [artifact_id, curator_name || 'Curator', action_type, notes]
        );
        res.status(201).json({ success: true, message: 'Conservation log recorded!' });
    } catch (err) {
        res.status(400).json({ success: false, error: err.message });
    }
});

app.get('/api/admin/overview', async (req, res) => {
    try {
        const [logs] = await pool.query(`
            SELECT c.log_id, a.title AS artifact_title, c.curator_name, c.action_type, c.notes, c.logged_at
            FROM Conservation_Logs c
            JOIN Artifacts a ON c.artifact_id = a.artifact_id
            ORDER BY c.logged_at DESC LIMIT 10
        `);
        const [galleryStats] = await pool.query(`
            SELECT g.gallery_name,
                   COUNT(DISTINCT a.artifact_id) AS artifact_count,
                   COALESCE(SUM(a.view_count), 0) AS total_views,
                   COALESCE(ROUND(AVG(f.rating), 1), 0) AS avg_rating
            FROM Galleries g
            LEFT JOIN Artifacts a ON g.gallery_id = a.gallery_id
            LEFT JOIN FEEDBACK f ON a.artifact_id = f.artifact_id
            GROUP BY g.gallery_id, g.gallery_name
        `);
        res.json({ logs, galleryStats });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

// --- TELEMETRY, TOURS & FEEDBACK ---
app.post('/api/interactions', async (req, res) => {
    const { visitor_id, artifact_id, mode, dwell_time } = req.body;
    try {
        await pool.query(
            'INSERT INTO Interaction_Logs (visitor_id, artifact_id, mode, dwell_time_seconds) VALUES (?, ?, ?, ?);',
            [visitor_id || 1, artifact_id, mode, dwell_time || 10]
        );
        res.status(201).json({ message: 'Interaction logged, view count incremented' });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.post('/api/tours', async (req, res) => {
    const { visitor_name, email, gallery_id, tour_date, tour_slot } = req.body;
    try {
        let [visitors] = await pool.query('SELECT visitor_id FROM Visitors WHERE email = ?', [email]);
        let visitorId = visitors.length > 0
            ? visitors[0].visitor_id
            : (await pool.query('INSERT INTO Visitors (full_name, email) VALUES (?, ?)', [visitor_name, email]))[0].insertId;

        await pool.query('CALL BookVirtualTour(?, ?, ?, ?)', [
            visitorId, gallery_id, tour_date, tour_slot || 'Morning'
        ]);
        res.json({ success: true, message: 'Virtual tour booked successfully!' });
    } catch (err) {
        res.status(400).json({ success: false, error: err.message });
    }
});

app.post('/api/feedback', async (req, res) => {
    const { artifact_id, visitor_name, email, rating, comment } = req.body;
    try {
        let [visitors] = await pool.query('SELECT visitor_id FROM Visitors WHERE email = ?', [email || '']);
        let visitorId = visitors.length > 0
            ? visitors[0].visitor_id
            : (await pool.query('INSERT INTO Visitors (full_name, email) VALUES (?, ?)', [visitor_name || 'Guest Visitor', email || `guest_${Date.now()}@museum.org`]))[0].insertId;

        await pool.query(
            'INSERT INTO FEEDBACK (artifact_id, visitor_id, rating, comment) VALUES (?, ?, ?, ?)',
            [artifact_id, visitorId, rating, comment]
        );
        res.status(201).json({ success: true, message: 'Thank you for your feedback!' });
    } catch (err) {
        res.status(400).json({ success: false, error: err.message });
    }
});

app.get('/api/feedback/:artifactId', async (req, res) => {
    try {
        const [rows] = await pool.query(
            `SELECT f.rating, f.comment, f.submitted_at, v.full_name 
             FROM FEEDBACK f 
             JOIN Visitors v ON f.visitor_id = v.visitor_id 
             WHERE f.artifact_id = ? ORDER BY f.submitted_at DESC`,
            [req.params.artifactId]
        );
        res.json(rows);
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

app.get('/api/analytics', async (req, res) => {
    try {
        const [topArtifacts] = await pool.query('SELECT * FROM View_Top_Artifacts LIMIT 5');
        const [stats] = await pool.query(`
            SELECT 
                (SELECT COUNT(*) FROM Artifacts) AS total_artifacts,
                (SELECT COUNT(*) FROM Visitors) AS total_visitors,
                (SELECT COUNT(*) FROM Virtual_Tours) AS total_tours,
                (SELECT ROUND(AVG(dwell_time_seconds), 1) FROM Interaction_Logs) AS avg_dwell_sec
        `);
        res.json({ topArtifacts, stats: stats[0] });
    } catch (err) {
        res.status(500).json({ error: err.message });
    }
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => {
    console.log(`Museum API running at http://localhost:${PORT}`);
});