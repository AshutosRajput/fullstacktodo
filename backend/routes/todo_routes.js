const express = require('express');
const router = express.Router();
const Todo = require('../models/todo');

// Get all todos
router.get('/', async (req, res) => {
  const todos = await Todo.find();
  res.json(todos);
});

// Get todo by ID
router.get('/:id', async (req, res) => {
  const todo = await Todo.findById(req.params.id);
  if (!todo) return res.status(404).json({ message: 'Todo not found' });
  res.json(todo);
});

// Add new todo
router.post('/', async (req, res) => {
  try {
    const { title, description } = req.body;

    // Validate required fields
    if (!title || !description) {
      return res.status(400).json({ message: 'Title and description are required.' });
    }

    // Validate length
    if (title.length > 100 || description.length > 500) {
      return res.status(400).json({ message: 'Title or description too long.' });
    }

    const newTodo = new Todo({
      title,
      description,
      completed: req.body.completed ?? false, // default to false
      createdAt: new Date(),
      updatedAt: new Date(),
    });

    await newTodo.save();
    res.status(201).json(newTodo);

  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Server error' });
  }
});


// Update todo
router.put('/:id', async (req, res) => {
  const updatedTodo = await Todo.findByIdAndUpdate(
    req.params.id,
    req.body,
    { new: true } // Return the updated document
  );
  if (!updatedTodo) return res.status(404).json({ message: 'Todo not found' });
  res.json(updatedTodo);
});

// Delete todo
router.delete('/:id', async (req, res) => {
  const deletedTodo = await Todo.findByIdAndDelete(req.params.id);
  if (!deletedTodo) return res.status(404).json({ message: 'Todo not found' });
  res.status(204).send();
});

module.exports = router;