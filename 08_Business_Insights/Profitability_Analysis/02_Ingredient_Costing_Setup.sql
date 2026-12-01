
IF SCHEMA_ID ('Analysis') IS NULL
BEGIN
    EXEC('CREATE SCHEMA Analysis');
END;
GO
CREATE TABLE  Analysis.Ingredient_Cost (
    Ingredient_Cost_Id INT IDENTITY PRIMARY KEY,
    Ingredient_Id INT NOT NULL ,
    Unit_Cost DECIMAL  (10,4) NOT NULL,
    Cost_Unit VARCHAR (10) NOT NULL,
    Currency_Code CHAR(3) NOT NULL DEFAULT('USD'),
    Effective_From DATE NOT NULL,
    Effective_To DATE NOT NULL,

 CONSTRAINT Fk_Ingredient_Cost_Ingredient
 FOREIGN KEY  (Ingredient_Id)
 REFERENCES Pizza.Ingredient (Ingredient_Id),
CONSTRAINT Ck_Unit_Cost 
 CHECK (Unit_Cost > 0),
CONSTRAINT CK_Ingredient_Cost_Effective_Dates
 CHECK (Effective_To >= Effective_From)
);  

GO

INSERT INTO Analysis.Ingredient_Cost
(
    Ingredient_ID,
    Unit_Cost,
    Cost_Unit,
    Effective_From,
    Effective_To
)

SELECT
    p.Ingredient_ID,
    annual.Unit_Cost,
    p.Cost_Unit,
    annual.Effective_From,
    annual.Effective_To

FROM
(
    VALUES
    (1,  'Kg', 1.8000, 1.9500),
    (2,  'L',  2.4000, 2.5500),
    (3,  'L',  4.2000, 4.5500),
    (4,  'L',  3.1000, 3.2500),
    (5,  'L',  3.3000, 3.6000),
    (6,  'L',  3.8000, 4.0000),
    (7,  'Kg', 8.5000, 9.2000),
    (8,  'Kg', 7.2000, 7.6500),
    (9,  'Kg', 13.5000, 14.4000),
    (10, 'Kg', 9.8000, 10.5000),
    (11, 'Kg', 6.5000, 6.9500),
    (12, 'Kg', 7.5000, 8.1000),
    (13, 'Kg', 11.5000, 12.3000),
    (14, 'Kg', 8.5000, 9.1000),
    (15, 'Kg', 7.8000, 8.4500),
    (16, 'Kg', 12.5000, 13.4000),
    (17, 'Kg', 9.5000, 10.2000),
    (18, 'Kg', 8.8000, 9.2500),
    (19, 'Kg', 15.5000, 16.8000),
    (20, 'Kg', 6.2000, 6.7000),
    (21, 'Kg', 5.5000, 5.9000),
    (22, 'Kg', 1.8000, 1.9500),
    (23, 'Kg', 3.2000, 3.5500),
    (24, 'Kg', 6.8000, 7.3000),
    (25, 'Kg', 2.8000, 3.0000),
    (26, 'Kg', 4.5000, 4.8500),
    (27, 'Kg', 2.4000, 2.6500),
    (28, 'Kg', 4.0000, 4.3500),
    (29, 'Kg', 4.8000, 5.1000),
    (30, 'Kg', 1.4000, 1.5000),
    (31, 'L',  8.5000, 9.2500),
    (33, 'Kg', 18.0000, 19.2000),
    (34, 'Kg', 16.0000, 17.1000),
    (35, 'Kg', 0.6000, 0.6500),
    (36, 'Kg', 12.0000, 12.9000),
    (37, 'Kg', 9.0000, 9.8000),
    (38, 'Kg', 8.5000, 9.1000),
    (39, 'L',  4.2000, 4.5500),
    (40, 'Kg', 1.2000, 1.3000),
    (41, 'Kg', 0.9000, 0.9800),
    (42, 'Kg', 4.0000, 4.3000)
) AS p
(
    Ingredient_ID,
    Cost_Unit,
    Cost_2024,
    Cost_2025
)

CROSS APPLY
(
    VALUES
    (
        p.Cost_2024,
        CAST('2024-01-01' AS DATE),
        CAST('2024-12-31' AS DATE)
    ),
    (
        p.Cost_2025,
        CAST('2025-01-01' AS DATE),
        CAST('2025-12-31' AS DATE)
    )
) AS annual
(
    Unit_Cost,
    Effective_From,
    Effective_To
)

WHERE NOT EXISTS
(
    SELECT 1
    FROM Analysis.Ingredient_Cost existing
    WHERE existing.Ingredient_ID = p.Ingredient_ID
      AND existing.Effective_From = annual.Effective_From
      AND existing.Effective_To = annual.Effective_To
);

GO

-- Verify simulated ingredient cost records by year

SELECT
    YEAR(Effective_From) AS Cost_Year,
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Ingredient_ID) AS Unique_Ingredients,
    MIN(Effective_From) AS Period_Start,
    MAX(Effective_To) AS Period_End
FROM Analysis.Ingredient_Cost
GROUP BY YEAR(Effective_From)
ORDER BY Cost_Year;





