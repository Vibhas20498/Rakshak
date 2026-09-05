# 🛡️ Rakshak - Women Safety Platform

**Rakshak** is a comprehensive, modern women safety platform built with Python & Django. It empowers women with essential tools, resources, emergency SOS capabilities, live tracking support, and community assistance to navigate safely every day.

---

## ✨ Features

- 🚨 **Emergency SOS**: Immediate one-click emergency alert with location broadcast to trusted contacts and authorities.
- 📍 **Location Tracking**: Real-time location sharing and automatic check-in scheduling during travel.
- 👥 **Community Support**: Connect with nearby women for mutual assistance, advice, and safety alerts.
- 🗺️ **Safe Routes**: Community-driven safety mapping and route suggestions.
- 🎓 **Safety Education**: Training materials, situational awareness tips, and self-defense resources.
- 📞 **One-Touch Helplines**: Instant access to emergency services and national women's helpline numbers.

---

## 🛠️ Tech Stack

- **Backend**: Python 3.12, Django 5.2
- **Database**: Vercel Postgres (Production) / SQLite (Local Dev)
- **Database Drivers**: `psycopg2-binary`, `psycopg`, `dj-database-url`
- **Frontend**: HTML5, CSS3, Font Awesome, Responsive Design
- **Static Assets**: WhiteNoise
- **Deployment**: Vercel Serverless Functions / CDN

---

## 🚀 Getting Started (Local Development)

### 1. Clone the repository
```bash
git clone https://github.com/Vibhas20498/Rakshak.git
cd Rakshak
```

### 2. Create and activate a virtual environment
```bash
# Windows
python -m venv venv
venv\Scripts\activate

# macOS / Linux
python3 -m venv venv
source venv/bin/activate
```

### 3. Install dependencies
```bash
pip install -r requirements.txt
```

### 4. Set up environment variables
Copy `.env.example` to `.env`:
```bash
# Windows (PowerShell)
Copy-Item .env.example .env

# macOS / Linux
cp .env.example .env
```

### 5. Run migrations & start server
```bash
python manage.py migrate
python manage.py runserver
```
Visit `http://127.0.0.1:8000/` in your browser.

---

## 🗄️ Database on Vercel (Vercel Postgres Integration)

Rakshak is pre-configured to automatically connect to **Vercel Postgres** (powered by Neon) with zero code changes!

### How to Connect Vercel Postgres:
1. Open your project on the [Vercel Dashboard](https://vercel.com/dashboard).
2. Navigate to the **Storage** tab.
3. Click **"Create Database"** and select **"Postgres"**.
4. Choose a database name (e.g. `rakshak-db`) and select your region.
5. Click **"Connect to Project"** and select your **Rakshak** project.
6. Vercel will automatically inject `POSTGRES_URL`, `POSTGRES_PRISMA_URL`, and other database environment variables into your deployment.
7. During the next deployment, `build_files.sh` will automatically run `python3 manage.py migrate --noinput` to create all database tables in your Postgres database!

---

## ☁️ How to Deploy on Vercel

### Method 1: Deploy via Vercel Web Dashboard (Recommended)

1. Go to [Vercel Dashboard](https://vercel.com/new) and click **"Add New" > "Project"**.
2. Import your **`Vibhas20498/Rakshak`** GitHub repository.
3. In the project configuration:
   - **Framework Preset**: Other (automatically detected)
   - **Root Directory**: `./`
4. Add **Environment Variables**:
   - `SECRET_KEY`: *(Generate a secure random string)*
   - `DEBUG`: `False`
   - `ALLOWED_HOSTS`: `.vercel.app,localhost,127.0.0.1`
5. Connect **Storage > Postgres** as described in the Database section above.
6. Click **Deploy**.

---

## 📄 License
This project is open-source and available under the [MIT License](LICENSE).
