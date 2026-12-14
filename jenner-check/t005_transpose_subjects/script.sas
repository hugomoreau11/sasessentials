*=======================================;
*HonE - p.240;
*---------------------------------------;

data subjects;
	input sub1 $ sub2 $ sub3 $ sub4 $;
	datalines;
12 21 13 14
13 21 13 46
21 42 67 89
12 56 88 22
m f f m
;
title "Original data";
proc print data=subjects;
run;

proc transpose data=subjects out=transposed prefix=info;
	var sub1 sub2 sub3 sub4;
run;

title "Transposed";
proc print data=transposed;
run;

data transposed_renamed;
	set transposed;
	rename _name_=subject info1=t1 info2=t2 info3=t3 info4=t4 info5=gender;
run;

title "Transposed and renamed";
proc print data=transposed_renamed;
run;

data transposed_renamed_type_changed;
	set transposed;
	subject = _name_;
	t1 = input(info1, 5.); 
	t2 = input(info2, 5.); 
	t3 = input(info3, 5.); 
	t4 = input(info4, 5.); 
	gender = input(info5, $1.); 
	drop _name_ info1 info2 info3 info4 info5;
run;

title "Transposed, renamed and changed type";
proc print data=transposed_renamed_type_changed;
var subject t1 t2 t3 t4 gender;
run;
title;

*---------------------------------------;


