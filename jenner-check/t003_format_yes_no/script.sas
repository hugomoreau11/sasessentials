*=======================================;
*Ex. 4.4 - p.190;
*---------------------------------------;

proc format;
	value fmtYN 0='No' 1='Yes';

data questions;
	INPUT Q1 Q2 Q3 Q4 Q5;
	DATALINES;
1 0 1 1 0
0 1 1 1 0
0 0 0 1 1
1 1 1 1 1 
1 1 1 0 1
;

proc print;
	format Q: fmtYN.;
run;

*---------------------------------------;


