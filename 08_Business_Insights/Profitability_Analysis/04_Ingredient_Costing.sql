/*
=========================================================
URBAN SLICE PIZZA
PROFITABILITY ANALYSIS - INGREDIENT COSTING
Analysis Period: 2024 - 2025

IMPORTANT:
Ingredient costs are simulated analytical assumptions.
They are not verified supplier prices.
=========================================================
*/


/*=======================================================
  1. VALIDATE ANNUAL INGREDIENT COST RECORDS

  Expected:
  2024 = 41 records
  2025 = 41 records
=======================================================*/

SELECT
    YEAR(Effective_From) AS Cost_Year,
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Ingredient_ID) AS Unique_Ingredients,
    MIN(Effective_From) AS Period_Start,
    MAX(Effective_To) AS Period_End
FROM Analysis.Ingredient_Cost
GROUP BY YEAR(Effective_From)
ORDER BY Cost_Year;


/*=======================================================
  2. VALIDATE INGREDIENT COST COVERAGE

  Identify ingredients with and without cost records.
  Italian Seasoning (ID 32) is expected to have zero.
=======================================================*/

SELECT
    i.Ingredient_ID,
    i.Ingredient_Name,
    COUNT(ic.Ingredient_Cost_ID) AS Cost_Records
FROM Pizza.Ingredient i
LEFT JOIN Analysis.Ingredient_Cost ic
    ON i.Ingredient_ID = ic.Ingredient_ID
GROUP BY
    i.Ingredient_ID,
    i.Ingredient_Name
ORDER BY i.Ingredient_ID;


/*=======================================================
  3. VALIDATE MEASUREMENT UNIT ALIGNMENT

  Recipe contains CHAR(13) carriage returns.
  Remove them during comparison without modifying
  the original Recipe table.

  Expected: Zero mismatched rows.
=======================================================*/

SELECT DISTINCT
    i.Ingredient_ID,
    i.Ingredient_Name,
    r.Unit AS Recipe_Unit,
    ic.Cost_Unit
FROM Pizza.Recipe r
INNER JOIN Pizza.Ingredient i
    ON r.Ingredient_ID = i.Ingredient_ID
INNER JOIN Analysis.Ingredient_Cost ic
    ON i.Ingredient_ID = ic.Ingredient_ID
WHERE REPLACE(r.Unit, CHAR(13), '') <> ic.Cost_Unit
ORDER BY i.Ingredient_ID;


/*=======================================================
  4. CALCULATE INGREDIENT-LEVEL COSTS

  Calculate the estimated cost of each recipe ingredient
  using the corresponding annual simulated unit cost.

  Expected: 668 records
  334 records per year.
=======================================================*/

SELECT
    p.Product_Name,
    r.Size,
    i.Ingredient_Name,

    r.Quantity_Required,
    REPLACE(r.Unit, CHAR(13), '') AS Recipe_Unit,

    YEAR(ic.Effective_From) AS Cost_Year,
    ic.Unit_Cost,

    CAST(
        r.Quantity_Required * ic.Unit_Cost
        AS DECIMAL(18,4)
    ) AS Estimated_Ingredient_Cost

FROM Pizza.Recipe r

INNER JOIN Pizza.Product p
    ON r.Product_ID = p.Product_ID

INNER JOIN Pizza.Ingredient i
    ON r.Ingredient_ID = i.Ingredient_ID

INNER JOIN Analysis.Ingredient_Cost ic
    ON r.Ingredient_ID = ic.Ingredient_ID
    AND REPLACE(r.Unit, CHAR(13), '') = ic.Cost_Unit

ORDER BY
    p.Product_Name,
    r.Size,
    Cost_Year,
    i.Ingredient_Name;


/*=======================================================
  5. AGGREGATE INGREDIENT COST PER PRODUCT AND SIZE

  Sum individual ingredient costs to estimate the total
  ingredient cost of each product-size combination.

  Expected:
  55 product-size combinations
  110 records across both years.
=======================================================*/

SELECT
    p.Product_Name,
    r.Size,
    YEAR(ic.Effective_From) AS Cost_Year,

    COUNT(DISTINCT r.Ingredient_ID) AS Ingredients_Used,

    CAST(
        SUM(r.Quantity_Required * ic.Unit_Cost)
        AS DECIMAL(18,2)
    ) AS Estimated_Ingredient_Cost

FROM Pizza.Recipe r

INNER JOIN Pizza.Product p
    ON r.Product_ID = p.Product_ID

INNER JOIN Analysis.Ingredient_Cost ic
    ON r.Ingredient_ID = ic.Ingredient_ID
    AND REPLACE(r.Unit, CHAR(13), '') = ic.Cost_Unit

GROUP BY
    p.Product_Name,
    r.Size,
    YEAR(ic.Effective_From)

ORDER BY
    p.Product_Name,
    r.Size,
    Cost_Year;


/*=======================================================
  END OF INGREDIENT COSTING ANALYSIS
=======================================================*/