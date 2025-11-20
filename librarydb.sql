--
-- PostgreSQL database dump
--

\restrict NLgM9iXbWvHa2rzVH8kw4SqPwJJ2KKUMUqVBrWfD89nhaqU0F2ceaq0wL1a7zAO

-- Dumped from database version 18.1
-- Dumped by pg_dump version 18.1

-- Started on 2025-11-20 16:54:31

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

--
-- TOC entry 2 (class 3079 OID 16390)
-- Name: pgcrypto; Type: EXTENSION; Schema: -; Owner: -
--

CREATE EXTENSION IF NOT EXISTS pgcrypto WITH SCHEMA public;


--
-- TOC entry 5087 (class 0 OID 0)
-- Dependencies: 2
-- Name: EXTENSION pgcrypto; Type: COMMENT; Schema: -; Owner: 
--

COMMENT ON EXTENSION pgcrypto IS 'cryptographic functions';


--
-- TOC entry 898 (class 1247 OID 16465)
-- Name: borrowing_status; Type: TYPE; Schema: public; Owner: postgres
--

CREATE TYPE public.borrowing_status AS ENUM (
    'BORROWED',
    'RETURNED'
);


ALTER TYPE public.borrowing_status OWNER TO postgres;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- TOC entry 220 (class 1259 OID 16428)
-- Name: books; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.books (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    title character varying(255) NOT NULL,
    author character varying(255) NOT NULL,
    published_year integer NOT NULL,
    stock integer DEFAULT 0 NOT NULL,
    isbn character varying(13) NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.books OWNER TO postgres;

--
-- TOC entry 222 (class 1259 OID 16469)
-- Name: borrowings; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.borrowings (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    book_id uuid NOT NULL,
    member_id uuid NOT NULL,
    borrow_date date NOT NULL,
    return_date date,
    status public.borrowing_status DEFAULT 'BORROWED'::public.borrowing_status NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.borrowings OWNER TO postgres;

--
-- TOC entry 221 (class 1259 OID 16447)
-- Name: members; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.members (
    id uuid DEFAULT gen_random_uuid() NOT NULL,
    name character varying(255) NOT NULL,
    email character varying(255) NOT NULL,
    phone character varying(15) NOT NULL,
    address text NOT NULL,
    created_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp without time zone DEFAULT CURRENT_TIMESTAMP
);


ALTER TABLE public.members OWNER TO postgres;

--
-- TOC entry 5079 (class 0 OID 16428)
-- Dependencies: 220
-- Data for Name: books; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.books (id, title, author, published_year, stock, isbn, created_at, updated_at) FROM stdin;
901818de-5883-4f28-9543-ee345b52b933	The Great Gatsby	F. Scott Fitzgerald	1925	5	9780743273565	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
69d46970-efb5-40fb-90b0-5a159aedd6e9	To Kill a Mockingbird	Harper Lee	1960	3	9780446310789	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
e0d26729-af6f-42e5-8094-02b3418a9104	1984	George Orwell	1949	4	9780451524935	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
c785734f-e5b8-4afd-a83b-bdb8cda6238d	Pride and Prejudice	Jane Austen	1813	6	9780141439518	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
d435a05c-bf6b-4645-85c8-e1ecfc867868	The Catcher in the Rye	J.D. Salinger	1951	3	9780316769488	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
8f018e47-06cd-4acb-bff9-2f697c2090bd	The Hobbit	J.R.R. Tolkien	1937	7	9780547928227	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
9af1eb92-9ccd-46d5-b3e6-ee2c53ff09c6	The Da Vinci Code	Dan Brown	2003	4	9780307474278	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
1fde873a-07e2-4deb-8bc0-ed5f116474c5	The Alchemist	Paulo Coelho	1988	5	9780062315007	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
01054a0f-78db-4f52-93d2-3c07d4bd9a48	The Little Prince	Antoine de Saint-Exup‚ry	1943	8	9780156012195	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
586aa50a-43ff-4fee-b78d-22bce70a25d0	Brave New World	Aldous Huxley	1932	4	9780060850524	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
90e5f57d-78ae-4f63-b6cc-35d599c8c2c6	The Lord of the Rings	J.R.R. Tolkien	1954	6	9780618640157	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
7c68b30b-052c-43c3-95de-f2b9dfb266f3	Harry Potter and the Sorcerer's Stone	J.K. Rowling	1997	7	9780590353427	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
6c05480f-2373-4173-89ea-963da868b02d	The Chronicles of Narnia	C.S. Lewis	1950	5	9780066238501	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
606fbac1-76f5-4180-a076-7959fe2af883	One Hundred Years of Solitude	Gabriel Garc¡a M rquez	1967	3	9780060883287	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
f68bbb81-d6da-4454-9cfe-c75789bd0ddc	The Hunger Games	Suzanne Collins	2008	6	9780439023481	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
9b371efd-be5e-4653-8057-93102a9bef03	The Road	Cormac McCarthy	2006	4	9780307387899	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
5c03676b-c0a7-41f3-9c52-479a9fddca72	The Kite Runner	Khaled Hosseini	2003	5	9781594631931	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
ddd65b06-84c7-42bf-979d-5b70a1551ae8	The Girl with the Dragon Tattoo	Stieg Larsson	2005	4	9780307949486	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
12def25a-c70b-4215-bd36-b9ba5f516d99	The Book Thief	Markus Zusak	2005	6	9780375842207	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
61f41127-14e4-414f-932a-e1db90fb15de	Life of Pi	Yann Martel	2001	5	9780156027328	2025-11-20 11:07:26.684768	2025-11-20 11:07:26.684768
\.


--
-- TOC entry 5081 (class 0 OID 16469)
-- Dependencies: 222
-- Data for Name: borrowings; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.borrowings (id, book_id, member_id, borrow_date, return_date, status, created_at, updated_at) FROM stdin;
\.


--
-- TOC entry 5080 (class 0 OID 16447)
-- Dependencies: 221
-- Data for Name: members; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.members (id, name, email, phone, address, created_at, updated_at) FROM stdin;
03b6055e-efc2-4cdd-a621-e52df921c02f	John Doe	john.doe@email.com	081234567890	123 Main St, City	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
476a15c1-b145-4e98-ba23-fcd778fdba30	Jane Smith	jane.smith@email.com	081234567891	456 Oak Ave, Town	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
1891d53e-154c-43c5-b27b-11e21f8c8f85	Robert Johnson	robert.j@email.com	081234567892	789 Pine Rd, Village	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
a00d7b9a-c3f7-48b9-b202-1140e99f636a	Mary Williams	mary.w@email.com	081234567893	321 Elm St, Borough	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
4a94cf95-bd55-46b8-81a7-7a9d13999b82	Michael Brown	michael.b@email.com	081234567894	654 Maple Dr, District	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
51ffbbb9-ad38-4817-90ef-363ccc8beba4	Sarah Davis	sarah.d@email.com	081234567895	987 Cedar Ln, County	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
13f1f731-97e7-4ddc-93bb-f8bc5e44ecfe	James Wilson	james.w@email.com	081234567896	147 Birch Ave, State	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
ac91c50e-d77d-43c1-914b-788944d8bc54	Emily Taylor	emily.t@email.com	081234567897	258 Spruce St, Province	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
e11b22c4-4d85-41d7-9822-61dee1b19dd9	David Anderson	david.a@email.com	081234567898	369 Ash Rd, Territory	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
d5d96541-b3c1-49d7-a458-80d9ad36e7d7	Lisa Thomas	lisa.t@email.com	081234567899	741 Walnut Ct, Region	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
675c9f5c-2f6c-471f-aa13-e8add232fb33	Kevin Martin	kevin.m@email.com	081234567800	852 Cherry Ln, Area	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
acea355d-ae39-42f7-80f8-7a5949665fe5	Jennifer White	jennifer.w@email.com	081234567801	963 Palm Ave, Zone	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
f7183612-29a6-4951-bfaa-6fc09337316a	Christopher Lee	chris.l@email.com	081234567802	159 Beach Rd, Sector	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
ed0eb6b6-f61d-4353-8801-b4f022f8d321	Amanda Clark	amanda.c@email.com	081234567803	357 Coast St, District	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
87c355e9-d9d6-4b8a-b966-1aaba617541b	Daniel Martinez	daniel.m@email.com	081234567804	468 River Dr, County	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
cd63b207-1513-436f-a6c2-3b1c737e982a	Michelle Garcia	michelle.g@email.com	081234567805	789 Lake Ave, State	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
f0140dd9-ccd7-4d36-9b31-a53a20d9c6e2	Andrew Robinson	andrew.r@email.com	081234567806	951 Ocean Blvd, Province	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
2bea494d-2d2b-4c8d-9b95-8078c137c487	Patricia Rodriguez	patricia.r@email.com	081234567807	753 Bay St, Territory	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
a1020072-1a09-4b5d-8c0b-945e3fbe52e5	Joseph Hall	joseph.h@email.com	081234567808	246 Harbor Rd, Region	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
f5b991f2-ff02-4489-bc69-294febf56036	Nicole King	nicole.k@email.com	081234567809	135 Port Ave, Area	2025-11-20 11:07:52.520001	2025-11-20 11:07:52.520001
\.


--
-- TOC entry 4916 (class 2606 OID 16446)
-- Name: books books_isbn_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_isbn_key UNIQUE (isbn);


--
-- TOC entry 4918 (class 2606 OID 16444)
-- Name: books books_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.books
    ADD CONSTRAINT books_pkey PRIMARY KEY (id);


--
-- TOC entry 4927 (class 2606 OID 16482)
-- Name: borrowings borrowings_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.borrowings
    ADD CONSTRAINT borrowings_pkey PRIMARY KEY (id);


--
-- TOC entry 4923 (class 2606 OID 16463)
-- Name: members members_email_key; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_email_key UNIQUE (email);


--
-- TOC entry 4925 (class 2606 OID 16461)
-- Name: members members_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.members
    ADD CONSTRAINT members_pkey PRIMARY KEY (id);


--
-- TOC entry 4919 (class 1259 OID 16494)
-- Name: idx_books_author; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_books_author ON public.books USING btree (lower((author)::text));


--
-- TOC entry 4920 (class 1259 OID 16493)
-- Name: idx_books_title; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_books_title ON public.books USING btree (lower((title)::text));


--
-- TOC entry 4928 (class 1259 OID 16497)
-- Name: idx_borrowings_book_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_borrowings_book_id ON public.borrowings USING btree (book_id);


--
-- TOC entry 4929 (class 1259 OID 16496)
-- Name: idx_borrowings_member_id; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_borrowings_member_id ON public.borrowings USING btree (member_id);


--
-- TOC entry 4921 (class 1259 OID 16495)
-- Name: idx_members_email; Type: INDEX; Schema: public; Owner: postgres
--

CREATE INDEX idx_members_email ON public.members USING btree (email);


--
-- TOC entry 4930 (class 2606 OID 16483)
-- Name: borrowings borrowings_book_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.borrowings
    ADD CONSTRAINT borrowings_book_id_fkey FOREIGN KEY (book_id) REFERENCES public.books(id);


--
-- TOC entry 4931 (class 2606 OID 16488)
-- Name: borrowings borrowings_member_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.borrowings
    ADD CONSTRAINT borrowings_member_id_fkey FOREIGN KEY (member_id) REFERENCES public.members(id);


-- Completed on 2025-11-20 16:54:31

--
-- PostgreSQL database dump complete
--

\unrestrict NLgM9iXbWvHa2rzVH8kw4SqPwJJ2KKUMUqVBrWfD89nhaqU0F2ceaq0wL1a7zAO

