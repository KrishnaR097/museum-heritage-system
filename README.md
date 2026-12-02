
# 🏛️ AR/VR-Based Museum and Heritage Management System

An integrated relational database and browser-based spatial computing platform built for the **Database Management Systems (CD252IA)** course at **RV College of Engineering®, Bengaluru (Dept. of CSE — AI & ML)**.

The system bridges a normalized **11-entity MySQL (BCNF)** backend with **WebAR (`<model-viewer>`)** and **360° WebVR (`A-Frame`)** digital twins so visitors, students, and curators can inspect fragile historical sculptures without installing external mobile apps.

---

## ✨ Key Features

- **16-Artifact Digital Twin Catalog & Live WebAR Status (`index.html`):** Displays live MySQL KPI metrics, real-time gallery/keyword search, and **`● WebAR & 3D Active`** status badges linked directly to `AR_VR_Assets.file_path`.
- **3D & Mobile WebAR Inspection (`ar-viewer.html`):** Rotate, zoom, and project `.glb` sculptures (Chola bronzes, Vijayanagara stone carvings) into physical spaces using Google `<model-viewer>`, paired with synthesized audio narration and live dwell-time tracking.
- **360° Virtual Sanctuary & Cardboard Split-Screen VR (`vr-gallery.html`):**
  - Interactive A-Frame WebVR museum hall with dual switchable 360° panoramic environments (`museum_360.jpg` & `penguin_museum_4k.jpg`).
  - **Cardboard Dual-Lens Stereoscopic VR Mode** with side-by-side eye viewports and gaze reticles.
  - **Golden Floor Teleportation Ring** supporting both click-to-move and 1.4-second gaze-fuse locomotion around the exhibit pedestal.
- **OTP & Cryptographic Visitor Authentication (`visitor-login.html`):** Validates real email domains/MX records, sends a 5-minute 6-digit OTP via Gmail SMTP, and stores passwords using salted `crypto.scryptSync` hashes with `crypto.timingSafeEqual` verification.
- **Role-Based Tour Reservations (`book-tour.html`):** Guests can browse public exhibits, while authenticated visitors unlock guided virtual tour reservations powered by the concurrency-safe `BookVirtualTour` MySQL stored procedure.
- **Curator Admin Portal (`admin-login.html`, `admin-dashboard.html`):** CAPTCHA-protected curator dashboard featuring full artifact CRUD, 4-table `JOIN` & `GROUP BY` gallery analytics, and automated SQL audit logs.

---

## 🛠️ Tech Stack

| Layer | Technologies |
| :--- | :--- |
| **Database** | MySQL 8.0 (11 BCNF Tables, Triggers, Stored Procedures, Views) |
| **Backend API** | Node.js, Express.js, `mysql2/promise`, `nodemailer`, `deep-email-validator`, `crypto` |
| **Frontend & WebXR** | HTML5, CSS3 (Ivory Marble & Antique Gold UI), JavaScript, Google `<model-viewer>`, A-Frame 1.5.0 |

---

## 🗄️ Database Architecture (BCNF)

1. **Core Catalog:** `Artifacts`, `Historical_Eras`, `Galleries`, `AR_VR_Assets`
2. **Users & Staff:** `Visitors`, `Curators`, `Guides`
3. **Telemetry & Operations:** `Interaction_Logs`, `Virtual_Tours`, `Conservation_Logs`, `FEEDBACK`

### Automated SQL Logic
- **`after_interaction_insert` (Trigger):** Automatically increments `Artifacts.view_count` whenever a visitor launches an AR or VR exhibit.
- **`after_artifact_update` (Trigger):** Automatically records an audit trail entry in `Conservation_Logs` whenever a curator modifies an artifact record.
- **`BookVirtualTour` (Stored Procedure):** Prevents double-booking of gallery halls and time slots using transaction locking.
- **`View_Top_Artifacts` (View):** Ranks most-inspected sculptures across galleries.

---

## 📁 Project Structure

```text
museum-heritage-system/
├── backend/
│   ├── server.js              # Express REST API, OTP & scrypt auth, MySQL pool
│   ├── package.json
│   └── .env                   # Local credentials (ignored by Git)
├── frontend/
│   ├── welcome.html           # Landing portal & role selector
│   ├── index.html             # Public exhibition catalog, AR status & live KPI analytics
│   ├── ar-viewer.html         # Interactive 3D & WebAR relic inspector
│   ├── vr-gallery.html        # 360° A-Frame walkthrough, Cardboard VR & floor teleport
│   ├── visitor-login.html     # OTP sign-up & password login
│   ├── book-tour.html         # Authenticated virtual tour reservation page
│   ├── admin-login.html       # Curator login with CAPTCHA
│   ├── admin-dashboard.html   # CRUD, 4-table analytics & audit trail
│   └── public/
│       ├── images/            # 360° gallery panoramas (museum_360.jpg, penguin_museum_4k.jpg)
│       └── models/            # 3D .glb sculpture assets (16 digital twins)
├── .env.example               # Environment variable template
├── .gitignore
├── museum_db_dump.sql         # Full MySQL schema, triggers, procedures & seed data
└── README.md


## Author & Contributors
- **Krishna Rathod** ([@KrishnaR097](https://github.com/KrishnaR097)) — USN: `1RV24CI053`, Dept. of CSE (AI & ML), RV College of Engineering®, Bengaluru