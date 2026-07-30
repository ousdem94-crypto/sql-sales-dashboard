/*==============================================================================
PROJECT 1 : SALES DASHBOARD
==============================================================================*/

/*----------------------------------------------------------------------------
SECTION 1 : GLOBAL KPIs
----------------------------------------------------------------------------*/

/*----------------------------------------------------------------------------
Vue : v_global_kpis

Description :
Cette vue regroupe les principaux indicateurs de performance des ventes.
----------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_global_kpis;
CREATE VIEW v_global_kpis AS

SELECT
    SUM(inv.Total) AS total_sales,
    COUNT(DISTINCT inv.InvoiceId) AS total_invoices,
    COUNT(DISTINCT cust.CustomerId) AS total_customers,
    SUM(il.Quantity) AS total_tracks_sold,
    ROUND(AVG(inv.Total),2) AS average_order_value
FROM Invoice inv
JOIN Customer cust
    ON cust.CustomerId = inv.CustomerId
JOIN InvoiceLine il
    ON il.InvoiceId = inv.InvoiceId;

/*------------------------------------------------------------------------------
SECTION 2 — LES MEILLEURS
------------------------------------------------------------------------------*/
 
/*------------------------------------------------------------------------------
Vue : v_best_customer
 
Description : Cette vue regroupe :
Retourne le client ayant réalisé le chiffre d'affaires le plus élevé.
 ----------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_best_customer;
CREATE VIEW v_best_customer AS

SELECT
	CONCAT(cust.Firstname, " ", cust.Lastname) as best_customer,
	SUM(Total) AS total_sales
FROM invoice inv 
JOIN customer cust 
	ON cust.CustomerId = inv.CustomerId
GROUP BY 
		inv.customerid, 
		cust.Firstname, 
		cust.Lastname
ORDER BY total_sales DESC
LIMIT 1;

/*------------------------------------------------------------------------------
Vue : v_best_country
 
Description :
Retourne le pays ayant réalisé le chiffre d'affaires le plus élevé.
 ----------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_best_country;
CREATE VIEW v_best_country AS

SELECT 
	cust.country AS best_country,
	SUM(inv.total) AS total_sales
FROM customer cust 
JOIN invoice inv 
	ON inv.CustomerId = cust.CustomerId
GROUP BY cust.country
ORDER BY total_sales DESC
LIMIT 1;

/*------------------------------------------------------------------------------
Vue : v_best_employee
 
Description :
Retourne l'employé ayant réalisé le chiffre d'affaires le plus élevé.
 ----------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_best_employee;
CREATE VIEW v_best_employee AS

SELECT 
	CONCAT(emp.Firstname, " ", emp.Lastname) AS best_employee,
	SUM(Total) AS total_sales
FROM employee emp 
JOIN customer cust 
	ON cust.SupportRepId = emp.employeeid 
JOIN invoice inv 
	ON inv.customerid = cust.CustomerId 
GROUP BY 
		emp.employeeid,
		emp.Firstname,
		emp.Lastname
ORDER BY total_sales DESC
LIMIT 1;

/*------------------------------------------------------------------------------
Vue : v_best_genre
 
Description :
Retourne le genre ayant généré le chiffre d'affaires le plus élevé.
 ----------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_best_genre;
CREATE VIEW v_best_genre AS

SELECT
	gen.name AS best_genre,
	SUM(il.Quantity  * il.UnitPrice) AS total_sales
FROM genre gen
JOIN track tra 
		ON gen.genreid = tra.GenreId 
JOIN invoiceline il 
	ON il.trackid = tra.TrackId 
GROUP BY gen.name
ORDER BY total_sales DESC
LIMIT 1;

/*------------------------------------------------------------------------------
Vue : v_best_artist
 
Description : Cette vue regroupe :
Retourne l'artiste ayant généré le chiffre d'affaires le plus élevé.
 ----------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_best_artist;
CREATE VIEW v_best_artist AS

SELECT
	art.name AS best_artist,
	SUM(il.Quantity * il.UnitPrice) AS total_sales
FROM artist art 
JOIN album alb 
	ON art.ArtistId = alb.ArtistId 
JOIN track tra 
	ON tra.AlbumId = alb.AlbumId 
JOIN invoiceline il 
	ON il.TrackId = tra.TrackId 
GROUP BY art.name
order by total_sales DESC
LIMIT 1;


/*------------------------------------------------------------------------------ 
SECTION 3 — LES TOP 10
-------------------------------------------------------------------------------*/

