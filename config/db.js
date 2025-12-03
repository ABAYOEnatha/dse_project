import mysql from "mysql2";

// Hardcoded DB connection for testing
export const db = mysql.createPool({
  host: "127.0.0.1",      // replace with your DB host if different
  user: "root",            // replace with your DB user
  password: "",            // replace with your DB password
  database: "dsee_backend",// replace with your DB name
  port: 3306
});

// Test connection
db.getConnection((err, connection) => {
  if (err) {
    console.error("Database connection failed:", err);
  } else {
    console.log("Database connected successfully");
    connection.release();
  }
});
