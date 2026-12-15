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

/*
	Ordinamento dei dati per Amt_Import e amt_export
	Filtro per i geo_code = IT
*/
PROC SORT DATA=libxls.sheet1 out=sheet_ordinato;
	BY descending Amt_Import descending amt_export;
	where geo_code="IT";
RUN;

/*
	Stampa le righe ordinate
*/
proc print data=work.sheet_ordinato(obs=20);
run;

/*
Rimozione delle righe duplicate
*/
proc sort data=libxls.sheet1  out=test_clean 
          noduprecs 
          dupout=test_dups;
    by _all_;
run;

/*
	Stampa le righe duplicate
*/
proc print data=test_dups   (obs=20);
run;

/*
Rimozione delle chiavi duplicate per la variabile geo_code
*/
proc sort data=libxls.sheet1  out=test_clean 
          dupout=test_dups
          nodupkey;
    by geo_code;
run;

proc print data=test_clean(obs=10);
title "Dati senza chiavi duplicate";
run;
