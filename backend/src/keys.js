"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
require("./env");
const env = process.env;
exports.default = {
    // Conexion a PostgreSQL (configurable en .env)
    database_local: {
        host: env.DB_HOST || 'localhost',
        user: env.DB_USER || 'facturacion',
        password: env.DB_PASSWORD,
        database: env.DB_NAME || 'facturacion_local',
        port: Number(env.DB_PORT || 5432),
        ssl: env.DB_SSL === 'true' ? { rejectUnauthorized: false } : undefined,
    },
    // Correo saliente para envio de facturas electronicas
    mail: {
        host: env.MAIL_HOST || 'mail.effectivesoftware.com.co',
        port: Number(env.MAIL_PORT || 465),
        user: env.MAIL_USER,
        pass: env.MAIL_PASSWORD,
    },
};
