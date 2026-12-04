const express = require('express');
const os = require('os');

const app = express();
const PORT = process.env.PORT || 8080;
const APP_ENV = process.env.APP_ENV || 'dev';
const APP_VERSION = process.env.APP_VERSION || '1.0.0';
let requestCount = 0;

app.use((req, res, next) => {
  requestCount++;
  next();
});

app.get('/health', (req, res) => {
  res.status(200).json({ status: 'UP', service: 'backend-api', version: APP_VERSION });
});

app.get('/api/info', (req, res) => {
  res.status(200).json({
    service: 'enterprise-backend-api',
    version: APP_VERSION,
    environment: APP_ENV,
    podHostname: os.hostname(),
    timestamp: new Date().toISOString()
  });
});

app.get('/metrics', (req, res) => {
  res.set('Content-Type', 'text/plain; version=0.0.4');
  res.send(
    `# HELP backend_api_http_requests_total Total HTTP requests handled\n` +
    `# TYPE backend_api_http_requests_total counter\n` +
    `backend_api_http_requests_total{env="${APP_ENV}",version="${APP_VERSION}"} ${requestCount}\n`
  );
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`backend-api v${APP_VERSION} (${APP_ENV}) listening on port ${PORT}`);
});
