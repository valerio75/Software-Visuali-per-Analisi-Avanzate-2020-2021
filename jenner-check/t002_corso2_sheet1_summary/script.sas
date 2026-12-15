/* Mock of the eu_sport_trade.xlsx sheet1 (libxls.sheet1), 20 rows */
libname libxls ".";
data libxls.sheet1;
  input geo_code $ Country : $12. year Sport_Product : $14. Amt_Import Amt_Export;
  datalines;
IT Italy 2014 Skis 1200 3400
IT Italy 2015 Skis 1350 3600
IT Italy 2015 Bicycles 5200 8100
IT Italy 2015 Footwear 4100 9800
IT Italy 2016 Bicycles 5600 8700
IT Italy 2016 Footwear 4300 10100
DE Germany 2014 Skis 2200 1900
DE Germany 2015 Skis 2400 2100
DE Germany 2015 Bicycles 9100 7600
DE Germany 2016 Bicycles 9500 7900
FR France 2014 Skis 3100 2800
FR France 2015 Skis 3300 2950
FR France 2015 Bicycles 6200 4100
FR France 2016 Footwear 3900 2600
ES Spain 2014 Footwear 2100 3300
ES Spain 2015 Footwear 2250 3450
ES Spain 2015 Bicycles 1800 2100
ES Spain 2016 Bicycles 1900 2300
IT Italy 2015 Skis 1350 3600
DE Germany 2015 Skis 2400 2100
;
run;

OPTIONS VALIDVARNAME=V7;

proc contents data=libxls.sheet1;
run;

*Stampa tutte le righe;
proc print data=libxls.sheet1;
where geo_code = "IT";
run;

*Stampa le prime 10 righe;
proc print data=libxls.sheet1(obs=10);
run;

*Stampa solo sex, age e birthdat delle prime 10 righe;
proc print data=libxls.sheet1(obs=10);
var Country year;
run;

*Proc Means;
proc means data=libxls.sheet1;
var Amt_Import Amt_Export;
run;

*Proc Univariate;
proc univariate data=libxls.sheet1;
var Amt_Import Amt_Export;
run;

*Proc Freq;
proc freq data=libxls.sheet1;
tables Country year;
run;


