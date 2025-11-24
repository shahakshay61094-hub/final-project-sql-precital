create database demo;

use demo;

create table books (
    book_id int primary key,
    title varchar(255) not null,
    author_id int,
    category varchar(100),
    isbn varchar(20) unique,
    published_date date,
    price decimal(10,2),
    foreign key (author_id) references authors(author_id)
);

create table authors (
author_id int primary key,
name varchar(100),
email varchar(100)
);

create table Members (
    member_id int primary key,
    name varchar(100) not null,
    email varchar(100) unique,
    phone_number varchar(15),
    membership_date date
);

create table transactions (
    transaction_id int primary key auto_increment,
    member_id int,
    book_id int,
    borrow_date date not null,
    return_date date,
    fine_amount decimal(10,2) default 0,

    foreign key (member_id) references members(member_id),
    foreign key (book_id) references books(book_id)
);

insert into authors (author_id, name, email) values
(1, 'john mathew', 'john1@gmail.com'),
(2, 'rajesh sharma', 'rajesh2@gmail.com'),
(3, 'amit patel', 'amit3@gmail.com'),
(4, 'neha singh', 'neha4@gmail.com'),
(5, 'arjun mehta', 'arjun5@gmail.com'),
(6, 'ravi kumar', 'ravi6@gmail.com'),
(7, 'pooja verma', 'pooja7@gmail.com'),
(8, 'karan gupta', 'karan8@gmail.com'),
(9, 'anita desai', 'anita9@gmail.com'),
(10, 'vijay shah', 'vijay10@gmail.com'),
(11, 'rohit iyer', 'rohit11@gmail.com'),
(12, 'priya kapoor', 'priya12@gmail.com'),
(13, 'manish khanna', 'manish13@gmail.com'),
(14, 'sonal joshi', 'sonal14@gmail.com'),
(15, 'vikram rathod', 'vikram15@gmail.com');

insert into members (member_id, name, email, phone_number, membership_date) values
(1, 'rahul patel', 'rahul1@gmail.com', 9876543210, '2023-01-10'),
(2, 'neha shah', 'neha2@gmail.com', 9876543211, '2023-02-15'),
(3, 'amit kumar', 'amit3@gmail.com', 9876543212, '2023-03-20'),
(4, 'pooja verma', 'pooja4@gmail.com', 9876543213, '2023-04-12'),
(5, 'karan joshi', 'karan5@gmail.com', 9876543214, '2023-05-18'),
(6, 'riya mehta', 'riya6@gmail.com', 9876543215, '2023-06-25'),
(7, 'arjun singh', 'arjun7@gmail.com', 9876543216, '2023-07-14'),
(8, 'nisha patel', 'nisha8@gmail.com', 9876543217, '2023-08-09'),
(9, 'rohan gupta', 'rohan9@gmail.com', 9876543218, '2023-09-05'),
(10, 'simran kaur', 'simran10@gmail.com', 9876543219, '2023-10-21'),
(11, 'manish khanna', 'manish11@gmail.com', 9876543220, '2023-11-15'),
(12, 'ankita rao', 'ankita12@gmail.com', 9876543221, '2023-12-01'),
(13, 'priya iyer', 'priya13@gmail.com', 9876543222, '2024-01-08'),
(14, 'vikram desai', 'vikram14@gmail.com', 9876543223, '2024-02-10'),
(15, 'sonal sharma', 'sonal15@gmail.com', 9876543224, '2024-03-17');

insert into books (book_id, title, author_id, category, isbn, published_date, price) values
(1, 'the silent river', 1, 'fiction', '9781111111111', '2020-01-10', 250.00),
(2, 'sql made easy', 2, 'education', '9782222222222', '2021-03-15', 399.00),
(3, 'python basics', 3, 'programming', '9783333333333', '2022-05-20', 550.00),
(4, 'data science guide', 4, 'technology', '9784444444444', '2021-08-12', 620.00),
(5, 'the magic forest', 5, 'fantasy', '9785555555555', '2019-11-30', 299.00),
(6, 'history of india', 6, 'history', '9786666666666', '2018-07-25', 450.00),
(7, 'english grammar', 7, 'education', '9787777777777', '2020-03-18', 200.00),
(8, 'machine learning intro', 8, 'technology', '9788888888888', '2023-01-05', 750.00),
(9, 'the lost island', 9, 'adventure', '9789999999999', '2017-06-14', 320.00),
(10, 'financial accounting', 10, 'commerce', '9781010101010', '2022-09-22', 680.00),
(11, 'c programming', 11, 'programming', '9781212121212', '2020-12-01', 280.00),
(12, 'java master guide', 12, 'programming', '9781313131313', '2021-04-11', 700.00),
(13, 'cloud computing', 13, 'technology', '9781414141414', '2023-06-17', 900.00),
(14, 'artificial intelligence', 14, 'technology', '9781515151515', '2022-10-25', 850.00),
(15, 'atomic habits', 15, 'self-help', '9781616161616', '2019-09-10', 500.00);

