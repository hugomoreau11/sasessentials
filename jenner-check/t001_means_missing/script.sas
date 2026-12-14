*=======================================;
*HonE - p.45;
*---------------------------------------;

title "SAS Essentials - HoE - p.45";

data example;
	input age @@;
	datalines;
10 10 10 .
;
run;

proc means data=example;
	var age;
run;
*---------------------------------------;


