// src/public/js/auth.js

// Decode JWT & check expiry
export function isTokenExpired(token) {
  try {
    const payload = JSON.parse(atob(token.split('.')[1]));
    const expiry = payload.exp * 1000;
    return Date.now() > expiry;
  } catch (e) {
    return true; // invalid token == expired
  }
}

// Auto redirect if logged in (used on login/register pages)
export function redirectIfLoggedIn() {
  const token = localStorage.getItem("token");
  if (token && !isTokenExpired(token)) {
    // go to dashboard route your server serves
    window.location.href = "/dashboard";
  }
}

// Ensure auth on protected pages (used on dashboard)
export function requireAuth() {
  const token = localStorage.getItem("token");
  const user = JSON.parse(localStorage.getItem("user") || "null");

  if (!token || !user || isTokenExpired(token)) {
    localStorage.removeItem("token");
    localStorage.removeItem("user");
    window.location.href = "/auth/login";
  }
}

// Logout helper
export function logout() {
  localStorage.removeItem("token");
  localStorage.removeItem("user");
  window.location.href = "/auth/login";
}

// Auto-expire watcher (call on dashboard)
export function autoExpireWatcher(intervalMs = 5000) {
  setInterval(() => {
    const token = localStorage.getItem("token");
    if (token && isTokenExpired(token)) {
      // notify and force logout
      try { alert("Session expired. Please login again."); } catch(e){}
      logout();
    }
  }, intervalMs);
}
