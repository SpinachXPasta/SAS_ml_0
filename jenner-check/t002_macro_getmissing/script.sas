data full;
	infile datalines dlm='|' dsd truncover;
	input PassengerId Survived Pclass Name :$60. Sex :$6. Age SibSp Parch Fare Cabin :$8. Embarked :$1.;
datalines;
1|0|3|Braund, Mr. Owen Harris|male|22|1|0|7.25||S
2|1|1|Cumings, Mrs. John Bradley (Florence Briggs Thayer)|female|38|1|0|71.28|C85|C
3|1|3|Heikkinen, Miss. Laina|female|26|0|0|7.92||S
4|1|1|Futrelle, Mrs. Jacques Heath (Lily May Peel)|female|35|1|0|53.1|C123|S
5|0|3|Allen, Mr. William Henry|male|35|0|0|8.05||S
6|0|3|Moran, Mr. James|male|.|0|0|8.46||Q
7|0|1|McCarthy, Mr. Timothy J|male|54|0|0|51.86|E46|S
8|0|3|Palsson, Master. Gosta Leonard|male|2|3|1|21.08||S
9|1|3|Johnson, Mrs. Oscar W (Elisabeth Vilhelmina Berg)|female|27|0|2|11.13||S
10|1|2|Nasser, Mrs. Nicholas (Adele Achem)|female|14|1|0|30.07||C
11|1|3|Sandstrom, Miss. Marguerite Rut|female|4|1|1|16.7|G6|S
12|1|1|Bonnell, Miss. Elizabeth|female|58|0|0|26.55|C103|S
13|0|3|Saundercock, Mr. William Henry|male|20|0|0|8.05||S
14|0|3|Andersson, Mr. Anders Johan|male|39|1|5|31.28||S
15|0|2|Rev. Placeholder, Rev. Samuel|male|45|0|0|13|D33|S
16|1|2|Hewlett, Mrs. (Mary D Kingcome)|female|55|0|0|16||
17|0|3|Rice, Master. Eugene|male|2|4|1|29.12||Q
18|1|2|Williams, Mr. Charles Eugene|male|.|0|0|13||S
19|0|1|Minahan, Dr. William Edward|male|44|2|0|90|C78|Q
20|1|3|Masselmani, Mrs. Fatima|female|.|0|0|||C
21|0|2|Fynney, Mr. Joseph J|male|35|0|0|26||S
22|1|2|Beesley, Mr. Lawrence|male|34|0|0|13|D56|S
23|1|3|McGowan, Miss. Anna|female|15|0|0|8.03||Q
24|1|1|Sloper, Mr. William Thompson|male|28|0|0|35.5|A6|S
25|0|3|Palsson, Miss. Torborg Danira|female|8|3|1|21.08||S
26|1|3|Asplund, Mrs. Carl Oscar (Selma Augusta Emilia Johansson)|female|38|1|5|31.39||S
27|0|3|Emir, Mr. Farred Chehab|male|.|0|0|7.22||C
28|0|1|Fortune, Mr. Charles Alexander|male|19|3|2|263|C23|S
29|1|3|O'Dwyer, Miss. Ellen|female|.|0|0|7.88||Q
30|0|3|Todoroff, Mr. Lalio|male|.|0|0|7.9||S
;
run;

%macro getMissing(df=);

data missing;
		set &df;
			numMissing = 0;
			array cols1 _numeric_;
			do over cols1;
				numMissing = numMissing + cmiss(cols1);;
			end;
		
			array cols2 _character_;
			do over cols2;
				numMissing = numMissing + cmiss(cols2);;
			end;
	run;
	
	proc sql;
	title 'Rows with missing values'; 
	select * from missing where numMissing > 0;
	quit;

%mend getMissing;

data sub_full; set full; drop Cabin Age Survived; run;
%getMissing(df = sub_full);
