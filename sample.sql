INSERT INTO sales ( Region, Engine_Size_L, Milleage_Km, Price_USD, Sales_Volume, Sales_Classification, Year)
SELECT Region, Engine_Size_L, Milleage_Km, Price_USD, Sales_Volume, Sales_Classification, Year
FROM bmw_sales_data;

ALTER TABLE sales
ADD COLUMN Year INT NOT NULL;


DROP TABLE model;
  SET FOREIGN_KEY_CHECKS = 0;
        DROP TABLE your_table_name;
        SET FOREIGN_KEY_CHECKS = 1;

INSERT INTO model ( Model, Colour, Transmission,Fuel_Type, Region_id)
SELECT Model, Colour, Transmission,Fuel_Type, s.Region_id
FROM bmw_sales_data b
JOIN sales s ON b.Region = s.Region;

