import { Router } from 'express';
import { GuiaController } from '../controllers/guia.controller.js';
import { getGuestToken } from '../controllers/auth.controller.js';
import { verifyToken } from '../middlewares/auth.middleware.js';

const routers = Router();

routers.get('/token', getGuestToken);
routers.get('/:guia', verifyToken, GuiaController.guia);


export default routers;