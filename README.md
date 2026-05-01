# 📦 TrackingL - Sistema de Logística y Rastreo

Sistema de rastreo de guías en tiempo real desarrollado con **Node.js**, **TypeScript** y **MySQL**. El proyecto utiliza **JWT (JSON Web Tokens)** para asegurar las consultas de los usuarios de forma transparente y está completamente dockerizado para facilitar su despliegue.

## 🚀 Características

*   **Rastreo en tiempo real:** Consulta de ubicación actual y registro de fecha/hora.
*   **Historial Completo:** Línea de tiempo detallada del recorrido del paquete por diferentes bodegas.
*   **Seguridad con JWT:** Implementación de tokens de corta duración para invitados (Guest Tokens).
*   **Arquitectura:** Backend basado en controladores, servicios y middlewares.
*   **Infraestructura:** Despliegue simplificado mediante Docker y Docker Compose.

---

## 🛠️ Requisitos Previos

Antes de comenzar, asegúrate de tener instalado:
*   [Docker Desktop](https://www.docker.com/products/docker-desktop/)
*   [Node.js](https://nodejs.org/) (Versión 18 o superior - para pruebas locales)
*   [Git](https://git-scm.com/)

---

## ⚙️ Instalación y Configuración

Sigue estos pasos para poner en marcha el proyecto en tu entorno local:

### 1. Clonar el repositorio
```bash
clone el repositorio 
cd TrackingL

# Configurar variables de entorno ejemplo

PORT=3000
DB_HOST=mysql-db
DB_USER=root
DB_PASSWORD=root_password
DB_NAME=logistica_db
JWT_SECRET=tu_clave_secreta_aqui


# Ejecución con Docker
# Construir e iniciar los contenedores
docker-compose up --build

# si el da error del directorio dist ejecutar
npx tsc

# api 
http://localhost:3000


# Pagina del cliente 
abrir la pagina index.html 
ingresar un numero de guia ejemplo ALMO4745 , ALMO4748


# Datos de Prueba en la carpeta script
al ejecuta docker-compose up --build crear la tablas y ingresa datos de pruebas 

#erDiagram

    ENVIOS ||--o{ HISTORIAL_MOVIMIENTOS : "tiene"
    BODEGAS ||--o{ HISTORIAL_MOVIMIENTOS : "registra"
    ESTADOS ||--o{ HISTORIAL_MOVIMIENTOS : "clasifica"

    ENVIOS {
        int id PK
        string numero_guia UK "Índice de búsqueda"
        string cliente_nombre
        datetime fecha_creacion
    }

    HISTORIAL_MOVIMIENTOS {
        int id PK
        int envio_id FK
        int bodega_id FK
        int estado_id FK
        datetime fecha_hora "Ordenado DESC para el Frontend"
        text observaciones
    }

    BODEGAS {
        int id PK
        string nombre
        string direccion
    }

    ESTADOS {
        int id PK
        string nombre "Recibido, En Tránsito, etc."
    }