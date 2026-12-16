/*

==============================================================================================================
Stored Procedure: Load Bronze Layer (Source -> Bronze)
==============================================================================================================
Script Purpose:
   This stored procedure loads data into 'bronze ' schema from eternal csv files.
  It performs the following actions:
    -Truncates the bronze tables before loading data.
    -Uses the 'BULK INSERT' command to load data from csv files to bronze tables.
Parameters: 
  None
This stored procedure does not accept any parameters or return any values.
Usage example:
  EXEC bronze.load_bronze
==============================================================================================================
*/

CREATE OR ALTER PROCEDURE bronze.load_bronze AS 
  BEGIN
  
  PRINT '===============================================';
  PRINT 'Loading Bronze Layer';
  PRINT '===============================================';
  
  PRINT '------------------------------------------------';
  PRINT'Loading CRM Tables';
  PRINT '------------------------------------------------';
  
  PRINT '>>Trucating Table: bronze.crm_cust_info'
  TRUNCATE TABLE bronze.crm_cust_info
  PRINT '>>Inserting Data Into: bronze.crm_cust_info'
  BULK INSERT bronze.crm_cust_info
  FROM 'C:\Users\DataWarehouse\source_crm\cust_info.csv'
  WITH(
  	FIRSTROW = 2,
  	FIELDTERMINATOR = ',',
  	ROWTERMINATOR = '\n',
  	TABLOCK
  );
  
  --SELECT * FROM bronze.crm_cust_info
  /*
  Quality Check is imp-
  check the data is shifted and is in the correct columns,if we execute twice it'll load the files twice
  */
  
  /*
  Truncate- Quickly delete all rows from a table, resetting it to an empty table
  */
  
  PRINT '>>Trucating Table: bronze.crm_prod_info'
  TRUNCATE TABLE bronze.crm_prod_info
  PRINT '>>Inserting Data Into: bronze.crm_prod_info '
  BULK INSERT bronze.crm_prod_info
  FROM 'C:\Users\DataWarehouse\source_crm\prd_info.csv'
  WITH(
  	FIRSTROW = 2,
  	FIELDTERMINATOR = ',',
  	ROWTERMINATOR = '\n',
  	TABLOCK
  );
  
  
  PRINT '>>Trucating Table: bronze.crm_sales_details'
  TRUNCATE TABLE bronze.crm_sales_details
  
  PRINT '>>Inserting Data Into: bronze.crm_sales_details';
  BULK INSERT bronze.crm_sales_details
  FROM 'C:\Users\DataWarehouse\source_crm\sales_details.csv'
  WITH(
  	FIRSTROW = 2,
  	FIELDTERMINATOR = ',',
  	ROWTERMINATOR = '\n',
  	TABLOCK
  );
  
  PRINT '------------------------------------------------';
  PRINT'Loading ERP Tables';
  PRINT '------------------------------------------------';
  
  PRINT '>>Trucating Table: bronze.erp_cust_az12';
  TRUNCATE TABLE bronze.erp_cust_az12
  
  PRINT '>>Inserting Data Into: bronze.erp_cust_az12';
  BULK INSERT bronze.erp_cust_az12
  FROM 'C:\Users\DataWarehouse\source_erp\cust_az12.csv'
  WITH(
  	FIRSTROW = 2,
  	FIELDTERMINATOR = ',',
  	ROWTERMINATOR = '\n',
  	TABLOCK
  );
  
  PRINT '>>Trucating Table: bronze.erp_cust_az12'
  TRUNCATE TABLE bronze.erp_cust_az12
  
  PRINT '>>Inserting Data Into: bronze.erp_cust_az12'
  BULK INSERT bronze.erp_loc_a101
  FROM 'C:\Users\DataWarehouse\source_erp\loc_a101.csv'
  WITH(
  	FIRSTROW = 2,
  	FIELDTERMINATOR = ',',
  	ROWTERMINATOR = '\n',
  	TABLOCK
  );
  
  
  
  PRINT '>>Trucating Table: bronze.erp_px_cat_g1v2 '
  
  TRUNCATE TABLE bronze.erp_px_cat_g1v2
  
  PRINT '>>Inserting Data Into: bronze.erp_px_cat_g1v2 '
  BULK INSERT bronze.erp_px_cat_g1v2
  FROM 'C:\Users\DataWarehouse\source_erp\px_cat_g1v2.csv' 
  WITH(
  	FIRSTROW = 2,
  	FIELDTERMINATOR = ',', --as csv file separation will be ,
  	ROWTERMINATOR = '\n', -- new row 
  	TABLOCK
  );
END
