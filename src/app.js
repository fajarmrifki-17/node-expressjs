// src/app.js
const express = require('express');
require('dotenv').config();
const bookRoutes = require('./routes/bookRoutes');
const memberRoutes = require('./routes/memberRoutes');
const borrowingRoutes = require('./routes/borrowingRoutes');

const app = express();
app.use(express.json());

// API prefix
app.use('/api', bookRoutes);
app.use('/api', memberRoutes);
app.use('/api', borrowingRoutes);

// Health check
app.get('/', (req, res) => res.send('Library API is running'));

// Error handler
app.use((err, req, res, next) => {
  console.error(err);
  const status = err.status || 500;
  res.status(status).json({
    error: {
      message: err.message || 'Internal Server Error'
    }
  });
});

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`Server running on port ${port}`));
