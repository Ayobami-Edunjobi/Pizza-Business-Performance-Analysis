Ingredient Costing Methodology

1. Overview

This stage of the Urban Slice Pizza project introduces an ingredient-level costing analysis to estimate the ingredient cost of preparing each product and available size.

The original operational dataset contained recipe quantities and ingredient information but did not include historical ingredient purchasing costs. Therefore, supplementary simulated ingredient cost data was introduced for analytical demonstration.

The costing analysis covers 2024 and 2025 and uses the existing recipe structure alongside the supplementary ingredient cost records.

2. Data Sources

The analysis uses the following tables:

Original operational tables

Pizza.Ingredient – ingredient identification and descriptions.

Pizza.Recipe – ingredients required for each product, including quantity, unit and product size.

Pizza.Products – product identification and names.

Supplementary analytical table

Analysis.Ingredient_Cost – simulated annual ingredient unit costs for 2024 and 2025.

The supplementary costing table is stored separately under the Analysis schema to distinguish analyst-created costing assumptions from the original operational database.

3. Ingredient Cost Data

Simulated ingredient unit costs were introduced for 41 ingredients across two annual periods:

2024: 41 ingredient cost records.

2025: 41 ingredient cost records.

Total: 82 records.

Italian Seasoning was excluded from the costing records because it had no corresponding recipe usage in the original dataset.

All simulated costs are expressed in USD and use the corresponding measurement units in the recipe data.

4. Cost Calculation

The estimated ingredient cost is calculated using:

Estimated Ingredient Cost = Recipe Quantity Required × Ingredient Unit Cost

For each recipe ingredient, the corresponding annual unit cost is retrieved from Analysis.Ingredient_Cost.

The individual ingredient costs are then aggregated by:

Product

Product size

Cost year

This produces an estimated ingredient cost for each product-size combination in 2024 and 2025.

5. Measurement Unit Alignment

Ingredient quantities and unit costs must use consistent measurement units before multiplication.

During validation, a data-quality issue was identified in Pizza.Recipe: its unit values contained an additional carriage return character (CHAR(13)).

For example, the hexadecimal representation of the original Kg value was 0x4B670D, indicating the presence of the carriage return character.

The issue was handled within the analytical query using:

REPLACE(r.Unit, CHAR(13), '')

This allowed the recipe units to be compared correctly with the supplementary costing units without modifying the original operational records.

Eggs also required a measurement conversion because recipe quantities were recorded in kilograms while inventory quantities were recorded in pieces. The business confirmed an average egg weight of 50 grams, equivalent to 0.050 kilograms per egg.


6. Validation Results

The costing data and calculations were subjected to validation checks.

Validation                                     Result

Annual ingredient cost records                  41 per year


Unique ingredients costed                       41 per year


Total supplementary cost records                82


Recipe ingredient records matched per year      334


Total ingredient-level costing records          668


Products covered                                25 per year


Product-size combinations                       55


Product-size costing records                    110



The validation confirmed that the recipe ingredient records successfully matched the corresponding annual ingredient costs.


7. Scope of the Costing Analysis

The resulting estimates represent ingredient costs only.

They do not include labour, delivery, utilities, rent or other operating expenses.

The costing analysis provides an illustrative foundation for subsequent product-level revenue and profitability comparisons.