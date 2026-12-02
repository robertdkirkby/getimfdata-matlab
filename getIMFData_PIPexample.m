% Some codes demonstrating the use of getIMFData for PIP (Portfolio Investment Positions by Counterpart Economy) database.
% (PIP was previously called CPIS, Coordinated Portfolio Investment Survey.)
%
% The codes first show how to download the data for Argentina, the "Assets,
% Portfolio investment, Total investment, Positions, US Dollars" in 2015 to 2017 in Spain.
% In PIP the INDICATOR for "Portfolio investment, Total investment, Positions" (in USD) is P_TOTINV_P_USD
%
% The codes then show how to use getIMFData to get the dictionaries and search for the code for a variable.

%% Download the data from the IMF Portfolio Investment Positions dataset.
StartDate_IMF='2015';
EndDate_IMF='2017';
% The series_code for PIP is
% COUNTRY.ACCOUNTING_ENTRY.INDICATOR.SECTOR.COUNTERPART_SECTOR.COUNTERPART_COUNTRY.FREQUENCY
% ARG: Argentina
% A: Assets (L is Liabilities)
% P_TOTINV_P_USD: Portfolio investment, Total investment, Positions (in US dollars)
% S1: Total economy (the sector holding the investment)
% S1: Total economy (the counterpart sector)
% ESP: Spain (the counterpart country)
% A: Annual (S is half-yearly)
IMFdata.AssetsTotal = getIMFData('PIP', 'ARG.A.P_TOTINV_P_USD.S1.S1.ESP.A',StartDate_IMF,EndDate_IMF);

% The actual dates and data are kept in:
IMFdata.AssetsTotal.Dates
IMFdata.AssetsTotal.Data

% If you forget the codes you used to request this specific piece of data,
% you can always find them in
IMFdata.AssetsTotal.DataSeriesID

% The same, but half-yearly
IMFdata.AssetsTotal_S = getIMFData('PIP', 'ARG.A.P_TOTINV_P_USD.S1.S1.ESP.S',StartDate_IMF,EndDate_IMF);
IMFdata.AssetsTotal_S.Dates
IMFdata.AssetsTotal_S.Data

%% How to use getIMFData to get the dictionaries and search for the code for a variable.
% One way to figure out codes like 'P_TOTINV_P_USD' is via the IMF Data Explorer website,
% https://data.imf.org/en/Data-Explorer

% Alternatively, if you know the database_id, then you can use this as the
% only input to getIMFData() and it will return the codes and their names
% for each part of the series_code, which can be searched.

% Can grab the 'dictionary' for a given database by calling getIMFdata with only the database_id as sole input.
PIPdictionary=getIMFData('PIP');

% The parts of the series_code
PIPdictionary.SeriesCodeFormat

% Can then look for, e.g., the country code for New Zealand
PIPdictionary.COUNTRY(contains(PIPdictionary.COUNTRY.Name,'Zealand'),:)

% Can then look for, e.g., the indicators for total investment
PIPdictionary.INDICATOR(contains(PIPdictionary.INDICATOR.Name,'Total investment'),:)

% Or just leaf through PIPdictionary and see what you find :)
PIPdictionary
% Hmm, lets see what SECTOR is about
PIPdictionary.SECTOR
% And COUNTERPART_SECTOR
PIPdictionary.COUNTERPART_SECTOR
% This 'S13', General Government sounds like the counterpart sector I am interested in:
PIPdictionary.COUNTERPART_SECTOR(PIPdictionary.COUNTERPART_SECTOR.Code=="S13",:)
% (Note: 'S13' is the code to use in the series_code)
% Argentina does not report this breakdown for Spain, but the US does.
% US portfolio investment assets in Spanish general government
IMFdata.AssetsGenGov = getIMFData('PIP', 'USA.A.P_TOTINV_P_USD.S1.S13.ESP.A',StartDate_IMF,EndDate_IMF);
IMFdata.AssetsGenGov.Data

