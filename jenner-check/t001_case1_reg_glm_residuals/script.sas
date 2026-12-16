data mod1;
	input year y x;
	datalines;
1962 51.1 560.3
1963 52.3 590.5
1964 53.6 632.4
1965 49.6 684.9
1966 56.8 749.9
1967 70.1 793.9
1968 80.5 865
1969 81.2 931.4
1970 80.3 992.7
1971 77.7 1077.6
1972 78.3 1185.9
1973 74.5 1326.4
1974 77.8 1434.2
1975 85.6 1549.2
1976 89.4 1718
1977 97.5 1918.3
1978 105.2 2163.9
1979 117.7 2417.8
1980 135.9 2633.1
1981 162.1 2937.7
;

proc reg data=mod1;
	model y=x;
	
proc glm data=mod1;
	model y=x;
	output out=resx r=residuals;

proc print data=resx;
run;

proc sort data=resx;
	by descending residuals;

proc print data=resx;
run;
	



	