/*
-----------------------------------------------------------------------------------------------
CREATE Database and Schemas
-----------------------------------------------------------------------------------------
Script Purpose:
   This script creates a new database naed 'DataWarehouse' after checking if it already exists
   If the database exists, it is dropped and recreated. Additionally , the script sets up three schemas
   within the database: 'bronze' 'silver' and 'gold'.
WARNING:
  Running this script will drop the entire 'DataWarehouse' database if it exists.
  All data in the database will be permanently deleted.Proceed with caution
  and ensure you've proper backups before running this script.


*/




--Drop and recreate the 'Databasewarehouse' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name ='DataWarehouse')
BEGIN
 ALTER DATABASE DataWarehouse SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
 DROP DATABASE DataWarehouse
END;

--create Database '	DataWarehouse'
GO 
USE Master;

CREATE DATABASE DataWarehouse;

USE DataWarehouse;

DROP SCHEMA Bronze;

CREATE SCHEMA bronze;
GO
CREATE SCHEMA gold;
GO
CREATE SCHEMA silver;











