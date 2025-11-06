// RNO: RA2311047010112
import express from "express";
import cors from "cors";
import mysql from "mysql2/promise";
import dotenv from "dotenv";
dotenv.config();
const app = express();
app.use(cors());
app.use(express.json());

const pool = mysql.createPool({
  host: process.env.DB_HOST,
  user: process.env.DB_USER,
  password: process.env.DB_PASS,
  database: process.env.DB_NAME,
  waitForConnections: true,
  connectionLimit: 10
});

// Fetch all items
app.get("/api/items", async (req, res) => {
  const [rows] = await pool.query("SELECT * FROM Item");
  res.json(rows);
});

// Update quantity (creates notification if below reorder)
app.put("/api/items/:id", async (req, res) => {
  const { qty } = req.body;
  const { id } = req.params;
  await pool.query("UPDATE Item SET Qty = ? WHERE Item_ID = ?", [qty, id]);
  const [item] = await pool.query("SELECT * FROM Item WHERE Item_ID = ?", [id]);
  const it = item[0];
  if (it.Qty < it.Reorder_Level) {
    await pool.query("INSERT INTO Notifications (Item_ID, Message) VALUES (?, ?)", [
      id,
      `Stock for ${it.Product_Name} is low. Current Qty: ${it.Qty}`
    ]);
  }
  res.json({ success: true });
});

// Get notifications
app.get("/api/notifications", async (req, res) => {
  const [rows] = await pool.query("SELECT * FROM Notifications ORDER BY Created_At DESC");
  res.json(rows);
});

const PORT = process.env.PORT || 3000;
app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
