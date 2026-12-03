// Configuracion de pm2 para ejecutar el backend como proceso permanente.
// Uso:  pm2 start ecosystem.config.js   &&   pm2 save
module.exports = {
  apps: [
    {
      name: "facturacion-backend",
      script: "src/index.js",
      cwd: __dirname,
      instances: 1,
      exec_mode: "fork",
      autorestart: true,
      watch: false,
    },
  ],
};
