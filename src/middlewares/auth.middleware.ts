import { Request, Response, NextFunction } from 'express';
import jwt from 'jsonwebtoken';

export const verifyToken = (req: Request, res: Response, next: NextFunction) => {
    const authHeader = req.headers['authorization'];
    const token = authHeader && authHeader.split(' ')[1]; // Obtiene el token del Bearer

    if (!token) {
        return res.status(401).json({ error: 'Acceso denegado. Se requiere token.' });
    }

    try {
        const decoded = jwt.verify(token, process.env.JWT_SECRET || 'secret_almo_2026') as any;

        // Verificamos que sea un invitado con permiso de lectura
        if (decoded.role === 'guest' || decoded.role === 'admin') {
            next(); // Todo bien, continúa a la consulta SQL
        } else {
            res.status(403).json({ error: 'No tienes permisos suficientes' });
        }
    } catch (error) {
        res.status(403).json({ error: 'Token inválido o expirado' });
    }
};