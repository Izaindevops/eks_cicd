const express = require('express');

const app = express();
const PORT = 3000;

app.get('/health', (req, res) => {
    res.json({ status: 'ok' });
});

app.listen(3000, '0.0.0.0', () => {
  console.log('Server running on http://0.0.0.0:3000');
});
