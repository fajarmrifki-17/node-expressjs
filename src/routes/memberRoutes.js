const express = require('express');
const router = express.Router();
const memberController = require('../controllers/memberController');
const borrowingController = require('../controllers/borrowingController');

router.post('/members', memberController.createMember);
router.get('/members/:id/borrowings', borrowingController.getMemberBorrowings);

module.exports = router;
