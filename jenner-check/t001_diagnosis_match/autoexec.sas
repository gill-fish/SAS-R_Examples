/* cap input rows for the captured run */
options obs=100;

/* environment setup: library, helper macro and format the script expects from the author's session */
libname scd '.';

%macro _count(list);
  %sysfunc(countw(&list))
%mend _count;

proc format;
  value age low-<18='0-17' 18-high='18+';
run;

data scd.cardiomyopathy;
  input patient_id cardiomyopathy cardiomyopathy_d :date9.;
  format cardiomyopathy_d date9.;
  datalines;
3 1 05SEP2020
6 1 20JAN2020
9 1 10JUN2019
;
run;

data scd.chronic_kidney_disease;
  input patient_id chronic_kidney_disease chronic_kidney_disease_d :date9.;
  format chronic_kidney_disease_d date9.;
  datalines;
2 1 05SEP2020
5 1 20JAN2020
8 1 10JUN2019
;
run;

data scd.dysrhythmia;
  input patient_id dysrhythmia dysrhythmia_d :date9.;
  format dysrhythmia_d date9.;
  datalines;
1 1 05SEP2020
4 1 20JAN2020
7 1 10JUN2019
10 1 15MAR2019
;
run;

data scd.heart_failure;
  input patient_id heart_failure heart_failure_d :date9.;
  format heart_failure_d date9.;
  datalines;
3 1 20JAN2020
6 1 10JUN2019
9 1 15MAR2019
;
run;

data scd.hematuria;
  input patient_id hematuria hematuria_d :date9.;
  format hematuria_d date9.;
  datalines;
2 1 20JAN2020
5 1 10JUN2019
8 1 15MAR2019
;
run;

data scd.hemodialysis;
  input patient_id hemodialysis hemodialysis_d :date9.;
  format hemodialysis_d date9.;
  datalines;
1 1 20JAN2020
4 1 10JUN2019
7 1 15MAR2019
10 1 05SEP2020
;
run;

data scd.long_qt;
  input patient_id long_qt long_qt_d :date9.;
  format long_qt_d date9.;
  datalines;
3 1 10JUN2019
6 1 15MAR2019
9 1 05SEP2020
;
run;

data scd.proteinuria;
  input patient_id proteinuria proteinuria_d :date9.;
  format proteinuria_d date9.;
  datalines;
2 1 10JUN2019
5 1 15MAR2019
8 1 05SEP2020
;
run;

data scd.pulmonary_fibrosis;
  input patient_id pulmonary_fibrosis pulmonary_fibrosis_d :date9.;
  format pulmonary_fibrosis_d date9.;
  datalines;
1 1 10JUN2019
4 1 15MAR2019
7 1 05SEP2020
10 1 20JAN2020
;
run;

data scd.pulmonary_hypertension;
  input patient_id pulmonary_hypertension pulmonary_hypertension_d :date9.;
  format pulmonary_hypertension_d date9.;
  datalines;
3 1 15MAR2019
6 1 05SEP2020
9 1 20JAN2020
;
run;

data scd.kids19;
  input patient_id sex $ race $ age last19_d :date9. last20_d :date9.;
  format last19_d last20_d date9.;
  datalines;
2 M Asian 30 31DEC2019 31DEC2020
3 F White 45 31DEC2019 31DEC2020
4 M Black 17 31DEC2019 31DEC2020
6 M White 14 31DEC2019 31DEC2020
8 M Asian 45 31DEC2019 31DEC2020
9 F White 17 31DEC2019 31DEC2020
10 M Black 8 31DEC2019 31DEC2020
;
run;

data scd.kids20;
  input patient_id sex $ race $ age last19_d :date9. last20_d :date9.;
  format last19_d last20_d date9.;
  datalines;
2 M Asian 30 31DEC2019 31DEC2020
3 F White 45 31DEC2019 31DEC2020
4 M Black 17 31DEC2019 31DEC2020
6 M White 14 31DEC2019 31DEC2020
8 M Asian 45 31DEC2019 31DEC2020
9 F White 17 31DEC2019 31DEC2020
10 M Black 8 31DEC2019 31DEC2020
;
run;

data scd.adults19;
  input patient_id sex $ race $ age last19_d :date9. last20_d :date9.;
  format last19_d last20_d date9.;
  datalines;
1 F Black 14 31DEC2019 31DEC2020
2 M Asian 30 31DEC2019 31DEC2020
4 M Black 17 31DEC2019 31DEC2020
6 M White 14 31DEC2019 31DEC2020
7 F Black 30 31DEC2019 31DEC2020
8 M Asian 45 31DEC2019 31DEC2020
10 M Black 8 31DEC2019 31DEC2020
;
run;

data scd.adults20;
  input patient_id sex $ race $ age last19_d :date9. last20_d :date9.;
  format last19_d last20_d date9.;
  datalines;
1 F Black 14 31DEC2019 31DEC2020
2 M Asian 30 31DEC2019 31DEC2020
4 M Black 17 31DEC2019 31DEC2020
6 M White 14 31DEC2019 31DEC2020
7 F Black 30 31DEC2019 31DEC2020
8 M Asian 45 31DEC2019 31DEC2020
10 M Black 8 31DEC2019 31DEC2020
;
run;

data scd.transition19;
  input patient_id sex $ race $ age last19_d :date9. last20_d :date9.;
  format last19_d last20_d date9.;
  datalines;
2 M Asian 30 31DEC2019 31DEC2020
4 M Black 17 31DEC2019 31DEC2020
5 F Asian 8 31DEC2019 31DEC2020
6 M White 14 31DEC2019 31DEC2020
8 M Asian 45 31DEC2019 31DEC2020
10 M Black 8 31DEC2019 31DEC2020
;
run;

data scd.transition20;
  input patient_id sex $ race $ age last19_d :date9. last20_d :date9.;
  format last19_d last20_d date9.;
  datalines;
2 M Asian 30 31DEC2019 31DEC2020
4 M Black 17 31DEC2019 31DEC2020
5 F Asian 8 31DEC2019 31DEC2020
6 M White 14 31DEC2019 31DEC2020
8 M Asian 45 31DEC2019 31DEC2020
10 M Black 8 31DEC2019 31DEC2020
;
run;
