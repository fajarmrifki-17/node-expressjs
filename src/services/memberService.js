// src/services/memberService.js
const db = require('../config/database');
const Joi = require('joi');

const memberSchema = Joi.object({
  name: Joi.string().max(255).required(),
  email: Joi.string().email().max(255).required(),
  phone: Joi.string().max(15).required(),
  address: Joi.string().required()
});

async function createMember(payload) {
  const { error, value } = memberSchema.validate(payload);
  if (error) throw { status: 400, message: error.details[0].message };

  // Check unique email
  const exists = await db.query('SELECT id FROM members WHERE email = $1', [value.email]);
  if (exists.rows.length) throw { status: 409, message: 'Email already exists' };

  const insert = `
    INSERT INTO members (name, email, phone, address)
    VALUES ($1, $2, $3, $4)
    RETURNING id, name, email, phone, address, created_at
  `;
  const res = await db.query(insert, [value.name, value.email, value.phone, value.address]);
  return res.rows[0];
}

async function getBorrowingCount(memberId) {
  const res = await db.query(
    "SELECT COUNT(*) FROM borrowings WHERE member_id = $1 AND status = 'BORROWED'",
    [memberId]
  );
  return parseInt(res.rows[0].count, 10);
}

module.exports = {
  createMember,
  getBorrowingCount
};
