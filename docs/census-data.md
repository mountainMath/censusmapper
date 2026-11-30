# Understanding census data

Some things that look like errors come from how Statistics Canada publishes census data.

## Random rounding

Counts are randomly rounded to a multiple of 5 (or 10 in some tables) to protect privacy. Sub-totals may not add up exactly to the total, and small counts can show as 0 or 5.

## Suppression

Data for areas with very small populations, or with low response rates, is suppressed. These areas show as missing (NA) rather than zero.

## Boundary changes

Geographic boundaries change between censuses. A region with the same name can cover a different area in different census years, so comparing years directly can be misleading.

## Sample vs. full counts

Some variables come from the full census count and others from the long-form sample. Sample-based estimates have sampling error, which is larger for small areas.

## Changing definitions

Variable definitions and categories change between census years. Check the definition for each year before comparing.

## On CensusMapper

**Missing values** are shown in dark grey on the map, and as *N/A* when you click a region. A value is missing when Statistics Canada suppressed it, or when the map's formula can't be calculated for that region, for example a share of zero households.

**What a variable means:** click a region and open **All variables…** to see the census variables the map uses, with each one's place in the census topic hierarchy. In the [map editor](map-editor.md), the variable tree lists every variable of a census year. For the exact definitions, see the Statistics Canada [Dictionary, Census of Population 2021](https://www12.statcan.gc.ca/census-recensement/2021/ref/dict/index-eng.cfm), or the dictionary for the year you're looking at.

**Comparing census years:** a map shows one census year. Before comparing two maps from different years, check that the variables have the same definition and that the regions you're comparing kept their boundaries.

Still think a value is wrong? Please [report it](reporting.md), even if you're not sure.