/*------------------------------------------------------------------------------
Vue : v_top10_customers
 
Description :
Retourne le top 10 client ayant réalisé le chiffre d'affaires le plus élevé.
 ----------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_top10_customers;
CREATE VIEW v_top10_customers AS

SELECT
	CONCAT(cust.Firstname, " ", cust.Lastname) AS customer_name,
	SUM(Total) AS total_sales
FROM invoice inv 
JOIN customer cust 
	ON cust.CustomerId = inv.CustomerId 
GROUP BY 
		cust.customerid,
		cust.Firstname, 
		cust.Lastname
ORDER BY total_sales DESC
LIMIT 10;

/*------------------------------------------------------------------------------
Vue : v_top10_artists
 
Description :
Retourne les artistes ayant réalisé le chiffre d'affaires le plus élevé.
 ----------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_top10_artists;
CREATE VIEW v_top10_artists AS

SELECT
	art.name AS artist_name,
	sum(il.Quantity * il.UnitPrice) AS total_sales
FROM artist art 
JOIN album alb
	ON art.artistid = alb.ArtistId 
JOIN track tra 
	ON tra.albumid = alb.AlbumId 
JOIN invoiceline il
	ON il.trackid = tra.TrackId
GROUP BY art.name
ORDER BY total_sales DESC
LIMIT 10;

/*------------------------------------------------------------------------------
Vue : v_top10_albums
 
Description :
Retourne les 10 albums ayant réalisé le chiffre d'affaires le plus élevé.
 ----------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_top10_albums;
CREATE VIEW v_top10_albums AS

SELECT
	alb.title AS album_title,
	SUM(il.Quantity * il.UnitPrice) AS total_sales
FROM album alb
JOIN track tra 
	ON tra.albumid = alb.AlbumId 
JOIN invoiceline il 
	ON il.trackid = tra.TrackId 
GROUP BY alb.title
ORDER BY total_sales desc
LIMIT 10;

/*------------------------------------------------------------------------------
Vue : v_top10_genres
 
Description :
Retourne le top 10 genre ayant réalisé le chiffre d'affaires le plus élevé.
 ----------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_top10_genres;
CREATE VIEW v_top10_genres AS

SELECT
	gen.name AS genre_name,
	SUM(il.Quantity * il.UnitPrice) as total_sales
FROM genre gen
join track tra 
	ON tra.genreid = gen.GenreId 
JOIN invoiceline il 
	ON il.trackid = tra.TrackId 
GROUP BY gen.name
ORDER BY total_sales DESC
LIMIT 10;


/*------------------------------------------------------------------------------
SECTION 4 — LES ANALYSES
------------------------------------------------------------------------------*/

/*------------------------------------------------------------------------------
Vue : v_sales_year

Description :
Retourne le chiffre d'affaire annuel généré
-------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_sales_year;
CREATE VIEW v_sales_year AS

SELECT 
	YEAR(inv.InvoiceDate) AS sales_year,
	SUM(inv.total) AS total_sales
FROM invoice inv
GROUP BY YEAR(inv.InvoiceDate);

/*------------------------------------------------------------------------------
Vue : v_sales_month

Description :
Retourne le chiffre d'affaire généré par mois
-------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_sales_month;
CREATE VIEW v_sales_month AS

SELECT
    YEAR(inv.InvoiceDate) AS sales_year,
    MONTH(inv.invoicedate) AS month_number,
    DATE_FORMAT(inv.InvoiceDate, "%M") AS sales_month,
    SUM(inv.Total) AS total_sales
FROM Invoice inv
GROUP BY
    YEAR(inv.InvoiceDate),
    MONTH(inv.invoicedate),
    DATE_FORMAT(inv.InvoiceDate, "%M")
ORDER BY
    sales_year,
	month_number;

/*------------------------------------------------------------------------------
Vue : v_sales_country

Description :
Retourne le chiffre d'affaire annuel généré par pays
-------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_sales_country;
CREATE VIEW v_sales_country AS

SELECT
	cust.Country,
	SUM(inv.total) AS total_sales
FROM customer cust 
JOIN invoice inv 
	ON inv.customerid = cust.CustomerId 
GROUP BY cust.country
ORDER BY total_sales DESC;

/*------------------------------------------------------------------------------
Vue : v_sales_employee

Description :
Retourne le chiffre d'affaires généré par chaque commercial (Support Representative).
-------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_sales_employee;
CREATE VIEW v_sales_employee AS

SELECT
	CONCAT(emp.firstname, " ", emp.lastname) AS employee_name,
	SUM(inv.total) AS total_sales
FROM employee emp
	JOIN customer cust 
		ON cust.SupportRepId = emp.EmployeeId 
	JOIN invoice inv ON inv.customerid = cust.CustomerId 
GROUP BY
		emp.EmployeeId,
		emp.firstname,
		emp.lastname
ORDER BY total_sales DESC;


/*-------------------------------------------------------------------------------
SECTION 5 — ANALYSE CLIENTS
-------------------------------------------------------------------------------*/

