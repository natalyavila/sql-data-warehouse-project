USE DataWarehouse;

CREATE OR ALTER PROCEDURE bronze.load_bronze AS
BEGIN
	DECLARE @start_time DATETIME, @end_time DATETIME, @batch_start_time DATETIME, @batch_end_time DATETIME;
	BEGIN TRY
	SET @batch_start_time = GETDATE();
	PRINT '================================================';
	PRINT 'Loading Bronze Layer';
	PRINT '================================================';

	PRINT '************************************************';
	PRINT 'Loading CRM Tables';
	PRINT '************************************************';

	-- crm_cust_info
	
	SET @start_time = GETDATE();
	PRINT '--- Truncating Table: bronze.crm_cust_info';
	TRUNCATE TABLE bronze.crm_cust_info;
	
	-- Inserción masiva de los datos directamente a la base base de datos, sin necesidad de hacerlo fila por fila.
	PRINT '--- Inserting Data Into: bronze.crm_cust_info';
	BULK INSERT bronze.crm_cust_info
	FROM '/var/opt/mssql/data-local/cust_info.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '*** Load Duration:' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '------------------------------------------------';
	
	-- crm_prod_info
	
	SET @start_time = GETDATE();
	PRINT '--- Truncating Table: bronze.crm_prod_info';
	TRUNCATE TABLE bronze.crm_prod_info;
	
	-- Inserción masiva de los datos directamente a la base base de datos, sin necesidad de hacerlo fila por fila.
	PRINT '--- Inserting Data Into: bronze.crm_prod_info';
	BULK INSERT bronze.crm_prod_info
	FROM '/var/opt/mssql/data-local/prd_info.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '*** Load Duration:' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '------------------------------------------------';
	
	-- crm_sales_details
	
	SET @start_time = GETDATE();
	PRINT '--- Truncating Table: bronze.crm_sales_details';
	TRUNCATE TABLE bronze.crm_sales_details;
	
	-- Inserción masiva de los datos directamente a la base base de datos, sin necesidad de hacerlo fila por fila.
	PRINT '--- Inserting Data Into: bronze.crm_sales_details';
	BULK INSERT bronze.crm_sales_details
	FROM '/var/opt/mssql/data-local/sales_details.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '*** Load Duration:' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '------------------------------------------------';
	
	
	PRINT '************************************************';
	PRINT 'Loading ERP Tables';
	PRINT '************************************************';

	-- erp_cust_az12
	
	SET @start_time = GETDATE();
	PRINT '--- Truncating Table: bronze.erp_cust_az12';
	TRUNCATE TABLE bronze.erp_cust_az12;
	
	-- Inserción masiva de los datos directamente a la base base de datos, sin necesidad de hacerlo fila por fila.
	PRINT '--- Inserting Data Into: bronze.erp_cust_az12';
	BULK INSERT bronze.erp_cust_az12
	FROM '/var/opt/mssql/data-local/CUST_AZ12.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '*** Load Duration:' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '------------------------------------------------';
	
	
	-- erp_loc_a101
	
	SET @start_time = GETDATE();
	PRINT '--- Truncating Table: bronze.erp_loc_a101';
	TRUNCATE TABLE bronze.erp_loc_a101;
	
	-- Inserción masiva de los datos directamente a la base base de datos, sin necesidad de hacerlo fila por fila.
	PRINT '--- Inserting Data Into: bronze.erp_loc_a101';
	BULK INSERT bronze.erp_loc_a101
	FROM '/var/opt/mssql/data-local/LOC_A101.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '*** Load Duration:' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '------------------------------------------------';
	
	
	-- erp_px_cat_g1v2
	
	SET @start_time = GETDATE();
	PRINT '--- Truncating Table: bronze.erp_px_cat_g1v2';
	TRUNCATE TABLE bronze.erp_px_cat_g1v2;
	
	-- Inserción masiva de los datos directamente a la base base de datos, sin necesidad de hacerlo fila por fila.
	PRINT '--- Inserting Data Into: bronze.erp_px_cat_g1v2';
	BULK INSERT bronze.erp_px_cat_g1v2
	FROM '/var/opt/mssql/data-local/PX_CAT_G1V2.csv'
	WITH (
		FIRSTROW = 2,
		FIELDTERMINATOR = ',',
		TABLOCK
	);
	SET @end_time = GETDATE();
	PRINT '*** Load Duration:' + CAST (DATEDIFF(second, @start_time, @end_time) AS NVARCHAR) + ' seconds';
	PRINT '------------------------------------------------';
	
	SET @batch_end_time = GETDATE();
		PRINT '================================================';
		PRINT 'Loading Bronze Layer is Completed';
		PRINT 'Total Load Duration: ' + CAST(DATEDIFF(SECOND, @batch_start_time, @batch_end_time) AS NVARCHAR) + ' seconds';
		PRINT '================================================'; 
	END TRY
	BEGIN CATCH
		PRINT '================================================';
		PRINT 'ERROR al cargar Bronze Layer';
		PRINT 'Error Message: ' + ERROR_MESSAGE();
		PRINT '================================================'; 
	END CATCH
END













