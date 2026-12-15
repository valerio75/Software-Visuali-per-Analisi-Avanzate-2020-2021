/* Mock of libcorso.class_birthdate (EPG1V2 course data), 19 rows */
libname libcorso ".";
data libcorso.class_birthdate;
  input Name $ Sex $ Age Height Weight Birthdate : date9.;
  format Birthdate date9.;
  datalines;
Alfred M 14 69.0 112.5 05MAR2006
Alice F 13 56.5 84.0 12JUL2007
Barbara F 13 65.3 98.0 30JAN2007
Carol F 14 62.8 102.5 18NOV2005
Henry M 14 63.5 102.5 02APR2006
James M 12 57.3 83.0 21SEP2008
Jane F 12 59.8 84.5 09DEC2008
Janet F 15 62.5 112.5 14FEB2005
Jeffrey M 13 62.5 84.0 25JUN2007
John M 12 59.0 99.5 03AUG2008
Joyce F 11 51.3 50.5 17OCT2009
Judy F 14 64.3 90.0 28MAY2006
Louise F 12 56.3 77.0 11JAN2008
Mary F 15 66.5 112.0 07SEP2005
Philip M 16 72.0 150.0 19MAR2004
Robert M 12 64.8 128.0 23JUL2008
Ronald M 15 67.0 133.0 01DEC2005
Thomas M 11 57.5 85.0 30APR2009
William M 15 66.5 112.0 16AUG2005
;
run;

proc contents data=libcorso.class_birthdate;
run;

*Stampa tutte le righe;
proc print data=libcorso.class_birthdate;
run;

*Stampa le prime 10 righe;
proc print data=libcorso.class_birthdate(obs=10);
run;

*Stampa solo sex, age e birthdat delle prime 10 righe;
proc print data=libcorso.class_birthdate(obs=10);
var sex age Birthdate;
run;

*Proc Means;
proc means data=libcorso.class_birthdate;
var height weight;
run;

*Proc Univariate;
proc univariate data=libcorso.class_birthdate;
var height weight;
run;

*Proc Freq;
proc freq data=libcorso.class_birthdate;
tables sex height weight;
run;
