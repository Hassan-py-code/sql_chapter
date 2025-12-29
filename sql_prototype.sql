create table users(
    id int primary key auto_increment,
    nom varchar(100) not null ,
    email varchar(90) unique,
    password_the varchar(230) not null
);

create table article(
  id int auto_increment primary key,
  title varchar(150) not null,
  content text not null,
  date_pub date,
  id_users int,
  foreign key (id_users) references users(id)
);

create table Comments(
     id int primary key auto_increment,
     content text not null,
     author varchar(100),
     date_commrntair date,
     id_article int,
     foreign key (id_article) references  article(id)
);

INSERT INTO users (nom, email,  password_the ) VALUES ('Alice', 'alice@test.com', '1234');
insert into article(title,content,date_pub)
values ("About Progammin"," ribus quas inventore animi nulla, fugit optio nesciunt doloremque provident mollitia voluptatum.
","2025-12-29"); 



ALTER TABLE users ADD INDEX (email);
ALTER TABLE users COMMENT = 'The table of users';


select * from article;
select * from users;


