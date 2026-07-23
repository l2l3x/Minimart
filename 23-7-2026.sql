--สำรวจรายชื่อตารางใน Database
SELECT * From Information_Schema.Tables
Where Table_type = 'Base Table';
--สำรวจโครงสร้างตาราง
exec sp_help 'employees';
--คำสั่ง Select เบื้องต้น Query Data
--ต้องการข้อมูลสินค้า
Select * From Products;
--ต้องการ รหัสสินค้า 
Select ProductID, ProductName, Unitprice from Products
--ต้องการ ชื่อสินค้า ราคา
-- Alias Name = เรียกง่ายๆ ว่า ชื่อเล่น
Select ProductID as รหัส, ProductName as ชื่อสินค้า, Unitprice as ราคา from Products

Select ProductID  รหัส, ProductName  ชื่อสินค้า, Unitprice  ราคา from Products

Select Distinct Position From Employees
--ใช้ Top(n) สำหรับข้อมูล n รายการ (โดยปกติจะใช้ร่วมกับการเรียงลำดีบ)
Select Top(3) ProductID, ProductName, Unitprice From Products

Update Products
set Unitprice = 17, UnitsInStock = 100
Where ProductName ='ดินสอ'

UPDATE Products
Set UnitPrice = UnitPrice * 1.05;

--ปรับปรุงจำนวนคงเหลือของน้ำส้ม เพิ่มจากเดิม 100 ชิ้น
Update Products
set Unitprice = 15, UnitsInStock = 420
Where ProductName ='น้ำส้ม'
--แก้
Update Products
Set UnitsInStock = UnitsInStock+100
Where ProductName = 'น้ำส้ม'

--ปรับปรุงราคาแชมพู ลดราคา 5 บาท
Update Products
set UnitPrice = UnitPrice -5
Where ProductName ='แชมพู'


Delete From Products
Where ProductName = 'ดินสอ'

--การใช้ Where ใน คำสั่ง Select
--ข้อมูลสินค้าที่มีราคาน้อยกว่า 20
Select * From Products
Where Unitprice < 20

--ชื่อนามสกุล ที่มี ตำแหน่ง 'Sale Manager'
Select Firstname, Lastname
From Employees
Where position = 'Sale Manager'

--รหัส ชื่อสินค้า ที่เลิกจำหนายแล้ว ( Discountinue =1)
Select ProductID, ProductName
from Products
where discontinued =1


Select *
From Products
Where Unitprice >= 10
	AND UnitsInStock < 100;

Select *
From Products
Where CategoryID = 2 
	OR CategoryID = 4;
--รหัส ชื่อสินค้า ที่เลิกจำหนายแล้ว (Discontinued =1)
Select *
From Products
Where Not Discontinued = 1;

--ต้องการข้อมูลสินค้าที่มีจำนวนคงเหลือ 20-150 ชิ้น
Select ProductID, ProductName, Unitprice
From Products
Where UnitPrice Between 20 AND 150;


Select ProductID, ProductName, Unitprice
From Products
Where CategoryID IN (1,2,4);


--การใช้เงื่อนไขร่วมกับ WildCard %
--ต้องการข้อมูลพนักงานที่มีชื่อขึ้นต้นด้วย ก
Select * From Employees
Where firstname Like 'ก%'

--ต้องการข้อมูลพนักงานที่มีนามสกุลลงท้ายด้วย 'คำ'
Select * From Employees
Where LastName Like '%คำ'

--เตรียมข้อมูลใช้กับคำสั่ง is Null
insert into Employees(FirstName, UserName,Password)
Values ('อิ้งค์','Mooinkku','1234') , ('เต๋า','RBx','1234')

--ข้อมูลพนักกงานที่ไม่ทราบ สกุล
Select *
From Employees
Where LastName is null;

Update Employees set LastName = '' Where FirstName = 'เต๋า'

Select Firstname+''+lastname as ชื่อพนักงงาน
from Employees

Select *
From Receipts
Where ReceiptDate < '2013-02-10'


--บางกรณีใช้ Function Year() หรือ Month() ร่วมกับเงื่อนไขได้
--ต้องการข้อมูลใบเสร็จที่ขายสินค้าในเดือนกุมภาพันธ์ ปี 2013

Select *
From Receipts
Where Year(ReceiptDate) = 2013 and Month (ReceiptDate) = 02

--เรียงราคาจาก น้อยไปมาก ASC
Select ProductID, ProductName, Unitprice
From Products
Order by UnitPrice ;

--เรียงราคาจาก มากไปน้อย DESC
Select ProductID, ProductName, Unitprice
From Products
Order by UnitPrice DESC ;

--ต้องการข้อมูลใบเสร็จ อันใหม่ที่สุดขึ้นก่อน
Select *
From Receipts
Order by ReceiptDate desc ;



Select * from products
Select * from Employees

