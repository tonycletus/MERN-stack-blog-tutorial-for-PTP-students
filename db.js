import mysql from "mysql2/promise";
import dotenv from "dotenv";
dotenv.config();

const dbConnect = await mysql.createConnection({
    host: process.env.DBHOST,
    user: process.env.DBUSER,
    password: process.env.DBPASSWORD,
    database: process.env.DBNAME
});

console.log("Successfully connected to MySQL");

export default dbConnect;