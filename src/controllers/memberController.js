const memberService = require('../services/memberService');

async function createMember(req, res, next) {
  try {
    const newMember = await memberService.createMember(req.body);
    res.status(201).json({ data: newMember });
  } catch (err) {
    next(err);
  }
}

module.exports = { createMember };
