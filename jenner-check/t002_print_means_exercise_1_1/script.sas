*=======================================;
*Ex. 1.1;
*---------------------------------------;
title "SAS Essentials - Exercise 1.1";

data temp;
	input id sex $ age wt;
	datalines;
1 m 25 75
2 f 24 65
3 m 23 45
;
run;

proc print data=temp;
run;

proc means;
run;
*---------------------------------------;


