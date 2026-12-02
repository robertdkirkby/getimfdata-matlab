%% Get the USD-exchange rate data for all countries (in IMF ER, Exchange Rates, database) for 1920 to the present.
%
% Code shows how you can automatically get the country list.
% Also shows how you can use the current date as the final date for your requests.
% Loops over the different countries to request the data for each
% All the data is stored in a matrix which is then converted into a timetable by the final line of code
%
% Note that the data is not available for all countries for all time periods, but this is dealt with
% automatically and NaN signifies missing data. (For countries that do not have the data at all,
% getIMFData prints a warning and the column is all NaN.)
%
% Note: this used to use the IFS (International Financial Statistics)
% database, which no longer exists. Exchange rates are now in the ER database.
% Because it requests data for 200+ countries, this takes a few minutes to run.
%
% Special thanks to Ramiro Kossacoff who let me lightly edit his great code to create this example.

% Use ER dataset, and get all of the country codes
ERdictionary = getIMFData('ER');
% The parts of the series_code for ER are
ERdictionary.SeriesCodeFormat
% The INDICATOR we want is 'XDC_USD', Domestic currency per US Dollar
ERdictionary.INDICATOR
% The TYPE_OF_TRANSFORMATION we want is 'EOP_RT', End-of-period (the alternative is PA_RT, Period average)
ERdictionary.TYPE_OF_TRANSFORMATION
% And the countries are
CountryCodes = ERdictionary.COUNTRY.Code;

% Set the starting date to Jan-1920 and the end date to the present
StartDate = datetime(1920,1,1);
EndDate = datetime('today');
% Create Dates which are all of the months from StartDate to EndDate
Dates = (StartDate:calmonths(1):EndDate)';
% Now, create matrix in which to store the results
MatDataXR = nan(length(Dates), length(CountryCodes));
% Loop over the countries
for ii=1:length(CountryCodes)
    fprintf('Country %i of %i: %s \n',ii,length(CountryCodes),CountryCodes(ii))
    % Get the USD exchange rate (end-of-period, monthly)
    aux_r = getIMFData('ER', [char(CountryCodes(ii)),'.XDC_USD.EOP_RT.M'], char(string(StartDate,'yyyy-MM-dd')), char(string(EndDate,'yyyy-MM-dd')));
    % Store just the numbers for which we have dates, notice that ii is that the columns of MatDataXR indexes the country
    [~,loc] = ismember(aux_r.Dates,Dates);
    MatDataXR(loc,ii) = aux_r.Data;
end
% Convert the result, which is currently a matrix, into a timetable
tableXR = array2timetable(MatDataXR, 'RowTimes', Dates, 'VariableNames', CountryCodes);

% Let's take a look at the resulting table (the last few months)
tail(tableXR)

