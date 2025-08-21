import express from "express";
import dbConnect from "./db.js";

// Initialize Express
const app = express();


// http://localhost:3000/api/posts
app.get("/api/posts", async (req, res) => {
   try {
    const [blogs] = await dbConnect.query("SELECT * FROM posts");
    res.json(blogs);
   } catch (error) {
     console.error("Database error:", error);
     res.status(500).json({message: "Server error: Error fetching posts"})
   }
});



// http://localhost:3000/api/register

// http://localhost:3000/api/login



// Set the port
const PORT = process.env.PORT;




























// Start the server
app.listen(PORT, () => {
    console.log(`Server is running on port http://localhost:${PORT}`);
});