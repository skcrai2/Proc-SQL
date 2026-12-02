/*Course name STAT 5200
Name: Susannah Craig
#2A SAS Program PROC SQL*/

data left;
   input LeftSubj Height Weight;
   datalines;
001 68 155
002 75 220
003 65 99
005 79 266
006 70 190
009 61 122
;

data right;
   input RightSubj Salary;
   datalines;
001 46000
003 67900
004 28200
005 98202
006 88000
007 57200
;

Proc sql;
select * 
from left inner join right
on left.LeftSubj=right.RightSubj;
quit;

/*Course name STAT 5200
Name: Susannah Craig
#2B SAS Program PROC SQL*/

Proc sql;
select * 
from left full join right
on left.LeftSubj=right.RightSubj;
quit;

/*Course name STAT 5200
Name: Susannah Craig
#2C SAS Program PROC SQL*/

Proc sql;
select * 
from left left join right
on left.LeftSubj=right.RightSubj;
quit;
