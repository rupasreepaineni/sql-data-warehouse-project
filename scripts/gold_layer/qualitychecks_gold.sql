/*
===============================================================================
Quality Checks
===============================================================================
Script Purpose:
    This script performs quality checks to validate the integrity, consistency,
    and accuracy of the Gold Layer. These checks ensure:
    - Uniqueness of surrogate keys in dimension tables.
    - Referential integrity between fact and dimension tables.
    - Validation of relationships in the data model for analytical purposes.

Usage Notes:
    - Run these checks after data loading Silver Layer.
    - Investigate and resolve any discrepancies found during the checks.
===============================================================================
*/

-- =============================================================================
-- Checking 'gold.dim_customers'
-- =============================================================================
-- Check for Uniqueness of Customer Key in gold.dim_customers
-- Expectation: No results
SELECT 
    customer_key,
    COUNT(*) AS duplicate_count
FROM gold.dim_customers
GROUP BY customer_key
HAVING COUNT(*) > 1


/*Having two col's for gender - we use data integration
CASE 1: when we join two tables- a.nulls happen it meant for unmatching data b/w two tables
								  b. Null will appear if sql finds no match [We've to ask for the experts advice ,know the source which is master table]
								  here crm is more accurate*/
SELECT DISTINCT
ci.cst_gndr,
ca.GEN,
CASE WHEN ci.cst_gndr != 'n/a' THEN ci.cst_gndr --CRM is the Master gender info
ELSE COALESCE(ca.GEN,'n/a')
END as new_gen
FROM
silver.crm_cust_info ci
LEFT JOIN silver.erp_cust_az12 ca
ON ci.cst_key = ca.CID
LEFT JOIN silver.erp_loc_a101 la
ON	ci.cst_key = la.CID
ORDER BY 1,2
-- =============================================================================
-- Checking 'gold.dim_products'
-- =============================================================================
SELECT * FROM gold.dim_products


-- =============================================================================
-- Checking 'gold.fact_sales'
-- =============================================================================


	--quality check
	SELECT * FROM gold.fact_sales

	SELECT * FROM 
	gold.fact_sales fc
/*EFT JOIN gold.dim_customers dc
	ON fc.customer_key = dc.customer_key
	WHERE dc.customer_key IS NULL */
	LEFT JOIN gold.dim_products p
	ON fc.product_key = p.product_key
	WHERE  p.product_key IS NULl




















