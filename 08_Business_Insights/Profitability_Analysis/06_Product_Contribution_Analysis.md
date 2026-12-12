Product Contribution Analysis



1\. Business Objective



The objective of this analysis was to evaluate product-level financial performance by examining revenue, estimated ingredient expenditure, contribution and contribution margin.



The analysis extends the earlier sales performance investigation by incorporating estimated ingredient costs to understand how much revenue remains after accounting for the estimated cost of ingredients used to prepare products.



The analysis covers the 2024 and 2025 financial periods.



2\. Data Sources



The analysis used the following SQL Server tables:



Table                   Purpose



Pizza.Order\_Item        Product quantities sold, unit prices and product sizes.



Pizza.\[Order]            Transaction dates used to identify the sales year.



Pizza.Product            Product names and product identifiers.



Pizza.Recipe             Defines the ingredients and quantities required for each prepared product and size.



Analysis.Ingredient\_Cost  Provides simulated annual ingredient unit costs used for the analysis.





\*The Analysis.Ingredient\_Cost table was created separately from the original business schema to accommodate estimated ingredient costs without modifying the original operational tables.





3\. Analytical Methodology



The analysis was performed in stages using Common Table Expressions (CTEs).





3.1 Recipe Costing



The first stage calculated the estimated ingredient cost required to produce one unit of each prepared product and size.



For each recipe ingredient, the required quantity was multiplied by its corresponding annual unit cost.



And the Formula used was:



Estimated Ingredient Cost Per Unit = SUM(Quantity Required × Ingredient Unit Cost)



Ingredient costs were matched to recipe records using Ingredient\_ID and measurement units.



I must admit that a carriage-return character found in the original Recipe.Unit values was removed during unit comparison to ensure accurate matching.





3.2 Sales Aggregation



The second stage aggregated sales by product, size and year.



The following metrics were calculated:



Total units sold.



Total revenue.



Formula used was:



Revenue = SUM(Quantity Sold × Unit Price)



The transaction date from Pizza.\[Order] was used to identify the corresponding sales year.





3.3 Product Contribution Calculation



The third stage combined the sales aggregates with the corresponding annual recipe costs.



The matching criteria included:



Product ID.



Product size.



Sales year and ingredient costing year.



The following metrics were calculated:



Estimated Ingredient Expenditure



Total Units Sold × Estimated Ingredient Cost Per Unit



Contribution After Ingredient Costs



Revenue − Estimated Ingredient Expenditure



Contribution Margin Percentage



(Contribution ÷ Revenue) × 100



Contribution was calculated for each product, size and year before the results were aggregated at product level.





3.4 Product-Level Aggregation



The detailed results were joined to Pizza.Product using Product\_ID to retrieve product names.



Revenue, estimated ingredient expenditure and contribution were summed across product sizes and both financial years.



The overall contribution margin was recalculated using total contribution divided by total revenue.



This approach ensures that the overall margin is weighted by revenue rather than calculated as a simple average of individual margins.





4\. Key Findings



The analysis produced the following findings:



Pepperoni Pizza generated the highest overall contribution, approximately $12,106.34.



Cinnamon Sticks recorded the highest overall contribution margin at 92.47%.



Meat Lovers Pizza recorded the lowest overall contribution margin at 77.85%.



Pepperoni Pizza remained the highest contributor in both 2024 and 2025.



All 25 products recorded lower contribution margins in 2025 compared with 2024.



The findings demonstrate that products generating the highest contribution in monetary terms are not necessarily those with the highest contribution margins.





5\. Analytical Limitations and Assumptions



The original business dataset did not contain actual historical ingredient purchase costs. Therefore, annual ingredient costs were simulated for analytical purposes.



These estimates were stored in a separate Analysis schema, leaving the original operational database tables unchanged.



Five beverage products had no corresponding recipe records because they were not prepared or processed by the business. They were therefore excluded from this recipe-based contribution analysis.





6\. Conclusion



The analysis demonstrates how sales transaction data and recipe information can be combined with estimated ingredient costs to evaluate product-level contribution.



It provides a basis for comparing product performance, identifying products with relatively high or low contribution margins and highlighting changes between financial years.



The results can support further business investigation, particularly around ingredient-cost management and product pricing. However, any operational decisions would require validation against actual supplier costs and the other expenses involved in running the business.

