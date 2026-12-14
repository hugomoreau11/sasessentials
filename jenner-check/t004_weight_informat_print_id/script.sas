*=======================================;
*HonE - p.210;
*---------------------------------------;

data weight;
	informat mdate mmddyy10.;
	format mdate date9.;
	input mdate rat_id $ wt_grams trt$ pinkeye $;
	datalines;
02/03/2009 001 093 A Y
02/04/2009 002 087 B N
02/04/2009 003 103 A Y
02/07/2009 005 099 A Y
02/08/2009 006 096 B N
02/11/2009 008 091 B Y
;
run;

proc print data=weight;
	id rat_id;
run;
*---------------------------------------;


