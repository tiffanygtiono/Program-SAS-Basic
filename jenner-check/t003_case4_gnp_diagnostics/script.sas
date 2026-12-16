data case4;
	input GNP Invest CPI Interest;
	datalines;
621.7 109.9 39.7 5.18
577.9 98.6 41.8 7.0
626.0 111.8 45.5 6.28
624.0 111.2 46.3 6.53
677.0 116.5 51.2 4.8
706.8 140.0 51.7 8.16
695.1 129.6 55.8 6.91
741.7 138.2 57.7 4.84
778.8 146.3 59.9 3.52
752.1 153.5 62.9 7.52
815.7 167.8 65.0 4.83
835.9 167.7 68.8 5.52
809.8 165.1 69.8 7.43
862.9 185.2 71.0 5.34
887.3 190.9 74.7 5.75
899.0 187.8 77.7 6.36
921.6 198.0 80.6 5.03
925.7 197.5 81.9 6.68
968.6 206.4 86.4 4.91
958.5 206.7 88.2 5.43
996.1 216.6 90.2 5.47
998.5 216.1 93.5 5.5
1031.0 232.0 95.1 6.24
1059.8 239.7 97.7 5.78
;

proc print data=Case4;

proc reg data=Case4;
	model GNP=Invest CPI Interest/ collinoint VIF TOL SPEC ACOV DW;

proc reg data=Case4;
	model GNP=Invest;

proc reg data=Case4;
	model GNP=CPI;

proc reg data=Case4;
	model GNP=Interest;

run;