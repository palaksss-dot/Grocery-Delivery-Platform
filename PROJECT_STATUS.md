# BASKOO — Project Status & Verification Report

**Project**: BASKOO — Smart Retail Demand Forecasting & Neighbourhood Grocery Platform  
**Last Verified**: 2026-12-02

---

## 1. Completed Features

### Dual-Mode Backend & Persistence
- **Supabase Live Integration**: Connected to Supabase PostgreSQL + Supabase Auth (`users`, `shops`, `categories`, `products`, `shop_inventory`, `carts`, `cart_items`, `orders`, `order_items`, `daily_sales`).
- **Automatic Local Persistent Demo Mode** (`backend/demo_store.py`): Automatically activates when Supabase credentials are absent or `BASKOO_DEMO_MODE=true`, persisting all accounts, carts, orders, inventory, register entries, and group deliveries in `backend/data/demo_db.json`.
- **Seeded Catalog**: 8 categories, 3 Bengaluru & Hyderabad demo stores (*Meadow Market*, *Green Corner Grocers*, *Banyan Fresh Mart*), 43 grocery products with verified image URLs + local SVG fallback (`public/product-fallback.svg`), 14 days of historical `daily_sales`, and sample orders.

### Customer Application
- Storefront (`/`), Shop & Category browser (`/shop`, `/category/[slug]`), Product detail (`/product/[id]`), Persistent Cart (`/cart`), Checkout (`/checkout`), Order History & Live Status Tracking (`/orders`), Auth (`/login`, `/signup`), and One-Click Demo Customer Login.
- Dynamic search (`⌘K`), price range slider, in-stock filter, shop selector, and wishlist saving.

### Retailer Studio (`/owner/*`)
- Retailer login & shop registration (`/owner/login`) plus one-click Demo Shop access (*Meadow Market*, *Banyan Fresh Mart*).
- Shop Overview Dashboard (`/owner/dashboard`) with today's sales, total orders, total products, low-stock alerts, 7-day comparison bar chart, and recent orders.
- Inventory Management (`/owner/inventory`), Incoming Orders with live status updates (`/owner/orders`), Daily Register (`/owner/register`), Daily Sales Analytics (`/owner/analytics`), Sales History (`/owner/history`), Shop Profile & Group Windows (`/owner/profile`), and Tomorrow's Demand Forecasting (`/owner/forecasting`).
- Strict shop ownership isolation (`403 Forbidden` verified on cross-shop and customer-to-retailer attempts).

### Neighbourhood Group Delivery (`/neighbourhood-delivery`)
- Join/leave group delivery windows by locality and common pickup point, with progress bars toward configurable thresholds and zero customer PII exposed.

### Machine Learning Integrations
- **Demand Forecasting (`demand_forecasting_model.pkl`)**: `GradientBoostingRegressor` pipeline evaluated on `forecasting_features.csv` (86,500 rows; 17,500 chronological holdout rows) achieving **MAE = 4.146 units**, **RMSE = 5.413 units**, and **$R^2$ = 0.8418**; runs live against real `daily_sales` `lag_1`, `lag_7`, and `rolling_mean_7` features.
- **Recommendations (`personalized_recommendations.pkl`, `product_popularity.pkl`)**: Maps popularity scores (49,468 indexed products) and collaborative cohorts (131,209 users) onto the live store catalog, blending customer order history for returning users.
- **Purchase Prediction (`purchase_prediction_model.pkl`, `purchase_prediction_config.pkl`)**: Compatibility-guarded loader with an interactive fallback simulator on `/recommendations` using the model's exact 4 features (`views_before_cart`, `unique_items_viewed`, `time_to_cart_seconds`, `cart_hour`).

---

## 2. Known Limitations / Remaining Manual Steps

1. **`purchase_prediction_model.pkl` Pickle Compatibility**: Saved with an older scikit-learn internal `_loss` module that raises `ModuleNotFoundError: No module named '_loss'` under `scikit-learn 1.9.1`. Per project constraints, the `.pkl` file was preserved untouched, guarded cleanly, and paired with a clearly labelled fallback demonstration.
2. **Supabase SQL Migrations (`001` & `002`)**: Only Supabase REST/Auth credentials exist locally (no direct Postgres DDL connection string). Until `backend/migrations/001_group_delivery_and_constraints.sql` and `002_rls_policies.sql` are pasted into the Supabase SQL Editor, group delivery persists via `backend/data/group_deliveries.json` (in Live Mode) or `demo_db.json` (in Demo Mode).
3. **Cloud Deployment**: Deployment blueprints (`render.yaml`, `vercel.json`) and instructions (`DEPLOYMENT.md`) are complete; live cloud deployment awaits your Render/Vercel account sign-in.

---

## 3. Executed Test & Build Results

| Check | Scope | Result |
| :--- | :--- | :--- |
| `pnpm.cmd exec tsc --noEmit` | Full frontend TypeScript strict check | **PASS** (exit code 0) |
| `pnpm.cmd run build` | Next.js 16.4.6 Turbopack production build | **PASS** (exit code 0) |
| `backend/tests/test_demo_mode.py` | Pure Demo Mode (no Supabase credentials): 3 stores, 8 categories, 43 products, demo login, cart, order, status sync, inventory update, ML endpoints, group privacy | **PASS** (exit code 0) |
| `backend/tests/test_api.py` | Live Supabase Mode: health, ML status, catalog, customer/retailer signup & login, cross-shop `403` isolation, order lifecycle, stock decrement, forecast | **PASS** (3/3 suites, exit code 0) |
| Browser QA Inspection (`http://localhost:3000`) | Home, Shop, Demo Customer Login, Cart, Recommendations + ML Simulator, Neighbourhood Delivery, Retailer Dashboard & Forecasting | **PASS** (all visible images `naturalWidth > 0`) |
