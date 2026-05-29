 --INSERT INTO BRANDS: 
 
insert into brands values( 1,'Apple'); 
insert into brands values(2,'Samsung');  
insert into brands values(3,'Nike'); 
insert into brands values(4,'Fortune');


--INSERT INTO INV_USER

insert into inv_user values('prashant@gmail.com','Prashant','0011','2018-10-29 10:20','Accountant'); 
insert into inv_user values ('vidit@gmail.com ', 'vidit', '1234','2018-10-31 12:40','admin');
insert into inv_user values('harsh@gmail.com','Harsh Khanelwal','1111','2018-10-30 10:20','Manager');


--INSERT INTO CATEGORIES

insert into categories values('1','Electroincs');
insert into categories values(2,'Clothing'); 
insert into categories values(3,'Grocey'); 


--INSERT INTO STORE

insert into stores values( 1,'Ram kumar','Katpadi vellore',9999999999);
insert into stores values(2,'Rakesh kumar','chennai',8888555541);  
insert into stores values(3,'Suraj','Haryana',7777555541);


--INSERT INTO PRODUCT

insert into product values(1, 1, 1, 1,'IPHONE', 4, 45000,'2018-10-31');
insert into product values(2,1,1,1,'Airpods',3,19000,'2018-10-27'); 
insert into product values(3,1,1,1,'Smart Watch',3,19000,'2018-10-27'); 
insert into product values(4,2,3,2,'Air Max',6,7000,'2018-10-27'); 
insert into product values(5,3,4,3,'REFINED OIL',6,750,'2018-10-25'); 


--INSERT INTO PROVIDES

insert into provides values(1,1,12); 
insert into provides values(2,2,7); 
insert into provides values(3,3,15); 
insert into provides values(1,2,7); 
insert into provides values(4,2,19); 
insert into provides values(4,3,20);


--INSERT INTO CUSTOMER_CART

insert into customer_cart values( 1 , 'Ram' ,9876543210);
insert into customer_cart values(2,'Shyam',7777777777); 
insert into customer_cart values(3,'Mohan',7777777775); 



--INSERT INTO SELECT_PRODUCT

insert into select_product values(1, 2, 2);
insert into select_product values(1,3,1); 
insert into select_product values(2,3,3); 
insert into select_product values(3,2,1); 



--INSERT INTO TRANSACTIONS

insert into transaction values(1,57000,2000,5000,350,350,'card',1) 
insert into transaction values(2,57000,57000,0,570,570,'cash',2); 
insert into transaction values(3,19000,17000,2000,190,190,'cash',3); 
insert into transaction values(3,19000,17000,2000,190,190,'cash',3); 
insert into transaction values(1,57000,2000,5000,350,350,'card',1) ;
insert into transaction values(2,57000,57000,0,570,570,'cash',2); 
insert into transaction values(3,19000,17000,2000,190,190,'cash',3); 



--function

delimiter $$
create function get_cart(c_id int)
returns int
deterministic
begin 
  return (c_id); 
end $$
delimiter ;
set @cart_id1 = get_cart(1);
select due
into @due1
from transaction
where cart_id = @cart_id1;
select @due1;



--cursor

delimiter $$
create procedure product_cursor_demo()
begin
   declare p_id int;
   declare p_name varchar(100);
   declare p_stock int;
   declare done int default false;
   declare p_product cursor for 
     select pid,pname,p_stock
     from product;
   declare continue handler for not found
     set done = true;
   open p_product;
    read_loop : loop
      fetch p_product into p_id,p_name,p_stock;
      if done then
        leave read_loop;
      end if;
      select concat(p_id,' ',p_name,' ',p_stock) as output_value;
    end loop read_loop;
   close p_product;
end$$


--procedure

delimiter $$
create procedure product_cursorr()
begin
declare done int default 0 ;
declare p_id int;
declare p_name varchar(100);
declare p_stock int;
declare p_product cursor for
     select pid,name,p_stock
     from product;
     
declare continue handler for not found 
set done = 1;

open p_product ;
read_loop: loop
   fetch p_product into p_id,p_name,p_stock;
   if done = 1 then
      leave read_loop;
	end if;
    select p_id,p_name,p_stock;
end loop;
close p_product;
end $$
delimiter ;
call product_cursor();
