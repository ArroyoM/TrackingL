import mysql from 'mysql2/promise';
import dotenv from 'dotenv';

dotenv.config();

export const pool = mysql.createPool({
    host: process.env.DATABASE_HOST || 'mysql-db',
    user: process.env.DATABASE_USER || 'root',
    password: process.env.DATABASE_PASSWORD || 'root_password',
    database: process.env.DATABASE_NAME || 'Tracking',
    waitForConnections: true,
    connectionLimit: 10,
    queueLimit: 0
});