insert into transactions (member_id, book_id, borrow_date, return_date, fine_amount) values
(1, 1, '2024-01-05', '2024-01-15', 0.00),
(2, 3, '2024-01-10', '2024-01-20', 0.00),
(3, 5, '2024-01-12', '2024-01-25', 15.00),
(4, 2, '2024-01-15', '2024-01-28', 0.00),
(5, 4, '2024-01-18', '2024-02-01', 10.00),
(6, 6, '2024-01-20', '2024-02-05', 5.00),
(7, 7, '2024-01-22', '2024-02-08', 0.00),
(8, 8, '2024-01-25', '2024-02-10', 20.00),
(9, 9, '2024-01-27', '2024-02-12', 0.00),
(10, 10, '2024-01-30', '2024-02-15', 0.00),
(11, 11, '2024-02-02', '2024-02-18', 12.00),
(12, 12, '2024-02-05', '2024-02-20', 0.00),
(13, 13, '2024-02-08', '2024-02-25', 8.00),
(14, 14, '2024-02-10', null, 0.00),
(15, 15, '2024-02-12', null, 0.00);

select * 
from books
order by title asc;

select member_id, count(book_id) as total_borrowed
from transactions
group by member_id;

select category, count(*) as total_books
from books
group by category;

select * 
from books
where published_date > '2015-12-31';

select * 
from books
order by price desc
limit 5;

select * 
from members
where membership_date < '2022-01-01';

select *
from books
where category = 'science'
and price < 500;

select *
from books
where title = 0;

select member_id, count(book_id) as total_borrowed
from transactions
group by member_id
having count(book_id) > 3

union

select member_id, 0 as total_borrowed
from members
where membership_date > '2020-12-31';

select title, published_date
from books
where published_date > 2015;

select title, price
from books
order by price desc
limit 5;

select name, member_id, membership_date
from members
where membership_date < '2022-01-01';

select title, category, price
from books
where category = 'science'
and price < 500;

select title
from books
where category = false;

-- or
select title
from books
where not category;

select title, category
from books
order by title asc;

select
    category,
    count(*) as book_id
from
    books
group by
    category
order by
    book_id desc;

select title, category
from books
order by title asc;

select
    m.name,
    m.name,
    count(b.member_id) as membership_date
from
    members m
join
    members b on m.member_id = b.member_id
group by
    m.member_id, m.name, m.name
order by
   membership_date desc;

select
    category,
    count(*) as published_date
from
    books
group by
    category
order by
    published_date desc;
    
select
    category,
    count(book_id) as category
from
    books
group by
    category;
    
select
    avg(price) as averagebookprice
from
    books;

select
    sum(fine_amount) as totalfinescollected
from
    transactions;
    
-- assuming authors table already exists:
create table authors (
    author_id int primary key,  -- primary key
    firstname varchar(50) not null,
    email varchar(50) not null
);

-- creating the books table with the foreign key constraint:
create table books (
    book_id int primary key,
    title varchar(255) not null,
    isbn varchar(20) unique,
    author_id int,  -- foreign key column
    foreign key (author_id) references authors(author_id)
);

-- assuming members table already exists:
create table members (
    member_id int primary key,  -- primary key
    name varchar(50) not null,
    email varchar(50) not null,
    joindate date
);

select
    b.email,
    a.name
from
    authors b
inner join
    authors a on b.author_id = a.author_id;

select
    m.name,
    m.member_id,
    b.email
from
    members m
left join
    members b on m.member_id = b.member_id;
    
select
    b.title
from
    books r
right join
    books b on b.book_id = r.book_id
where
    r.book_id is null;
    
select
    title
from
    books
where
    book_id in (
        select book_id
        from books
        where member_id in (
            select member_id
            from members
            where membership_date > '2022-12-31'
        )
    );
    
select
    t.title
from
    books t
where
    t.bookid in (
        select book_id
        from books
        group by book_id
        having count(*) = (
            select max(books)
            from (
                select count(*) as books
                from books
                group by book_id
            ) as counts
        )
    );

select
    name,
  member_id
from
    members
where
    member_id not in (
        select distinct member_id
        from members
    );
    
select
    year(published_date) as published_date,
    count(book_id) as book_id
from
    books
group by
   published_date
order by
    published_date desc;
    
select
    datediff(published_date, published_date) as published_date,
    published_date,
    published_date
from
    books;

select
    date_format(published_date, '%d-%m-%Y') as published_date
from
    books;
    
select
    upper(title) as title
from
    books;

select
    trim(name) as name
from
    authors;

select
    name,
    email,
    coalesce(email, 'not provided') email
from
    members;

with books as (
    select
        book_id,
        count(*) as books
    from
        books
    group by
        book_id
)
select
    t.title,
    b.book_id,
    rank() over (order by b.book_id desc) as book_id
from
   books b
join
    books t on b.book_id = t.book_id
order











    






    


















