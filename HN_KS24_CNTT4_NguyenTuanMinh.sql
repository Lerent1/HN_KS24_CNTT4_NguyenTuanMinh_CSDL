drop database baiThi;
CREATE database baiThi;
USE baiThi;

-- Cau01 --
CREATE table Render (
	render_id int auto_increment primary key,
    render_name varchar(100) not null,
    phone varchar(15) unique,
    registe_date date default(current_date())
);

CREATE table Book (
	book_id int primary key,
    book_title varchar(150) not null,
    author varchar(100),
    publish_year int check(publish_year >= 1900)
);

CREATE table Borrow (
	render_id int,
    book_id int,
    borrow_date date default(current_date()),
    return_date date,
    
    primary key (render_id, book_id, borrow_date),
    foreign key (render_id) references Render(render_id),
    foreign key (book_id) references Book(book_id)
);

-- Cau02 --
alter table Render add column email varchar(100) unique;
alter table Book modify column author varchar(150);
alter table Borrow add constraint return_date check(return_date >= borrow_date);

-- Cau03 --
insert into Render(render_name, phone, email, registe_date) values
("Nguyen Van A", "0901234567", "an.nguyen@gmail.com", "2024-09-01"),
("Trần Thị Bình", "0912345678", "binh.tran@gmail.com", "2024-09-05"),
("Lê Minh Châu", "0923456789", "chau.le@gmail.com", "2024-09-10");

insert into Book values
("101", "Lập trình C căn bản", "Nguyễn Văn A", "2018"),
("102", "Cơ sở dữ liệu", "Trần Thị B", "2020"),
("103", "Lập trình Java", "Lê Minh C", "2019"),
("104", "Hệ quản trị MySQL", "Phạm Văn D", "2021");

insert into Borrow values
("1", "101", "2024-09-15", NULL),
("2", "102", "2024-09-15", "2024-09-25"),
("3", "103", "2024-09-18", NULL);

