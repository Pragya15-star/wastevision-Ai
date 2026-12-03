# WasteVision AI

**Tagline:** *See the Waste. Map the Problem. Clean the City.*

WasteVision AI is an AI-powered geospatial waste management and smart dustbin placement platform built for municipal authorities and hackathon demonstrations. It combines satellite/aerial image anomaly analysis, interactive OpenStreetMap GIS layers (Patna, Bihar, India default demo), weighted multi-factor dustbin placement recommendations, temporal change monitoring, and municipal analytics with CSV reporting.

> **Disclaimer:** Demo Data – Simulated Records, Not Verified Municipal Data. AI detections use an experimental computer-vision baseline and require ground verification before municipal dispatch.

---

## Project Architecture

```text
WasteVision AI/
├── frontend/                  # React + Vite + Tailwind CSS + Leaflet + Recharts
│   └── src/
│       ├── charts/            # Recharts analytics & coverage gauge
│       ├── components/        # Demo & technical transparency banners
│       ├── layouts/           # Municipal command-center sidebar & topbar
│       ├── maps/              # Interactive Leaflet GIS map + layer controls
│       ├── pages/             # 8 application modules
│       └── services/          # FastAPI REST client
├── backend/                   # FastAPI + SQLAlchemy (SQLite) + OpenCV + Shapely
│   └── app/
│       ├── ai/                # Modular detector (OpenCV baseline) & change detector
│       ├── api/               # REST API endpoints (/api/*)
│       ├── database/          # SQLite engine & session
│       ├── gis/               # Patna boundary, zones, road network, distance helpers
│       ├── models/            # SQLAlchemy ORM models
│       ├── sample_data/       # Seeder & synthetic satellite tile generator
│       ├── schemas/           # Pydantic request/response schemas
│       ├── services/          # Weighted suitability scoring engine
│       └── main.py            # FastAPI entrypoint & static mounts
├── data/                      # Generated sample satellite tiles & JSON datasets
│   ├── dustbins/
│   ├── hotspots/
│   ├── population/
│   └── satellite_images/
└── requirements.txt
```

---

## Prerequisites

- **Python** 3.11+ (tested with Python 3.14)
- **Node.js** 18+ and **npm**

---

## Setup & Execution

### 1. Backend (FastAPI)

```powershell
# Create & activate virtual environment (if not already created)
uv venv backend\.venv
backend\.venv\Scripts\activate

# Install Python dependencies
pip install -r requirements.txt

# Start the FastAPI server
cd backend
..\backend\.venv\Scripts\uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

On startup, the backend automatically:
- Creates `backend/wastevision.db` (SQLite)
- Generates 5 synthetic Patna satellite tiles in `data/satellite_images/`
- Seeds simulated Patna hotspots, public dustbins, collection centers, and AI-scored placement recommendations

API docs are available at `http://127.0.0.1:8000/docs`.

### 2. Frontend (React + Vite)

```powershell
cd frontend
npm install
npm run dev
```

Open `http://localhost:5173` in your browser (Vite proxies `/api` and `/static` to `http://127.0.0.1:8000`).

---

## Key API Endpoints

| Method | Endpoint | Description |
|---|---|---|
| `POST` | `/api/analyze-image` | Run experimental CV anomaly detection on uploaded or sample satellite image |
| `GET` | `/api/hotspots` | List suspected/verified waste hotspots (filterable by priority & zone) |
| `POST` | `/api/hotspots/{id}/verify` | Toggle field verification status |
| `GET` | `/api/dustbins` | List simulated dustbins & collection centers |
| `POST` | `/api/dustbins` | Add a new dustbin record & recalculate AI recommendations |
| `GET` | `/api/recommendations` | List weighted suitability-scored dustbin placements |
| `POST` | `/api/recommendations/approve` | Approve a recommended placement |
| `POST` | `/api/recommendations/reject` | Reject a recommended placement |
| `GET` | `/api/dashboard/stats` | Municipal KPIs, charts, alerts & insights |
| `POST` | `/api/compare-images` | Before/after temporal satellite comparison |
| `GET` | `/api/reports/export` | Download CSV report (`?report_type=hotspots` or `recommendations`) |

---

## Suitability Scoring Formula

```text
Suitability Score (0–100) =
  (Population Score × 0.35) +
  (Underserved Area Score × 0.25) +
  (Road Accessibility Score × 0.20) +
  (Waste Hotspot Score × 0.15) +
  (Public Accessibility Score × 0.05)
```

- **80–100:** Highly Recommended
- **60–79:** Recommended
- **40–59:** Moderate Priority
- **Below 40:** Low Priority

---

## Hackathon Demo Presentation Workflow

1. **Overview Command Center:** Show the 6 KPIs, Patna GIS map with toggleable overlays (hotspots, dustbins, road network, population density), and Recharts analytics.
2. **Satellite Image Analyzer:** Select *Patna Junction Yard Corridor* (or upload an image), run the AI pipeline, and show the side-by-side bounding-box anomaly output and coordinates.
3. **Waste Hotspots & Dustbin Locator:** Filter High-priority red hotspots, toggle field verification, and add a new simulated dustbin to demonstrate live recalculation.
4. **AI Recommendations:** Walk through the weighted 35/25/20/15/5 formula and approve a top-scoring placement.
5. **Change Monitoring:** Compare *Kankarbagh Jan 2025* vs *Kankarbagh Jun 2025* to highlight new (+NEW) and cleared (-CLR) zones.
6. **Reports:** Export the Hotspots and Recommendations CSVs in one click.
