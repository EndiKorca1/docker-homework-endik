const express = require("express");
const mysql = require("mysql2");

const app = express();
const port = process.env.PORT || process.env.APP_PORT || 3000;

const db = mysql.createConnection({
  host: process.env.DB_HOST || "db",
  user: process.env.MYSQL_USER,
  password: process.env.MYSQL_PASSWORD,
  database: process.env.MYSQL_DATABASE,
});

app.get("/", (req, res) => {
  db.query("SELECT 1", (err, result) => {
    if (err) return res.status(500).json(err);
    res.json({ message: "App + MySQL working 🚀", result });
  });
});

app.listen(port, () => console.log(`Server running on port ${port}`));
