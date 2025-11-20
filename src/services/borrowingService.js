// src/services/borrowingService.js
const db = require('../config/database');

async function borrowBook({ book_id, member_id }) {
  const client = await db.getClient();
  try {
    await client.query('BEGIN');

    // 1. Check book stock
    const bookRes = await client.query('SELECT stock FROM books WHERE id = $1 FOR UPDATE', [book_id]);
    if (!bookRes.rows.length) throw { status: 404, message: 'Book not found' };
    const stock = bookRes.rows[0].stock;
    if (stock <= 0) throw { status: 400, message: 'Book out of stock' };

    // 2. Check member exists and their borrow count
    const memRes = await client.query('SELECT id FROM members WHERE id = $1', [member_id]);
    if (!memRes.rows.length) throw { status: 404, message: 'Member not found' };

    const countRes = await client.query(
      "SELECT COUNT(*) FROM borrowings WHERE member_id = $1 AND status = 'BORROWED'",
      [member_id]
    );
    const currentBorrowed = parseInt(countRes.rows[0].count, 10);
    if (currentBorrowed >= 3) throw { status: 400, message: 'Member has reached borrow limit (3)' };

    // 3. Decrease book stock
    await client.query('UPDATE books SET stock = stock - 1, updated_at = CURRENT_TIMESTAMP WHERE id = $1', [book_id]);

    // 4. Create borrowing record
    const insertSql = `
      INSERT INTO borrowings (book_id, member_id, borrow_date, status)
      VALUES ($1, $2, CURRENT_DATE, 'BORROWED')
      RETURNING id, book_id, member_id, borrow_date, status
    `;
    const insertRes = await client.query(insertSql, [book_id, member_id]);

    await client.query('COMMIT');
    return insertRes.rows[0];

  } catch (err) {
    await client.query('ROLLBACK');
    throw err;
  } finally {
    client.release();
  }
}

async function returnBook(borrowingId) {
  const client = await db.getClient();
  try {
    await client.query('BEGIN');

    // Lock the borrowing row
    const borrowRes = await client.query('SELECT * FROM borrowings WHERE id = $1 FOR UPDATE', [borrowingId]);
    if (!borrowRes.rows.length) throw { status: 404, message: 'Borrowing record not found' };
    const borrow = borrowRes.rows[0];
    if (borrow.status !== 'BORROWED') throw { status: 400, message: 'Book already returned' };

    // Increase book stock
    await client.query('UPDATE books SET stock = stock + 1, updated_at = CURRENT_TIMESTAMP WHERE id = $1', [borrow.book_id]);

    // Update borrowing record
    await client.query(
      'UPDATE borrowings SET status = $1, return_date = CURRENT_DATE, updated_at = CURRENT_TIMESTAMP WHERE id = $2',
      ['RETURNED', borrowingId]
    );

    await client.query('COMMIT');
    return { id: borrowingId, status: 'RETURNED', return_date: (new Date()).toISOString().split('T')[0] };

  } catch (err) {
    await client.query('ROLLBACK');
    throw err;
  } finally {
    client.release();
  }
}

async function getMemberBorrowings(memberId, { status, page = 1, limit = 10 }) {
  const offset = (page - 1) * limit;
  const values = [memberId];
  let where = 'WHERE b.member_id = $1';
  if (status) {
    values.push(status);
    where += ` AND b.status = $${values.length}`;
  }
  const dataQuery = `
    SELECT b.id as borrowing_id, b.borrow_date, b.return_date, b.status,
           bk.id as book_id, bk.title, bk.author, bk.published_year, bk.isbn
    FROM borrowings b
    JOIN books bk ON bk.id = b.book_id
    ${where}
    ORDER BY b.borrow_date DESC
    LIMIT $${values.length + 1} OFFSET $${values.length + 2}
  `;
  values.push(limit, offset);

  const countQuery = `SELECT COUNT(*) FROM borrowings b ${where}`;

  const [dataRes, countRes] = await Promise.all([
    db.query(dataQuery, values),
    db.query(countQuery, values.slice(0, Math.max(0, values.length - 2)))
  ]);

  const total = parseInt(countRes.rows[0].count, 10);
  const totalPages = Math.ceil(total / limit);

  return {
    data: dataRes.rows.map(r => ({
      id: r.borrowing_id,
      borrow_date: r.borrow_date,
      return_date: r.return_date,
      status: r.status,
      book: {
        id: r.book_id,
        title: r.title,
        author: r.author,
        published_year: r.published_year,
        isbn: r.isbn
      }
    })),
    pagination: { total, page, limit, totalPages }
  };
}

module.exports = {
  borrowBook,
  returnBook,
  getMemberBorrowings
};
