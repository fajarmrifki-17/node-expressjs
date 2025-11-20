// src/services/bookService.js
const db = require('../config/database');

async function listBooks({ title, author, page = 1, limit = 10 }) {
  const offset = (page - 1) * limit;
  const filters = [];
  const values = [];

  if (title) {
    values.push(`%${title.toLowerCase()}%`);
    filters.push(`LOWER(title) LIKE $${values.length}`);
  }
  if (author) {
    values.push(`%${author.toLowerCase()}%`);
    filters.push(`LOWER(author) LIKE $${values.length}`);
  }

  const where = filters.length ? `WHERE ${filters.join(' AND ')}` : '';
  const dataQuery = `
    SELECT id, title, author, published_year, stock, isbn
    FROM books
    ${where}
    ORDER BY title
    LIMIT $${values.length + 1} OFFSET $${values.length + 2}
  `;
  values.push(limit, offset);

  const countQuery = `SELECT COUNT(*) FROM books ${where}`;

  const [dataRes, countRes] = await Promise.all([
    db.query(dataQuery, values),
    db.query(countQuery, values.slice(0, Math.max(0, values.length - 2)))
  ]);

  const total = parseInt(countRes.rows[0].count, 10);
  const totalPages = Math.ceil(total / limit);

  const data = dataRes.rows.map(r => ({
    ...r,
    available: r.stock > 0
  }));

  return {
    data,
    pagination: {
      total,
      page,
      limit,
      totalPages
    }
  };
}

module.exports = {
  listBooks
};