/*-------------------------------------------------------------------------------
Vue : v_customer_board

Description : Cette vue regroupe :
Le nombre de factures, le chiffre d'affaires et le panier moyen des clients
 -------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_customer_board;
CREATE VIEW v_customer_board AS

SELECT
	CONCAT(cust.firstname, " ", cust.lastname) AS customer_name,
	COUNT(inv.invoiceid) AS total_invoice,
	SUM(inv.total) AS total_sales,
	ROUND(AVG(inv.total),2) AS average_order_value
FROM invoice inv 
JOIN customer cust 
	ON cust.customerid = inv.CustomerId
GROUP BY 
		cust.CustomerId, 
		cust.firstname, 
		cust.lastname;

/*-------------------------------------------------------------------------------
Vue : v_customer_orders

Description :
Retourne la première et la dernière commande de chaque client.
 -------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_customer_orders;
CREATE VIEW v_customer_orders AS

SELECT
	
    customerid,
    customer_name,
    invoicedate,
    "First order" AS order_type
FROM
(
	SELECT
		cust.customerid,
		CONCAT(cust.firstname, " ", cust.lastname) AS customer_name,
		inv.invoicedate,
		DENSE_RANK() OVER(PARTITION BY(cust.customerid) ORDER BY(inv.invoicedate)) AS order_type
	FROM invoice inv
	JOIN customer cust 
		ON cust.customerid = inv.CustomerId) AS temp
		
WHERE order_type = 1

UNION ALL

SELECT 
    
	customerid,
    customer_name,
    invoicedate,
    "Last order" AS order_type
FROM
(
	SELECT
		cust.customerid,
		CONCAT(cust.firstname, " ", cust.lastname) AS customer_name,
		inv.invoicedate,
		DENSE_RANK() OVER(PARTITION BY(cust.customerid) ORDER BY(inv.invoicedate) DESC) AS order_type
	FROM invoice inv
	JOIN customer cust 
		ON cust.customerid = inv.CustomerId) AS temp
WHERE order_type = 1
ORDER BY customerid ASC;

/*-------------------------------------------------------------------------------------------
SECTION 6 — ANALYSE PRODUITS
--------------------------------------------------------------------------------------------*/

/*--------------------------------------------------------------------------------------------
Vue : v_sales_track

Description : Cette vue présente, pour chaque morceau, la quantité vendue,
le chiffre d'affaires généré, le nombre de clients ayant acheté le morceau ainsi que 
son classement par chiffre d'affaires.
----------------------------------------------------------------------------------------------*/

DROP VIEW IF EXISTS v_sales_track;
CREATE VIEW v_sales_track AS

SELECT
	tra.name AS track_name,
	SUM(il.Quantity) AS quantity_sold,
	ROUND(SUM(il.Quantity * il.UnitPrice),2) AS total_sales,
	COUNT(DISTINCT inv.customerid) AS total_customer,
	DENSE_RANK()
	OVER(ORDER BY SUM(il.Quantity * il.UnitPrice) DESC) AS sales_rank
FROM track tra 
join invoiceline il 
	ON il.trackid = tra.TrackId 
JOIN invoice inv 
	ON inv.invoiceid = il.InvoiceId 
GROUP BY 
	tra.TrackId,
	tra.name;



