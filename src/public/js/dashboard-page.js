// src/public/js/dashboard-page.js
import { requireAuth, autoExpireWatcher, logout } from "/public/js/auth.js";

document.addEventListener("DOMContentLoaded", () => {
  requireAuth();         // will redirect to /auth/login if no valid token
  autoExpireWatcher();  // auto logout when token expires

  const user = JSON.parse(localStorage.getItem("user") || "null");
  if (user) {
    document.getElementById("userName").textContent = user.name || "";
    document.getElementById("userPhone").textContent = user.phone || "";
    document.getElementById("userEmail").textContent = user.email || "";
    document.getElementById("userRole").textContent = user.role || "";
  }

  document.getElementById("btnLogout").addEventListener("click", () => {
    logout();
  });
});
