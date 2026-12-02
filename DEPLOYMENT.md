# BASKOO — Deployment & Operations Guide

## Architecture
- **Frontend**: Next.js 16 + React 19 + TypeScript (deployed on **Vercel**)
- **Backend**: FastAPI + Python 3.12 + scikit-learn + Supabase client (deployed on **Render** or any Python ASGI host)
- **Database & Auth**: **Supabase** (PostgreSQL + Supabase Auth + Row Level Security)

---

## 1. Supabase Database Setup

The core tables (`users`, `shops`, `categories`, `products`, `shop_inventory`, `carts`, `cart_items`, `orders`, `order_items`, `daily_sales`) are already present and seeded.

To enable native Supabase persistence for Neighbourhood Group Delivery and enforce database-level Row Level Security (RLS), run these two additive, idempotent SQL scripts in your **Supabase Dashboard -> SQL Editor**:

1. `backend/migrations/001_group_delivery_and_constraints.sql`
2. `backend/migrations/002_rls_policies.sql`

> Note: Until those SQL migrations are executed in Supabase, the backend automatically uses a thread-safe local store (`backend/data/group_deliveries.json`) for group delivery windows so all customer and retailer flows remain operational. Once `001` is applied, the backend automatically switches to Supabase `group_deliveries` and `group_orders`.

---

## 2. Backend Deployment (Render)

A ready-to-use `render.yaml` is included at the repository root.

1. Push this repository to GitHub (verify `.env` files are excluded via `git status`).
2. In **Render**, create a new **Blueprint** or **Web Service** pointing to `backend/`:
   - **Build Command**: `pip install -r requirements.txt`
   - **Start Command**: `uvicorn main:app --host 0.0.0.0 --port $PORT`
   - **Health Check Path**: `/health`
3. Set these **Environment Variables** in Render (never commit them to git):
   - `SUPABASE_URL` = your Supabase project URL
   - `SUPABASE_SECRET_KEY` = your Supabase service-role / secret key
   - `ALLOWED_ORIGINS` = `http://localhost:3000,https://your-vercel-domain.vercel.app`
   - `ALLOWED_ORIGIN_REGEX` = `https://.*\.vercel\.app`

---

## 3. Frontend Deployment (Vercel)

A `vercel.json` is included at the repository root.

1. Import the GitHub repository into **Vercel**.
2. Framework preset: **Next.js**.
3. Set the **Environment Variable** in Vercel Project Settings:
   - `NEXT_PUBLIC_API_URL` = your live Render backend URL (e.g. `https://baskoo-api.onrender.com`)
4. Deploy!

---

## 4. Local Development

### Backend
```powershell
cd backend
.\.venv\Scripts\python.exe -m uvicorn main:app --reload --port 8000
```

### Frontend
Create `.env.local` from `.env.example`:
```env
NEXT_PUBLIC_API_URL=http://127.0.0.1:8000
```
Then run:
```powershell
pnpm dev
```

### Verification Commands
- Frontend TypeScript check: `pnpm exec tsc --noEmit`
- Frontend production build: `pnpm build`
- Backend API & E2E tests: `backend\.venv\Scripts\python.exe backend\tests\test_api.py` (or `pytest`)
