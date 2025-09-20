/* QUERY:
Creat three related tables, customer, product, and order with attributes shown below:

Customer(custno (pk), customer, address, dob, deposit

Product prodno (pk), productname, price, mfgdate

Order(customernumber(fk), productno(fk) orderno(fk) orderdate, orderqty

1. Insert n records

2. Display all related tables

3. Display customer number, productnumber customer name, price, productname, and orderquantity of all customers

4. Display the custname, address, price, ordnumberand quantity w.r.t all customers who has ordered for a specific product

5. Display the customer and address of all th customers who has not placed the order.*/
create table cust (
    custno number(10) primary key,
    custname varchar(20),
    custaddress varchar(20),
    dob date,
    deposit number(5)
);
create table prod (
    prodno number(6) primary key,
    prodname varchar(10),
    price number(10),
    mfgdate date
);
 create table ord1 (
    custno number(10) references cust(custno),
    prodno number(6) references prod(prodno),
    orderno number(10),
    orderdate date,
    orderquantity number(1)
 );
 desc cust;
 desc prod;
 desc ord1;
 insert into cust values (
    &custno,'&custname','&custaddress','&dob','&deposit'
 );
 select * from cust;
 insert into prod values (
    &prodno,'&prodname','&price','&mfgdate'
 );
 select * from prod;
 insert into ord1 values (
    &custno,&prodno,&orderno,'&orderdate','&orderquantity'
 );
 select * from ord1;
 create view viewprod as select prodno,prodname,price from prod;
 select * from viewprod;
 update viewprod set price=6000 where prodno=103;
 select * from viewprod;
 select ord1.custno,ord1.prodno,custname,price,prodname,orderquantity from cust,prod,ord1 where cust.custno=ord1.custno and prod.prodno=ord1.prodno;
 select custname,custaddress,price,ord1.orderno,ord1.orderquantity from cust,prod,ord1 where cust.custno=ord1.custno and prod.prodno=ord1.prodno;
 select custname,custaddress from cust where custno not in(select custno from ord1);