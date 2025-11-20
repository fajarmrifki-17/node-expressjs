const borrowingService = require('../services/borrowingService');

async function createBorrowing(req, res, next) {
  try {
    const { book_id, member_id } = req.body;
    if (!book_id || !member_id) {
      return res.status(400).json({ message: 'book_id and member_id are required' });
    }
    const borrowing = await borrowingService.borrowBook({ book_id, member_id });
    res.status(201).json({ data: borrowing });
  } catch (err) {
    next(err);
  }
}

async function returnBorrowing(req, res, next) {
  try {
    const { id } = req.params;
    const result = await borrowingService.returnBook(id);
    res.json({ data: result });
  } catch (err) {
    next(err);
  }
}

async function getMemberBorrowings(req, res, next) {
  try {
    const { id } = req.params;
    const { status, page, limit } = req.query;
    const result = await borrowingService.getMemberBorrowings(id, {
      status,
      page: page ? parseInt(page, 10) : 1,
      limit: limit ? parseInt(limit, 10) : 10
    });
    res.json(result);
  } catch (err) {
    next(err);
  }
}

module.exports = { createBorrowing, returnBorrowing, getMemberBorrowings };
