DROP database inventory_management;
CREATE DATABASE inventory_management;
USE inventory_management;



 create table brands( 
 bid integer(5), 
 bname varchar(20) 
 ); 

 alter table brands add primary key (bid);

  create table inv_user( 
 user_id varchar(20), 
 name varchar(20), 
 password varchar(20), 
 last_login timestamp, 
 user_type varchar(10) 
 ); 

  create table categories( 
cid integer(5), 
 category_name varchar(20) 
 ); 

 alter table categories add primary key(cid);

 alter table inv_user add primary key(user_id); 


 create table product( 
 pid int1(5) primary key, 
 cid int1(5) references categories(cid), 
 bid int1(5) references brands(bid), 
 sid int1(5), 
 pname varchar(20), 
 p_stock int1(5), 
 price varchar(10), 
 added_date date);


  create table stores( 
 sid int1(5), 
 sname varchar(20), 
 address varchar(20), 
 mobno varchar(10) 
 ); 

 alter table stores 
 add primary key(sid); 

 alter table product  add foreign key(sid)references stores(sid); 

  create table provides( 
 bid int1(5)references brands(bid), 
 sid int1(5)references stores(sid), 
 discount int1(5)); 

 create table customer_cart( 
 cust_id int1(5) primary key, 
 name varchar(20), 
 mobno varchar(10) 
 ); 

 create table select_product( 
 cust_id int1(5) references customer_cart(cust_id), 
 pid int1(5)references product(pid), 
 quantity int1(4) 
);

 create table transaction( 
 id int1(5) primary key, 
 total_amount varchar(7), 
 paid varchar(7), 
 due varchar(7), 
 gst varchar(7), 
 discount varchar(7), 
 payment_method varchar(10), 
 cart_id int1(5) references customer_cart(cust_id) 
);

alter table transaction modify total_amount varchar(7);

create table invoice( 
 item_no int1(5), 
 product_name varchar(20), 
 quantity int1(5), 
 net_price int1(5), 
 transaction_id int1(5)references transaction(id) 
 ); 