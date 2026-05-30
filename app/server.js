const express = require('express');
const app = express();
const PORT = process.env.PORT || 3000;

app.get('/', (req, res) => {
  res.json({ message: 'Hello from Demo App', env: process.env.NODE_ENV || 'development' });
});

app.get('/health', (req, res) => {
  res.status(200).send('ok');
});

app.listen(PORT, () => console.log(`App listening on port ${PORT}`));
