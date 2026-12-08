import { Pool } from "pg";
import { config } from "dotenv";
config();
const pool = new Pool ({
    host: process.env.DB_HOST,
    port: process.env.DB_PORT,
    user: process.env.DB_USER,
    password: process.env.DB_PASS,
    database: process.env.DB_DATABASE
}); 
pool.on('error', (err) =>{
    console.log(`There is problem with connection to Postgresql`, err.message)
}
);
export {
    pool
};