import { Request, Response, NextFunction } from 'express';
import { GuiaService } from '../services/guia.service.js';

export class GuiaController {

    static async guia(req: Request, res: Response, next: NextFunction) {
        try {
            const guia = await GuiaService.GuiaId(req.params.guia);
            if (!guia) {
                res.status(404).json({ message: 'Numero de Guia no encontrado' });
                return;
            }
            res.json(guia);
        } catch (error) { next(error); }
    }
}