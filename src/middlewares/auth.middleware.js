import jwt from "jsonwebtoken";
import db from "../config/db.js";

export const protect = async (req, res, next) => {
  try {
    let token;

    // Token from headers → Authorization: Bearer xxxxx
    if (
      req.headers.authorization &&
      req.headers.authorization.startsWith("Bearer")
    ) {
      token = req.headers.authorization.split(" ")[1];
    }

    if (!token) {
      return res.status(401).json({ message: "Not authorized, no token" });
    }

    // Verify token
    const decoded = jwt.verify(token, process.env.JWT_SECRET);

    // Fetch user from DB
    const [rows] = await db.query("SELECT id, name, phone, email FROM users WHERE id = ?", [
      decoded.id,
    ]);

    if (rows.length === 0) {
      return res.status(401).json({ message: "User not found" });
    }

    // Attach user to req
    req.user = rows[0];

    next();
  } catch (err) {
    console.error("Auth Middleware Error:", err);
    return res.status(401).json({ message: "Token failed or expired" });
  }
};
