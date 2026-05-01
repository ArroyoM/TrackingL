import { pool } from '../config/db.js';
import { Guia } from '../interface/guia.interface';
import { RowDataPacket } from 'mysql2';

export class GuiaService {

    static async GuiaId(id: string): Promise<Guia[]> {

        const [rows] = await pool.query<RowDataPacket[]>(`
            SELECT 
                env.NUMERO_GUIA AS GUIA,
                b.NOMBRE AS BODEGA, 
                e.NOMBRE AS ESTADO, 
                h.createdAt AS FECHA 
            FROM HISTORIAL_MOVIMIENTOS h
                JOIN ENVIOS env ON h.ENVIO_ID = env.id
                JOIN ESTADOS e ON h.ESTADO_ID = e.id
                JOIN BODEGAS b ON h.BODEGA_ID = b.id
                WHERE env.NUMERO_GUIA = ?
                ORDER BY h.createdAt DESC;`, [id]);

        return rows as Guia[];
    }

}