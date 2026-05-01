import express from 'express';
import cors from 'cors';
import helmet from 'helmet';
import routers from './routers/guia.route.js';
import { errorHandler } from './middlewares/errorHandler.js';

const app = express();

// Middlewares globales
app.use(helmet());
app.use(cors());
app.use(express.json());

// Rutas
app.use('/api/tracking/', routers);

// Manejo de rutas no encontradas
app.use((req, res) => {
    res.status(404).json({ message: 'Ruta no encontrada' });
});

// Middleware de errores (Siempre va al final)
app.use(errorHandler);

const PORT = process.env.PORT || 3000;


app.listen(PORT, () => {
    console.log(`Servidor ok `);
});



