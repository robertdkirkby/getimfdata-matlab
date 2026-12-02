% Some codes demonstrating the use of getIMFData for GFS (Government Finance Statistics) databases.
% There are seven GFS databases:
% GFS_SOO: Statement of Operations (revenue and expense)
% GFS_COFOG: Government Expenditures by Function
% GFS_SSUC: Statement of Sources and Uses of Cash
% GFS_BS: Balance Sheet
% GFS_SFCP: Stocks and Flows by Counterparty
% GFS_SOEF: Statement of Other Economic Flows
% QGFS: Quarterly Government Finance Statistics
%
% All of the annual GFS databases have a series_code of the form
%   COUNTRY.SECTOR.GFS_GRP.INDICATOR.TYPE_OF_TRANSFORMATION.FREQUENCY
% and they differ just in which variables (INDICATOR) they contain.
% QGFS has a series_code of the form
%   COUNTRY.ACCOUNTS.SECTOR.INDICATOR.FREQUENCY
%
% The codes then show how to use getIMFData to get the dictionaries and search for the code for a variable.


%% Special thanks to Mikhail Nicolaev for implementing the GFS databases in (a previous version of) getIMFData!


%% For all the data, let's use the same time period, and country
StartDate_IMF='2010';
EndDate_IMF='2017';
% USA: United States
% S13: General government
% POGDP_PT: Percent of GDP (XDC is domestic currency)
% A: Annual

%% Download some data from the GFS_SOO dataset.
% G2M: Expenditure (the GFS_GRP, group)
% G21_T: Compensation of employees, Transactions
IMFdata.US_GenGov_CompEmp = getIMFData('GFS_SOO', 'USA.S13.G2M.G21_T.POGDP_PT.A',StartDate_IMF,EndDate_IMF);

% The actual dates and data are kept in:
IMFdata.US_GenGov_CompEmp.Dates
IMFdata.US_GenGov_CompEmp.Data

%% Download some data from the GFS_SFCP dataset.
% BS: Balance Sheet (the GFS_GRP, group)
% FA_FD_A_SP: Financial assets, Foreign Debtors (so the counterparty is external), Stock positions
IMFdata.US_GenGov_FinAssetsExternal = getIMFData('GFS_SFCP', 'USA.S13.BS.FA_FD_A_SP.POGDP_PT.A',StartDate_IMF,EndDate_IMF);

% The actual dates and data are kept in:
IMFdata.US_GenGov_FinAssetsExternal.Data

%% Download some data from the GFS_BS dataset.
% BI: Balancing Items (the GFS_GRP, group)
% NFW_A_SP_MI: Net financial worth, Stock positions
IMFdata.US_GenGov_NetFinWorth = getIMFData('GFS_BS', 'USA.S13.BI.NFW_A_SP_MI.POGDP_PT.A',StartDate_IMF,EndDate_IMF);

% The actual dates and data are kept in:
IMFdata.US_GenGov_NetFinWorth.Data

%% Download some data from the GFS_SOEF dataset.
% OEF: Other economic flows (the GFS_GRP, group)
% G92_A_OEF: Other economic flows in financial assets (holding gains and losses, and other changes in volume)
% The US does not report this (the series exists, but all the values are missing, so you would just get NaN),
% so we use the UK (GBR) instead.
IMFdata.UK_GenGov_OEFfinancial = getIMFData('GFS_SOEF', 'GBR.S13.OEF.G92_A_OEF.POGDP_PT.A',StartDate_IMF,EndDate_IMF);

% The actual dates and data are kept in:
IMFdata.UK_GenGov_OEFfinancial.Data

%% Download some quarterly data from the QGFS dataset.
% SOO: Statement of operations (the ACCOUNTS)
% G21_T_XDC: Compensation of employees, Transactions, Domestic currency
% Q: Quarterly
IMFdata.US_GenGov_CompEmp_Q = getIMFData('QGFS', 'USA.SOO.S13.G21_T_XDC.Q',StartDate_IMF,EndDate_IMF);

% The actual dates and data are kept in:
IMFdata.US_GenGov_CompEmp_Q.Dates
IMFdata.US_GenGov_CompEmp_Q.Data

%% How to use getIMFData to get the dictionaries and search for the code for a variable.
% One way to figure out codes like 'S13' is via the IMF Data Explorer website,
% https://data.imf.org/en/Data-Explorer

% Alternatively, if you know the database_id, then you can use this as the
% only input to getIMFData() and it will return the codes and their names
% for each part of the series_code, which can be searched.

% We are here looking specifically at the database_id
% GFS_SOO: GFS Statement of Operations
% But it could be any database_id

% Can grab the 'dictionary' for a given database by calling getIMFdata with only the database_id as sole input.
GFSdictionary=getIMFData('GFS_SOO');

% The parts of the series_code
GFSdictionary.SeriesCodeFormat

% Can then look for, e.g., the country code for New Zealand
GFSdictionary.COUNTRY(contains(GFSdictionary.COUNTRY.Name,'Zealand'),:)

% Can then look for, e.g., the indicators about compensation of employees
GFSdictionary.INDICATOR(contains(GFSdictionary.INDICATOR.Name,'Compensation of employees'),:)

% Or just leaf through GFSdictionary and see what you find :)
GFSdictionary
% Hmm, lets see what SECTOR is about
GFSdictionary.SECTOR
% What about the groups (GFS_GRP)?
GFSdictionary.GFS_GRP
% What about the units (TYPE_OF_TRANSFORMATION)?
GFSdictionary.TYPE_OF_TRANSFORMATION

