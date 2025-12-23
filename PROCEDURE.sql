--SEHÝR ADINA GÖRE TOPLAM CÝRO HESAPLAMA

/*CREATE PROC SP_SEHÝRCÝRO
	@SEHÝRADÝ VARCHAR(50)
AS
BEGIN 
	 
	SELECT CT.CITY AS SEHÝR,SUM(O.TOTALPRICE) AS TOPLAM_SATIS FROM ORDERS O 
	JOIN ADDRESS A ON A.ID=O.ADDRESSID
	JOIN CITIES CT ON CT.ID=A.CITYID
	WHERE CT.CITY=@SEHÝRADÝ
	GROUP BY CT.CITY
END


EXEC SP_SEHÝRCÝRO 'ANKARA'
*/

--Bana sadece Ankara'nýn cirosunu verme; Ankara'nýn 2022 yýlýndaki cirosunu ver.
/*
CREATE PROC SP_YÝLLÝKCÝROHESABÝ
@CITY_NAME VARCHAR(50),
@START_DATE DATETIME ,
@END_DATE DATETIME
AS
BEGIN 
SELECT
CT.CITY AS SEHÝR,
SUM(O.TOTALPRICE) AS TOPLAM_SATÝS
FROM ORDERS O 
JOIN ADDRESS A ON A.ID =O.ADDRESSID
JOIN CITIES CT ON CT.ID=A.CITYID
WHERE  CT.CITY=@CITY_NAME AND O.DATE_>=@START_DATE AND O.DATE_<=@END_DATE
GROUP BY CT.CITY 
END

EXEC SP_YÝLLÝKCÝROHESABÝ 'ANKARA','2022-01-01','2022-06-30'
*/

--Müþteri Hizmetleri departmaný senden bir buton istiyor. 
--Butona müþterinin Adýný Soyadýný yazacaklar,
--karþýlýðýnda o müþterinin bugüne kadar aldýðý tüm ürünleri listeleyecek.
/*

CREATE PROC SP_MUSTERÝURUNLERÝ
@NAMESURNAME VARCHAR(100)
AS
BEGIN 
SELECT
U.NAMESURNAME AS NAMESURNAME,
I.ITEMNAME AS URUN_ÝSMÝ ,
OD.AMOUNT AS ADET,
OD.UNITPRICE AS BÝRÝMFÝYAT
FROM USERS U 
JOIN ORDERS O ON O.USERID=U.ID
JOIN ORDERDETAILS OD ON OD.ORDERID=O.ID
JOIN ITEMS I ON I.ID=OD.ITEMID
WHERE U.NAMESURNAME=@NAMESURNAME
END

EXEC SP_MUSTERÝURUNLERÝ 'Zeynep Sümer'

*/

--Yeni bir kullanýcý ekleyen SP_KULLANICIEKLE isimli bir prosedür yazmaný istiyorum.
/*
CREATE PROC SP_KULLANICIEKLE
@USERNAME VARCHAR(50),
@PASSWORD VARCHAR(50),
@NAMESURNAME VARCHAR(100),
@EMAIL VARCHAR(100),
@GENDER VARCHAR(5),
@BIRTHDATE DATE,
@TELNR1 VARCHAR(50),
@TELNR2 VARCHAR(50)
AS
BEGIN 
INSERT INTO USERS (
        USERNAME_, PASSWORD_, NAMESURNAME, EMAIL, GENDER, BIRTHDATE, CREATEDDATE, TELNR1, TELNR2
    )
    VALUES (
        @USERNAME, @PASSWORD, @NAMESURNAME, @EMAIL, @GENDER, @BIRTHDATE, GETDATE(), @TELNR1, @TELNR2
    )
END

SELECT*FROM USERS
EXEC SP_KULLANICIEKLE 'KMLTMR00','KEMAL','KEMAL TÜMER','alikemaltumer49@gmail.com','E','2003-04-28','(551) 5892436','(507) 6752545'

*/

--Þu ürünün fiyatý deðiþti, hemen sistemde güncelle
--Görev: SP_FIYAT_GUNCELLE adýnda bir prosedür yaz.
--Parametreler:@URUN_ID (Hangi ürün?)@YENI_FIYAT (Yeni fiyatý ne olacak?)
--Ýþlem: ITEMS tablosundaki ilgili ürünün UNITPRICE sütununu güncelle.
/*
SELECT*FROM ITEMS
CREATE PROCEDURE SP_FIYAT_GUNCELLE
@URUN_ID INT,
@YENI_FIYAT FLOAT
AS
BEGIN 
UPDATE ITEMS SET UNITPRICE=@YENI_FIYAT WHERE @URUN_ID=ID
END
EXEC SP_FIYAT_GUNCELLE 1,10
*/



-- "ID'sini verdiðim ürüne, gönderdiðim Yüzde (%) kadar zam yap."
--Örnek: Ürün 100 TL ise ve ben %10 zam dersem, yeni fiyat 110 TL olmalý.
--Görev: SP_ZAM_YAP prosedürü.
--Parametreler: @URUN_ID ve @YUZDE (Örn: 10, 20 gibi tamsayý).
--Ýpucu: Matematik formülü þöyledir: Yeni Fiyat = Eski Fiyat + (Eski Fiyat * Yüzde / 100)

/*
CREATE PROCEDURE SP_ZAM_YAP
@URUN_ID INT,
@YUZDE FLOAT
AS
BEGIN 
UPDATE ITEMS SET UNITPRICE=UNITPRICE+(UNITPRICE*@YUZDE/100) WHERE ID=@URUN_ID
END

EXEC SP_ZAM_YAP 1,20

*/

--Bir müþteri sipariþ verdi ama sepetindeki bir ürünü son anda iptal etmek istedi. Bizim de veritabanýndan o satýrý pasif yapmak lazým.
--SP_SIPARIS_DETAY_SIL prosedürü.
/*
SELECT*FROM ORDERDETAILS
CREATE PROC PS_SIPARIS_DETAY_SIL
@ID INT 
AS 
BEGIN
UPDATE ORDERDETAILS SET ACTIVE=ACTIVE^1
END

*/

