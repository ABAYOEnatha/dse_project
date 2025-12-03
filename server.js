import dotenv from "dotenv"; 
dotenv.config(); 
import express from "express"; 
import cors from "cors"; 
import authRoutes from "./routes/authRoutes.js"; 
import itemRoutes from "./routes/itemRoutes.js"; 
import bodyParser from "body-parser";

const app = express(); 
app.use(cors()); 
app.use(express.json()); 
app.use(bodyParser.json())
// Routes 
app.use("/api/auth", authRoutes); 
app.use("/api/items", itemRoutes); 
app.listen(5000, () => console.log("Server running on port 5000"));