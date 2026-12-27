/* Simulated rows with the variable names used in Doritos_Scanner_Data_Analysis.sas */
data merge_final2;
  call streaminit(2024);
  length final_brand $ 50;
  do i = 1 to 80;
    if mod(i,2) = 0 then final_brand = 'DORITOS'; else final_brand = 'TOSTITOS';
    Feature = (rand('uniform') < 0.4);
    D  = (rand('uniform') < 0.3);
    PR = (rand('uniform') < 0.3);
    PPU = 0.2 + 0.02*rand('uniform') + 0.01*(final_brand = 'DORITOS') + 0.01*rand('normal');
    F_pr = Feature*PR;
    Price_sq = PPU*PPU;
    output;
  end;
  drop i;
run;

/* As in the script (line 801-803): the flag name is spelled 'DOSTITOS' */
data as_written;
  set merge_final2;
  if final_brand in ('TOSTITOS','DORITOS');
  if final_brand = 'DOSTITOS' then a = 1; else a = 0;
run;

title 'a as written';
proc freq data=as_written;
  tables final_brand*a / nopercent norow nocol;
run;

proc logistic data=as_written;
  model a(desc) = Feature D PR PPU F_pr Price_sq;
run;

/* With the brand spelled DORITOS */
data fixed;
  set merge_final2;
  if final_brand in ('TOSTITOS','DORITOS');
  if final_brand = 'DORITOS' then a = 1; else a = 0;
run;

title 'a with DORITOS';
proc freq data=fixed;
  tables final_brand*a / nopercent norow nocol;
run;

proc logistic data=fixed;
  model a(desc) = Feature D PR PPU F_pr Price_sq;
run;
