import pg from 'pg'; const { Pool } = pg;
const pool = new Pool({ connectionString: process.env.DATABASE_URL, ssl: process.env.DATABASE_URL && process.env.DATABASE_URL.includes('render.com') ? { rejectUnauthorized:false } : undefined });
export async function query(text, params){ const client = await pool.connect(); try{ return await client.query(text, params);} finally{ client.release(); } }
