/*
===============================================================================
Quality Checks
===============================================================================
Script Purpose:
    This script performs various quality checks for data consistency, accuracy,
    and standardization across the 'silver' schema. It includes checks for:
    - Null or duplicate primary keys.
    - Unwanted spaces in string fields.
    - Data standardization and consistency.
    - Invalid date ranges and orders.
    - Data consistency between related fields.

Usage Notes:
    - Run these checks after data loading Silver Layer.
    - Investigate and resolve any discrepancies found during the checks.
*/
-- =============================================
Quality check for : silver.erp_cust_az12
-- =============================================
SELECT 
CID,
CASE WHEN CID LIKE 'NAS%' THEN TRIM(SUBSTRING(CID,4,LEN(CID))) 
ELSE CID
END CID,
BDATE,
GEN
FROM
bronze.erp_cust_az12

/* for Mapping
WHERE CASE WHEN CID LIKE 'NAS%' THEN SUBSTRING(CID,4,LEN(CID))
ELSE CID
END NOT IN (select DISTINCT cst_id from silver.crm_cust_info)*/

/*CID shold map with cust_id in cust info*/

select * from silver.crm_cust_info

--check for Out of range dates
SELECT 
BDATE,
CASE WHEN BDATE < '1900-01-09' OR BDATE > GETDATE()  THEN NULL
	ELSE BDATE 
END BDATE 
FROM
bronze.erp_cust_az12
WHERE BDATE < '1900-01-09' OR BDATE > GETDATE() or BDATE IS NULL



-- =============================================
Quality check for : silver.crm_cust_info
-- =============================================
--Check for Nulls or Duplicates  in primary key
--Expectation:No Result

SELECT 
cst_id,
count(*)
from
silver.crm_cust_info
GROUP BY cst_id
HAVING COUNT(*) > 1 or cst_id IS NULL

--check for unwanted spaces

SELECT 
TRIM(cst_firstname),
TRIM(cst_lastname)
from
bronze.crm_cust_info
WHERE TRIM(cst_firstname) != cst_firstname

--Data Standardization and consistency
SELECT DISTINCT cst_marital_status FROM bronze.crm_cust_info; -- same with gender

SELECT 
CASE 
WHEN cst_marital_status = 'S' THEN 'Single'
WHEN cst_marital_status = 'M' THEN 'Married'
ELSE 'N/A'
END
from
bronze.crm_cust_info


-- =============================================
Quality check for : silver.crm_prod_info
-- =============================================

--Checks for Nulls or Duplicates in Primary key
--Expectation:No Result

SELECT
prd_id,
COUNT(*)
FROM
bronze.crm_prod_info
GROUP BY prd_id
HAVING COUNT(*) > 1 OR prd_id IS NULL

--check for unwanted spaces 
--Expectation:No Result

SELECT
prd_nm
FROM
bronze.crm_prod_info
WHERE TRIM(prd_nm) != prd_nm

--check for negative numb's, if any nulls it has to be 0 * if only business allows
--Expectation:No Result


SELECT
prd_cost
FROM
bronze.crm_prod_info
WHERE prd_cost < 0 OR prd_cost IS NULL

--Data Standardization& Consistency
SELECT DISTINCT 
prd_line
FROM
bronze.crm_prod_info

--check for invalid dates orders
SELECT  
prd_start_dt,
prd_end_dt
FROM
bronze.crm_prod_info
WHERE prd_end_dt < prd_start_dt





-- =============================================
Quality check for : silver.crm_sales_details
-- =============================================


/*Business Rules for sales:
sum(sales) = quantity * price
***For sales Negatives/zeros/Nulls are not allowed */

--Check for invalid dates
SELECT 
NULLIF(sls_order_dt,0) as sls_order_dt
FROM
bronze.crm_sales_details
WHERE sls_order_dt <= 0


SELECT 
NULLIF(sls_order_dt,0) as sls_order_dt
FROM
bronze.crm_sales_details
WHERE sls_order_dt < 1990101 OR sls_order_dt >20261231 OR LEN(sls_order_dt) != 8


SELECT DISTINCT
sls_ship_dt
FROM
bronze.crm_sales_details
WHERE sls_ship_dt < 1990101 OR sls_ship_dt >20261231 OR LEN(sls_ship_dt) != 8
--check for due date also same


SELECT 
sls_sales,
sls_quantity,
sls_price,
sls_cust_id
FROM
bronze.crm_sales_details
WHERE sls_sales != sls_quantity * sls_price


SELECT 
sls_quantity,
sls_price,
CASE WHEN sls_sales < 0 THEN ABS(sls_sales)
WHEN sls_sales != sls_quantity * sls_price  THEN (sls_quantity * sls_price)
ELSE sls_sales
END AS sls_sales
FROM 
bronze.crm_sales_details

SELECT 
sls_quantity,
sls_sales,
sls_price,
CASE WHEN sls_price < 0 THEN ABS(sls_price)
WHEN sls_price IS NULL THEN sls_sales/sls_quantity
ELSE sls_price
END new_sls_price
FROM 
bronze.crm_sales_details
WHERE sls_price <=0 OR sls_price IS NULL

SELECT 
sls_quantity,
sls_sales,
sls_price,
CASE WHEN sls_quantity ! = ABS(sls_sales/sls_price) THEN ABS(sls_sales/sls_price)
ELSE sls_quantity
END new_sls_quantity
FROM 
bronze.crm_sales_details
WHERE sls_quantity ! = ABS(sls_sales/sls_price) OR sls_quantity IS NULL OR sls_quantity <= 0








-- =============================================
Quality check for :silver.erp_px_cat_g1v2
-- =============================================



SELECT
ID,
CAT,
SUBCAT,
MAINTENANCE
from bronze.erp_px_cat_g1v2

/*1.The id can be mapped directly to the crm_prd_info 
Everything is mapped correctly */

SELECT 
*
FROM
bronze.erp_px_cat_g1v2
WHERE cat != TRIM(cat) OR SUBCAT != TRIM(SUBCAT)


SELECT DISTINCT MAINTENANCE FROM bronze.erp_px_cat_g1v2


/*
Quality check*/

SELECT * FROM
silver.erp_px_cat_g1v2


-- =============================================
Quality check for silver.erp_loc_a101
-- =============================================

SELECT DISTINCT
CASE  WHEN UPPER(TRIM(CNTRY)) IN ('DE','Germany') THEN 'Germany'
				WHEN UPPER(TRIM(CNTRY)) IN ('USA','United States','US') THEN 'United States'
					WHEN UPPER(TRIM(CNTRY)) IS NULL OR TRIM(CNTRY) = '' THEN 'N/A'
					ELSE CNTRY
			END CNTRY

FROM
bronze.erp_loc_a101
