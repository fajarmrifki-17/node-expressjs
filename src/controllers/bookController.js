const bookService = require('../services/bookService');

async function listBooks(req, res, next) {
  try {
    const { title, author, page, limit } = req.query;
    const result = await bookService.listBooks({
      title, author,
      page: page ? parseInt(page, 10) : 1,
      limit: limit ? parseInt(limit, 10) : 10
    });
    res.json(result);
  } catch (err) {
    next(err);
  }
}

module.exports = { listBooks };
