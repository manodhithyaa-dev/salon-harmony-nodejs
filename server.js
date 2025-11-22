import express from "express";
import cors from "cors";
import dotenv from "dotenv";
import path from "path";
import { fileURLToPath } from "url";

dotenv.config();

const app = express();
const PORT = process.env.PORT;

// Fix __dirname in ES modules
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

// Middlewares
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Static files
app.use("/public", express.static(path.join(__dirname, "src/public")));

// DB import
import db from "./src/config/db.js";

// Test DB
db.getConnection()
  .then(() => console.log("MySQL Connected ✔️"))
  .catch((err) => {
    console.error("❌ DB Error:", err);
    process.exit(1);
  });

// Auth Routes
import authRoutes from "./src/routes/authRoutes.js";
app.use("/api/auth", authRoutes);

// Serve Login Page
app.get("/login", (req, res) => {
  res.redirect("/auth/login");
});

app.get("/auth/login", (req, res) => {
  res.sendFile(path.join(__dirname, "src/public/login.html"));
});

// Serve Register Page
app.get("/register", (req, res) => {
  res.redirect("/auth/register");
});

app.get("/auth/register", (req, res) => {
  res.sendFile(path.join(__dirname, "src/public/register.html"));
});

app.get("/dashboard", (req, res) => {
  res.sendFile(path.join(__dirname, "src/public/dashboard.html"));
});

// Root
app.get("/", (req, res) => {
  res.json({ message: "Salon Harmony API Running 🚀" });
});

// Error Handler
app.use((err, req, res, next) => {
  console.error("🔥 Error:", err);
  res.status(500).json({ error: "Internal Server Error" });
});

// Start Server
app.listen(PORT, () => {
  console.log(`Server running on http://localhost:${PORT}`);
});
