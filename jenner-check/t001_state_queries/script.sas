/*Course name STAT 5200
Name: Susannah Craig
#1A SAS Program PROC SQL*/

/* state.txt is not read here: a 12-row sample of its rows is inline below */
data state;
	infile datalines dlm='|';
	input Var1 :$2. Var2 :$20. Var3 :$1. Var4-Var15;
	datalines;
01|Alabama|e|6|112|-27|3893888|77|35.600|60.035|4801|346|5894|26.12|1127
02|Alaska|w|9|100|-80|401851|1|0.400|64.344|6410|858|10193|6.28|386
04|Arizona|w|8|127|-40|2718215|24|53.300|83.832|7614|257|7041|14.49|1360
05|Arkansas|w|7|120|-29|2286435|44|46.900|51.589|3743|323|5614|25.09|629
06|California|w|9|134|-45|23667902|151|33.100|91.295|7592|241|8295|20.30|26387
12|Florida|e|5|109|-2|9746324|180|38.400|84.261|8048|225|7270|12.61|4650
15|Hawaii|w|9|100|14|964691|150|48.300|86.514|6543|221|7740|7.93|639
17|Illinois|e|3|117|-35|11426518|205|83.300|83.298|4906|301|8066|25.81|1535
22|Louisiana|w|7|114|-16|4205900|95|33.400|68.649|5042|710|6430|14.40|1484
39|Ohio|e|3|113|-39|10797630|263|61.300|73.333|5385|334|7285|30.12|3365
41|Oregon|w|9|119|-54|2633105|27|29.900|67.918|7019|299|7557|19.50|181
48|Texas|w|7|120|-23|14229191|54|82.000|79.646|5826|545|7205|17.89|8229
;
run;

data state;
	set state;
	label
	Var1="State Code"
	Var2="State Name"
	Var3="East or West of Mississippi River"
	Var4="Census Bureau District Code"
	Var5="Highest Recorded Temp"
	Var6="Lowest Recorded Temp"
	Var7="1980 population"
	Var8="Population per Square Mile"
	Var9="% Land Devoted to Agriculture"
	Var10="% Urban Population"
	Var11="Crimes per 100,000"
	Var12="BTU's Used per Capita"
	Var13="Per Capita Income"
	Var14="% Labor force in Manufacturing"
	Var15="Per Capita Military Contracts"
;
Run;

Proc SQL;
create table popgt5 as
select *
from state
where Var7>=5000000;
quit; 

/*Course name STAT 5200
Name: Susannah Craig
#1B SAS Program PROC SQL*/

Proc SQL;
create table state_1b as
select 	*,
		(Var10*Var7)/100 as UrbanPop,
		(Var5-Var6) as TempRange
from state
;
quit; 

/*Course name STAT 5200
Name: Susannah Craig
#1C SAS Program PROC SQL*/

Proc SQL;
create table state_1c as
select 	Var2, 
		Var5, 
		Var6,
		(Var5-Var6) as TempRange
from state
order by Var2, Var5, Var6, TempRange desc;
quit; 

/*Course name STAT 5200
Name: Susannah Craig
#1D SAS Program PROC SQL*/

Proc SQL;
title 'Observations with 1980 population larger than 5 million';
create view popgt5view as
select *
from state
where Var7>=5000000;
select * from popgt5view;

/*Course name STAT 5200
Name: Susannah Craig
#1E SAS Program PROC SQL*/

Proc sql;
   describe view popgt5view;
