import { Request, Response } from 'express';
import jwt from 'jsonwebtoken';

export const getGuestToken = (req: Request, res: Response) => {
    try {
        // Generamos un token con un payload que indica que es un invitado
        const token = jwt.sign(
            { role: 'guest', permissions: ['read_tracking'] },
            process.env.JWT_SECRET || 'secret_almo_2026',
            { expiresIn: '15m' } // Expira rápido por seguridad
        );

        res.json({ token });
    } catch (error) {
        res.status(500).json({ error: 'Error al generar token de acceso' });
    }
};