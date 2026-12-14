*=======================================;
*Ex.6.1 - p.268;
*---------------------------------------;
DATA OWED;
INPUT ID $3. AMOUNTOWED DOLLAR9.;
DATALINES;
001 $3,209
002 $29
002 $34.95
003 2,012
003 312.45
003 34.23
004 2,312
004 $3.92
005 .98
;

proc transpose data=owed out=expanded prefix=amt;
by id;
var amountowed;
run;

data summarize;
set expanded;
total=sum(of amt:);
*total=amt1+amt2+amt3;
format total dollar9.2;
drop _name_;
run;
*---------------------------------------;


