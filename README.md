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
- **Frontend**: HTML5, CSS3, Font Awesome, Responsive Design
- **Static Assets**: WhiteNoise
- **Deployment**: Vercel Serverless Functions / CDN
- **Database**: SQLite (Local Dev) / PostgreSQL (Production ready via `DATABASE_URL`)

---

## 🚀 Getting Started (Local Development)

### 1. Clone the repository
```bash
git clone https://github.com/<your-username>/Rakshak.git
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

## 📦 How to Push to GitHub

1. **Initialize git (if not already initialized)**:
   ```bash
   git init
   git add .
   git commit -m "feat: initial commit for Rakshak Women Safety Platform"
   ```

2. **Create a new GitHub repository**:
   - Go to [GitHub](https://github.com/new) and create a new repository named `Rakshak` (leave it empty without initializing README/.gitignore).

3. **Add remote and push**:
   ```bash
   git branch -M main
   git remote add origin https://github.com/<your-username>/Rakshak.git
   git push -u origin main
   ```

---

## ☁️ How to Deploy on Vercel

### Method 1: Deploy via Vercel Web Dashboard (Recommended)

1. Go to [Vercel Dashboard](https://vercel.com/new) and click **"Add New" > "Project"**.
2. Import your **Rakshak** GitHub repository.
3. In the project configuration:
   - **Framework Preset**: Other (automatically detected from `vercel.json` and `manage.py`)
   - **Root Directory**: `./` (leave default)
4. Add **Environment Variables**:
   - `SECRET_KEY`: *(Generate a secure random string)*
   - `DEBUG`: `False`
   - `ALLOWED_HOSTS`: `.vercel.app,localhost,127.0.0.1`
   - `DATABASE_URL`: *(Optional: PostgreSQL URL from Supabase, Neon, or Railway if using a database)*
5. Click **Deploy**.

### Method 2: Deploy via Vercel CLI

```bash
# Install Vercel CLI globally
npm i -g vercel

# Login to Vercel
vercel login

# Deploy to preview
vercel

# Deploy to production
vercel --prod
```

---

## 📄 License
This project is open-source and available under the [MIT License](LICENSE).
