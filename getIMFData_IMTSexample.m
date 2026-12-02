% Some codes demonstrating the use of getIMFData for IMTS (International Trade in Goods (by partner country)) database.
% (IMTS was previously called DOT, Direction of Trade Statistics.)
%
% The codes first show how to download the data for US, the "Trade balance goods, US dollar" in 2000 to 2017 with China.
% In IMTS the INDICATOR for "Trade balance goods, US dollar" is TBG_USD
%
% The codes then show how to use getIMFData to get the dictionaries and search for the code for a variable.

%% Download the data from the IMF International Trade in Goods dataset.
StartDate_IMF='2000';
EndDate_IMF='2017';
% The series_code for IMTS is COUNTRY.INDICATOR.COUNTERPART_COUNTRY.FREQUENCY
% USA: United States
% TBG_USD: Trade balance goods, US dollar
% CHN: China (the counterpart country; 'G001' is World)
% A: Annual (Q is quarterly, M is monthly)
IMFdata.GoodsTradeBalance = getIMFData('IMTS', 'USA.TBG_USD.CHN.A',StartDate_IMF,EndDate_IMF);

% The actual dates and data are kept in:
IMFdata.GoodsTradeBalance.Dates
IMFdata.GoodsTradeBalance.Data

% If you forget the codes you used to request this specific piece of data,
% you can always find them in
IMFdata.GoodsTradeBalance.DataSeriesID

% Exports and imports
IMFdata.GoodsExports = getIMFData('IMTS', 'USA.XG_FOB_USD.CHN.A',StartDate_IMF,EndDate_IMF);
IMFdata.GoodsImports = getIMFData('IMTS', 'USA.MG_CIF_USD.CHN.A',StartDate_IMF,EndDate_IMF);

figure(1)
plot(IMFdata.GoodsExports.Dates,IMFdata.GoodsExports.Data/10^9,IMFdata.GoodsImports.Dates,IMFdata.GoodsImports.Data/10^9,IMFdata.GoodsTradeBalance.Dates,IMFdata.GoodsTradeBalance.Data/10^9)
legend('Exports (FOB)','Imports (CIF)','Trade balance')
title('US goods trade with China')
ylabel('Billions of US dollars')

%% How to use getIMFData to get the dictionaries and search for the code for a variable.
% One way to figure out codes like 'TBG_USD' is via the IMF Data Explorer website,
% https://data.imf.org/en/Data-Explorer

% Alternatively, if you know the database_id, then you can use this as the
% only input to getIMFData() and it will return the codes and their names
% for each part of the series_code, which can be searched.

% Can grab the 'dictionary' for a given database by calling getIMFdata with only the database_id as sole input.
IMTSdictionary=getIMFData('IMTS');

% The parts of the series_code
IMTSdictionary.SeriesCodeFormat

% Can then look for, e.g., the country code for New Zealand
IMTSdictionary.COUNTRY(contains(IMTSdictionary.COUNTRY.Name,'Zealand'),:)

% Can then look for, e.g., the indicator for the trade balance
IMTSdictionary.INDICATOR(contains(IMTSdictionary.INDICATOR.Name,'Trade balance'),:)

% Or just leaf through IMTSdictionary and see what you find :)
IMTSdictionary
IMTSdictionary.INDICATOR

