# getimfdata-matlab
Matlab functions for directly importing data from IMF (International Monetary Fund)

An explanation of the function is at: http://www.robertdkirkby.com/codes-toolkits/getimfdata/

Updated in 2026 for the new IMF data API (api.imf.org, SDMX 3.0); the old dataservices.imf.org no longer exists.

Easiest way to use: find the data you want in the IMF Data Explorer, https://data.imf.org/en/Data-Explorer, 
click the (i) info button next to the variable to see its series_code (e.g. `AUS.NETAL_P.NIIP.USD.A`), and then
```
output=getIMFData('IIP','AUS.NETAL_P.NIIP.USD.A');
```
The dates are in `output.Dates` and the data in `output.Data`.

- `getIMFData('')` lists all the IMF databases, and the country and frequency codes.
- `getIMFData('WEO')` lists the codes (with names) for each part of the series_code in a database, and its vintages.
- `getIMFData(database_id, series_code, observation_start, observation_end, vintage_id)`, where the dates are 'yyyy-mm-dd' or 'yyyy', and the vintage is, e.g., '2025M10'.

Examples:
- `getIMFDatademo.m`: Balance of Payments (BOP), World Economic Outlook (WEO), finding codes, and vintages
- `getIMFData_CPIexample.m`: Consumer Price Index (CPI)
- `getIMFData_ERexample.m`: Exchange Rates (ER), loop over all countries (formerly the IFS example)
- `getIMFData_IMTSexample.m`: International Trade in Goods (IMTS, formerly DOT)
- `getIMFData_PIPexample.m`: Portfolio Investment Positions (PIP, formerly CPIS)
- `getIMFData_GFSexample.m`: Government Finance Statistics (GFS)

Note: the input format changed with the new IMF API, code written for the old version of getIMFData will need updating.
