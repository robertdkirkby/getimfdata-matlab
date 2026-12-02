% Some codes demonstrating the use of getIMFData.
%
% The codes first show how to download the UK current account data from the
% IMF Balance of Payments (BOP) database.
%
% They then show how to use getIMFData to find the codes for a variable.
%
% Then they download the UK current account and its components and graph
% them as a percent of GDP.
%
% Lastly they show how to get an older vintage of the data.

%% Download the UK current account data from the IMF Balance of Payments dataset.
StartDate_IMF='2000';
EndDate_IMF='2018';

% The series_code is made of several parts separated by '.', for BOP these are
% COUNTRY.BOP_ACCOUNTING_ENTRY.INDICATOR.UNIT.FREQUENCY
% GBR: United Kingdom
% NETCD_T: Net (credits less debits)
% CAB: Current account balance
% USD: US dollars
% A: Annual
IMFdata.CAB_Net = getIMFData('BOP', 'GBR.NETCD_T.CAB.USD.A',StartDate_IMF,EndDate_IMF);

% The actual dates and data are kept in:
IMFdata.CAB_Net.Dates
IMFdata.CAB_Net.Data

% If you look at the
IMFdata.CAB_Net
% you will see it also contains DataSeriesID, which is the series_code of
% the data (so you can always tell what exactly it is that the data is about).

%% How to find the codes for a variable.
% The easiest way to figure out codes like 'GBR.NETCD_T.CAB.USD.A' is via the IMF Data Explorer website,
% https://data.imf.org/en/Data-Explorer
% Navigate to the data you want, click the (i) info button on the left of
% the variable and it will show the series_code. The Data Explorer URL contains
% the database_id, e.g. datasetUrn=IMF.STA:BOP(21.0.0) means database_id='BOP'.

% Alternatively, you can use getIMFData itself.
% With database_id='' as the only input, getIMFData() lists all the databases
% (as well as all the country codes and frequency codes)
IMFdatabases=getIMFData('');
IMFdatabases.DatabaseIDs
% Can then look for, e.g., databases about national accounts
IMFdatabases.DatabaseIDs(contains(IMFdatabases.DatabaseIDs.("Database Name"),'National'),:)

% Some database_id include
% BOP: Balance of Payments
% ANEA, QNEA: National Economic Accounts, Annual and Quarterly
% WEO: World Economic Outlook
% CPI: Consumer Price Index
% ER: Exchange Rates
% (The old IFS, International Financial Statistics, database no longer exists,
%  its contents are now spread across ER, CPI, QNEA, MFS_*, IL, etc.)

% With the database_id as the only input, getIMFData() lists the codes in
% that database, for each part of the series_code.
BOPdictionary=getIMFData('BOP');
% What are the parts of the series_code?
BOPdictionary.SeriesCodeFormat
% Can then look for, e.g., the country code for New Zealand
BOPdictionary.COUNTRY(contains(BOPdictionary.COUNTRY.Name,'Zealand'),:)
% Can then look for, e.g., the indicator for the current account
BOPdictionary.INDICATOR(contains(BOPdictionary.INDICATOR.Name,'Current account'),:)
% And see what the other parts are
BOPdictionary.BOP_ACCOUNTING_ENTRY
BOPdictionary.UNIT
BOPdictionary.FREQUENCY
% Note: BOP has series in domestic currency (XDC), but the observations are
% in USD (getIMFData will warn you if you request a series that has no observations).

%% Download the UK current account and its components and graph them.

% Codes (the INDICATOR part of the BOP series_code) that I might want to use here are as follows,
%
% CAB: Current account balance (credit less debit)
% G: Goods
% S: Services
% GS: Goods and services
% IN1: Primary income
% IN2: Secondary income
% KAB: Capital account balance (credit less debit)
%
% Combined with BOP_ACCOUNTING_ENTRY:
% NETCD_T: Net (credits less debits)
% CD_T: Credit/Revenue
% DB_T: Debit/Expenditure
%
% Note: USD can be replaced with EUR

IMFdata.CAB_Net = getIMFData('BOP', 'GBR.NETCD_T.CAB.USD.A',StartDate_IMF,EndDate_IMF);

IMFdata.CAB_GoodsNet = getIMFData('BOP', 'GBR.NETCD_T.G.USD.A',StartDate_IMF,EndDate_IMF);
IMFdata.CAB_ServicesNet = getIMFData('BOP', 'GBR.NETCD_T.S.USD.A',StartDate_IMF,EndDate_IMF);
IMFdata.CAB_PrimaryIncomeNet = getIMFData('BOP', 'GBR.NETCD_T.IN1.USD.A',StartDate_IMF,EndDate_IMF);
IMFdata.CAB_SecondaryIncomeNet = getIMFData('BOP', 'GBR.NETCD_T.IN2.USD.A',StartDate_IMF,EndDate_IMF);

% Will also need GDP in US dollars, which we get from the WEO (World Economic Outlook)
% NGDPD: Gross domestic product (GDP), Current prices, US dollar
% (Note: WEO series_code has just three parts, COUNTRY.INDICATOR.FREQUENCY)
IMFdata.NGDP = getIMFData('WEO', 'GBR.NGDPD.A',StartDate_IMF,EndDate_IMF);

% Graph using plot
figure(1)
plot(IMFdata.CAB_Net.Dates,100*IMFdata.CAB_Net.Data./IMFdata.NGDP.Data)
hold on
plot(IMFdata.CAB_ServicesNet.Dates,100*IMFdata.CAB_ServicesNet.Data./IMFdata.NGDP.Data)
plot(IMFdata.CAB_GoodsNet.Dates,100*IMFdata.CAB_GoodsNet.Data./IMFdata.NGDP.Data)
plot(IMFdata.CAB_PrimaryIncomeNet.Dates,100*IMFdata.CAB_PrimaryIncomeNet.Data./IMFdata.NGDP.Data)
plot(IMFdata.CAB_SecondaryIncomeNet.Dates,100*IMFdata.CAB_SecondaryIncomeNet.Data./IMFdata.NGDP.Data)
hold off
legend('Current Account Balance (Total)','Services','Goods','Primary Income','Secondary Income')
title('UK Current Account Balance')
ylabel('Percent of GDP')


%% Vintages
% Some databases have older vintages of the data available, e.g., the World
% Economic Outlook from October 2025. The vintage_id is year and month,
% 'yyyyMmm' or 'yyyy-mm'. To see which vintages there are, use the
% dictionary for the database
WEOdictionary=getIMFData('WEO');
WEOdictionary.Vintages

% UK GDP (in US dollars), including the forecasts, from the October 2025 WEO
IMFdata.NGDP_Oct2025 = getIMFData('WEO', 'GBR.NGDPD.A',[],[],'2025M10');
% And from the current WEO
IMFdata.NGDP_Current = getIMFData('WEO', 'GBR.NGDPD.A');

figure(2)
plot(IMFdata.NGDP_Oct2025.Dates,IMFdata.NGDP_Oct2025.Data/10^9,IMFdata.NGDP_Current.Dates,IMFdata.NGDP_Current.Data/10^9)
legend('WEO October 2025','WEO current')
title('UK GDP (including WEO forecasts)')
ylabel('Billions of US dollars')

