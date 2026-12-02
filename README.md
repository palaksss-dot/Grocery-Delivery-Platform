# BASKOO — Smart Retail Demand Forecasting & Neighbourhood Grocery Platform

**BASKOO** is a full-stack hyperlocal grocery delivery and smart retail analytics platform built for neighbourhood kirana/grocery stores in **Bengaluru** and **Hyderabad**. It combines a responsive customer storefront, a shopkeeper operations studio, privacy-preserving neighbourhood group deliveries, and integrated Machine Learning models for product recommendations and demand forecasting.

---

## Key Features

### Customer Storefront
- **Shop & Neighbourhood Discovery**: Browse local stores across Indiranagar (Bengaluru), Koramangala (Bengaluru), and Jubilee Hills (Hyderabad).
- **Rich Catalog**: 43 grocery products across 8 categories (*Fruits & vegetables*, *Dairy & breakfast*, *Bakery*, *Beverages*, *Snacks*, *Staples*, *Personal care*, *Household*) with search (`⌘K` / `Ctrl+K`), category chips, shop filters, price range slider, and sorting.
- **Persistent Cart & Checkout**: Server-synced cart with automatic guest-cart merge upon sign-in, ₹499 free-delivery progress bar, delivery windows, and live order history with status tracking and one-click reorder.
- **Authentication + One-Click Demo Access**: Supports email/password signup & login via Supabase Auth (or local Demo Mode tokens) plus one-click Demo Customer access.

### Retailer Studio (`/owner/dashboard`)
- **Shop Overview**: Real-time today's sales, total orders, total products, low-stock alerts, weekly comparison chart, and recent orders.
- **Inventory Management**: Add new products, adjust stock (`+`/`-`), inline edit pricing/names, and pause or re-list items.
- **Incoming Orders**: Track customer orders through `placed → confirmed → preparing → ready → delivered` with real-time customer visibility.
- **Daily Register & Sales Analytics**: Record walk-in/phone sales, toggle `Paid`/`Pending`, search sales history, and view 7-day / 30-day revenue trends.
- **Strict Shop Isolation**: Retailers can only view and modify their own shop, inventory, orders, and sales.

### Neighbourhood Group Delivery (`/neighbourhood-delivery`)
- Customers can join nearby pickup-point delivery windows to unlock shared delivery thresholds.
- **Privacy by Design**: Only aggregate progress (`participant_count`, `current_amount`, `target_amount`) and pickup points are shown—customer names, phone numbers, and addresses are never exposed to neighbours.

### Machine Learning Integrations
- **Product Popularity & Personalized Recommendations** (`product_popularity.pkl`, `personalized_recommendations.pkl`): Ranks popular items for new/guest shoppers and blends order history + collaborative cohorts for returning customers.
- **Demand Forecasting** (`demand_forecasting_model.pkl`): Scikit-learn pipeline (`ColumnTransformer` + `GradientBoostingRegressor` / `RandomForestRegressor`) predicting tomorrow's unit demand from real `lag_1`, `lag_7`, and `rolling_mean_7` historical `daily_sales` features.
- **Purchase Intent Prediction** (`purchase_prediction_model.pkl`, `purchase_prediction_config.pkl`): Compatibility-guarded loader with an interactive fallback demonstration using the config's 4 session features (`views_before_cart`, `unique_items_viewed`, `time_to_cart_seconds`, `cart_hour`).

---

## Tech Stack
- **Frontend**: Next.js 16 (App Router), React 19, TypeScript, Lucide Icons, Tailwind CSS v4
- **Backend**: FastAPI, Python 3.12, Uvicorn, Pydantic v2
- **Database & Auth**: Supabase (PostgreSQL + Supabase Auth + RLS) with automatic **Local Persistent Demo Mode** (`backend/data/demo_db.json`) when Supabase credentials are absent or `BASKOO_DEMO_MODE=true`
- **ML**: scikit-learn, pandas, numpy, joblib

---

## Quick Start (Local Development)

### 1. Run Both Servers Together (Windows PowerShell)
```powershell
.\start-baskoo.ps1
```

### 2. Or Start Backend & Frontend Separately
**Backend (port 8000):**
```powershell
cd backend
.\.venv\Scripts\python.exe -m uvicorn main:app --host 127.0.0.1 --port 8000 --reload
```
*(Optional: set `$env:BASKOO_DEMO_MODE="true"` to run completely offline without Supabase credentials.)*

**Frontend (port 3000):**
```powershell
pnpm dev
```

Open **http://localhost:3000** in your browser.
