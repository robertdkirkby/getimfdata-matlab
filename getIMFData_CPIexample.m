%% Get the 'Consumer Price Index, All Items' for the US and UK (in IMF CPI database) for 1990 to the present.
%
% Code shows how you can automatically get the info on the dataset and then
% look through this to find the code for the variable and countries that you want to look at.
% Also shows how you can use the current date as the final date for your requests.
%
% Note that if the data is not available for all countries for all time periods, this will be dealt with
% automatically and NaN signifies missing data.

% First we need to figure out the series_code for 'Consumer Price Index, All Items'.
% Easiest is just get all the info on the dataset using,
CPIdata = getIMFData('CPI');
% The parts of the series_code are
CPIdata.SeriesCodeFormat
% which is COUNTRY.INDEX_TYPE.COICOP_1999.TYPE_OF_TRANSFORMATION.FREQUENCY
% So look at each of these,
CPIdata.INDEX_TYPE % CPI is 'Consumer price index (CPI)'
CPIdata.COICOP_1999 % _T is 'All Items'
CPIdata.TYPE_OF_TRANSFORMATION % IX is 'Index'
CPIdata.FREQUENCY % M is 'Monthly'
% Similarly, you can see all the country codes looking at
CPIdata.COUNTRY
% You could also use the IMF Data Explorer website to figure out the relevant codes.
% https://data.imf.org/en/Data-Explorer

% Get the CPI data for US
CPI_US = getIMFData('CPI', 'USA.CPI._T.IX.M', '1990', char(string(datetime('today'),'yyyy-MM-dd')));
% Get the CPI data for UK
CPI_UK = getIMFData('CPI', 'GBR.CPI._T.IX.M', '1990', char(string(datetime('today'),'yyyy-MM-dd')));
% Note: IMF Country Code for United Kingdom is GBR (Great Britain)

% Use matlab to graph both of these, the Dates are matlab datetime so they give a date x-axis
figure(1)
plot(CPI_US.Dates,CPI_US.Data,CPI_UK.Dates,CPI_UK.Data)
legend('USA','United Kingdom')
title('Consumer Price Index, All Items')

