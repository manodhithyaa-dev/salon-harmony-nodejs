# Billing Software

A lightweight billing and authentication system built using **Node.js**, **Express**, **MySQL**, and **vanilla JavaScript**, following a clean MVC-style folder structure.

---

## 📁 Project Structure

```
src
├── config
│   └── db.js                 # Database connection setup
├── controllers
│   └── auth.controller.js    # Authentication logic
├── middlewares
│   └── auth.middleware.js    # JWT / session validation
├── public
│   ├── css
│   │   └── style.css         # Global styles
│   ├── dashboard.html        # Dashboard page (protected)
│   ├── js
│   │   ├── auth.js           # Shared auth utilities
│   │   ├── dashboard-page.js # Dashboard logic
│   │   ├── login-page.js     # Login page logic
│   │   └── register-page.js  # Register page logic
│   ├── login.html            # Login UI
│   └── register.html         # Register UI
├── routes
│   └── authRoutes.js         # Auth-related routes
└── views
    ├── layouts               # Templates
    └── partials              # Shared view components
```

---

## 🚀 Features

* User registration & login
* JWT authentication
* Protected dashboard page
* Clean and modular code structure
* MySQL database integration
* Client-side validation and dynamic UI updates

---

## 🛠️ Installation & Setup

### 1️⃣ Clone the repository

```bash
git clone <repo-url>
cd project-folder
```

### 2️⃣ Install dependencies

```bash
npm install
```

### 3️⃣ Configure environment variables

Create a `.env` file:

```
PORT=5000
DB_HOST=localhost
DB_USER=root
DB_PASS=
DB_NAME=billing_db
JWT_SECRET=your_secret_key
```

### 4️⃣ Start the server

```bash
npm start
```

Or for development:

```bash
npm run dev
```

---

## 🗄️ Database Setup

Create a MySQL database:

```sql
CREATE DATABASE billing_db;
```

Make sure the credentials match your `.env` file.

---

## 📡 API Endpoints

| Method | Endpoint             | Description                  |
| ------ | -------------------- | ---------------------------- |
| POST   | `/api/auth/register` | Register new user            |
| POST   | `/api/auth/login`    | Login user & return token    |
| GET    | `/api/auth/me`       | Get user profile (protected) |

---

## 📜 Scripts

| Script        | Description                           |
| ------------- | ------------------------------------- |
| `npm start`   | Start production server               |
| `npm run dev` | Start development server with nodemon |

---

## 🎨 Frontend

Frontend pages are in the `public/` directory and use vanilla JS for form handling, validation, and API requests.

* `login.html` → Login page
* `register.html` → Registration page
* `dashboard.html` → Protected dashboard (requires JWT)

---

## 🔐 Authentication Flow

1. User submits login form
2. Backend returns JWT token
3. Token stored in **localStorage**
4. Protected routes verify JWT via middleware

---

## 🤝 Contributing

Pull requests are welcome! Follow clean code conventions and maintain structure.

---

## 📄 License

This project is open-source and available under the MIT License.
