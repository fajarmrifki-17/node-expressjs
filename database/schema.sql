-- Enable required extension for UUID generation
CREATE EXTENSION IF NOT EXISTS pgcrypto;

-- ============================
-- TABLE: books
-- ============================
CREATE TABLE books (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title VARCHAR(255) NOT NULL,
  author VARCHAR(255) NOT NULL,
  published_year INTEGER NOT NULL,
  stock INTEGER NOT NULL DEFAULT 0,
  isbn VARCHAR(13) UNIQUE NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================
-- TABLE: members
-- ============================
CREATE TABLE members (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone VARCHAR(15) NOT NULL,
  address TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================
-- TYPE: borrowing_status
-- ============================
CREATE TYPE borrowing_status AS ENUM ('BORROWED', 'RETURNED');

-- ============================
-- TABLE: borrowings
-- ============================
CREATE TABLE borrowings (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  book_id UUID REFERENCES books(id) NOT NULL,
  member_id UUID REFERENCES members(id) NOT NULL,
  borrow_date DATE NOT NULL,
  return_date DATE,
  status borrowing_status NOT NULL DEFAULT 'BORROWED',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ============================
-- INDEXES
-- ============================

-- For case-insensitive search
CREATE INDEX idx_books_title ON books (LOWER(title));
CREATE INDEX idx_books_author ON books (LOWER(author));

CREATE INDEX idx_members_email ON members (email);

CREATE INDEX idx_borrowings_member_id ON borrowings (member_id);
CREATE INDEX idx_borrowings_book_id ON borrowings (book_id);
