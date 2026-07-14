const express = require('express');
const cors = require('cors');
const helmet = require('helmet');
const rateLimit = require('express-rate-limit');
const path = require('path');
require('dotenv').config();
const routes = require('./routes');

const app = express();
app.set('trust proxy', 1);
app.use(helmet({ crossOriginResourcePolicy: { policy: 'cross-origin' } }));
app.use(cors({ origin: process.env.CORS_ORIGIN?.split(',') || true, credentials: true }));
app.use(rateLimit({ windowMs: 60_000, limit: 120, standardHeaders: true, legacyHeaders: false }));
app.use(express.json({ limit: '2mb' }));
app.use(express.urlencoded({ extended: true, limit: '2mb' }));
app.use('/uploads', express.static(path.resolve(process.env.UPLOAD_DIR || 'uploads')));
app.use('/api/v1', routes);
app.get('/health', (_req, res) => res.json({ ok: true, name: 'PixelFlow API' }));
app.use((req, res) => res.status(404).json({ error: { code: 'NOT_FOUND', message: 'Route not found' } }));
app.use((err, _req, res, _next) => {
  const status = err.status || 500;
  res.status(status).json({ error: { code: err.code || 'SERVER_ERROR', message: status === 500 ? 'Internal server error' : err.message } });
});

if (require.main === module) {
  app.listen(Number(process.env.PORT || 8080), () => console.log(`PixelFlow API listening on ${process.env.PORT || 8080}`));
}
module.exports = app;
