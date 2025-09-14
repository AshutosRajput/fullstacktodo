  const express = require('express');
  const mongoose = require('mongoose');
  const bodyParser = require('body-parser');
  const cors = require('cors');
  const todoRoutes = require('./routes/todo_routes'); // your separate route file

  // Create Express app
  const app = express();
  app.use(cors());
  app.use(bodyParser.json());

  // Connect to MongoDB
  mongoose.connect('mongodb://localhost:27017/todo_app', {
    useNewUrlParser: true,
    useUnifiedTopology: true
  }).then(() => console.log('MongoDB connected'))
    .catch(err => console.log(err));

  // Use todo routes
  app.use('/todos', todoRoutes);

  // Start server
  const PORT =  3000;
  app.listen(PORT, () => console.log(`Server running on http://localhost:${PORT}`));
