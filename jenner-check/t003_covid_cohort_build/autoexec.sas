/* cap input rows for the captured run */
options obs=100;

/* environment setup: small stand-ins for the TriNetX extracts the script reads from the author's `peter` library (30 synthetic patients, same column names) */
libname peter '.';

data peter.diagn;
  length patient_num $5 dx_code $8 dx_name $30 dx_date_shifted $10;
  infile datalines dlm='|' dsd truncover;
  input patient_num dx_code dx_date_shifted;
  dx_name = 'diagnosis';
  dx_date = input(dx_date_shifted, yymmdd10.);
  format dx_date date9.;
  datalines;
P001|U07.1|2021-01-13
P001|U07.1|2021-10-13
P002|U07.1|2021-01-16
P002|U07.1|2021-10-18
P003|U07.1|2021-01-19
P003|U07.1|2021-06-08
P004|U07.1|2021-01-22
P004|U07.1|2021-10-28
P004|I10|2021-01-22
P005|U07.1|2021-01-25
P005|U07.1|2021-11-02
P006|U07.1|2021-01-28
P006|U07.1|2021-06-26
P007|U07.1|2021-01-31
P007|U07.1|2021-11-12
P008|U07.1|2021-02-03
P008|U07.1|2021-11-17
P008|I10|2021-02-03
P009|U07.1|2021-02-06
P009|U07.1|2021-07-14
P010|U07.1|2021-02-09
P010|U07.1|2021-11-27
P011|U07.1|2021-02-12
P011|U07.1|2021-12-02
P012|U07.1|2021-02-15
P012|U07.1|2021-08-01
P012|I10|2021-02-15
P013|U07.1|2021-02-18
P013|U07.1|2021-12-12
P014|U07.1|2021-02-21
P014|U07.1|2021-12-17
P015|U07.1|2021-02-24
P015|U07.1|2021-08-19
P016|U07.1|2021-02-27
P016|U07.1|2021-12-27
P016|I10|2021-02-27
P017|U07.1|2021-03-02
P017|U07.1|2022-01-01
P018|U07.1|2021-03-05
P018|U07.1|2021-09-06
P019|U07.1|2021-03-08
P019|U07.1|2022-03-04
P020|U07.1|2021-03-11
P020|U07.1|2022-03-10
P020|I10|2021-03-11
P021|U07.1|2021-03-14
P021|U07.1|2022-03-16
P022|U07.1|2021-03-17
P022|U07.1|2022-03-22
P023|U07.1|2021-03-20
P023|U07.1|2022-03-28
P024|U07.1|2021-03-23
P024|U07.1|2022-04-03
P024|I10|2021-03-23
P025|U07.1|2021-03-26
P025|U07.1|2022-04-09
P026|U07.1|2021-03-29
P026|U07.1|2022-04-15
P027|U07.1|2021-04-01
P027|U07.1|2022-04-21
P028|U07.1|2021-04-04
P028|U07.1|2022-04-27
P028|I10|2021-04-04
P029|U07.1|2021-04-07
P029|U07.1|2022-05-03
P030|U07.1|2021-04-10
P030|U07.1|2022-05-09
;
run;

data peter.immun;
  length patient_num $5 immune_date_shifted $10 immunization_name $40 imm_product $40 mfg_title $20 immnztn_status_c $12;
  infile datalines dlm='|' dsd truncover;
  input patient_num immune_date_shifted immunization_name imm_product mfg_title immnztn_status_c;
  datalines;
P001|2021-03-03|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P001|2021-03-24|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P002|2021-03-05|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P002|2021-03-26|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P003|2021-03-07|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Moderna) vaccine|NA|Completed
P003|2021-03-28|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Moderna) vaccine|NA|Completed
P004|2021-03-09|COVID-19 VACCINE|Pfizer-BioNTech COVID-19 Vacc|PFIZER|Completed
P004|2021-03-30|COVID-19 VACCINE|Pfizer-BioNTech COVID-19 Vacc|PFIZER|Completed
P005|2021-03-11|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P005|2021-04-01|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P006|2021-03-13|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P006|2021-04-03|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P007|2021-03-15|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Moderna) vaccine|NA|Completed
P007|2021-04-05|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Moderna) vaccine|NA|Completed
P008|2021-03-17|COVID-19 VACCINE|Pfizer-BioNTech COVID-19 Vacc|PFIZER|Completed
P008|2021-04-07|COVID-19 VACCINE|Pfizer-BioNTech COVID-19 Vacc|PFIZER|Completed
P009|2021-03-19|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P009|2021-04-09|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P010|2021-03-21|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P010|2021-04-11|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P011|2021-03-23|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Moderna) vaccine|NA|Completed
P011|2021-04-13|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Moderna) vaccine|NA|Completed
P012|2021-03-25|COVID-19 VACCINE|Pfizer-BioNTech COVID-19 Vacc|PFIZER|Completed
P012|2021-04-15|COVID-19 VACCINE|Pfizer-BioNTech COVID-19 Vacc|PFIZER|Completed
P013|2021-03-27|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P013|2021-04-17|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P014|2021-03-29|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P014|2021-04-19|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P015|2021-03-31|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Moderna) vaccine|NA|Completed
P015|2021-04-21|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Moderna) vaccine|NA|Completed
P016|2021-04-02|COVID-19 VACCINE|Pfizer-BioNTech COVID-19 Vacc|PFIZER|Completed
P016|2021-04-23|COVID-19 VACCINE|Pfizer-BioNTech COVID-19 Vacc|PFIZER|Completed
P017|2021-04-04|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P017|2021-04-25|COVID-19 VACCINE|Modernna COVID-19 Vaccine|MODERNA US, INC.|Completed
P018|2021-04-06|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P018|2021-04-27|COVID-19 VACCINE|COVID-19 mRNA LNP-S PF (Pfizer) vaccine|NA|Completed
P019|2021-10-20|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P020|2021-10-21|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P021|2021-10-22|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P022|2021-10-23|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P023|2021-10-24|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P024|2021-10-25|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P025|2021-10-26|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P026|2021-10-27|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P027|2021-10-28|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P028|2021-10-29|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P029|2021-10-30|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
P030|2021-10-31|INFLUENZA VACCINE, QUADRIVALENT|NA|NA|Completed
;
run;

data peter.lifestyle;
  length patient_num $5 tobacco_user_c 8 tobacco_user_name $10;
  infile datalines dlm='|' dsd truncover;
  input patient_num tobacco_user_c tobacco_user_name;
  datalines;
P001|1|Current
P002|2|Former
P003|3|NA
P004|0|Never
P005|1|Current
P006|2|Former
P007|4|Passive
P008|0|Never
P009|1|Current
P010|2|Former
P011|3|NA
P012|0|Never
P013|1|Current
P014|4|Passive
P015|3|NA
P016|0|Never
P017|1|Current
P018|2|Former
P019|3|NA
P020|0|Never
P021|4|Passive
P022|2|Former
P023|3|NA
P024|0|Never
P025|1|Current
P026|2|Former
P027|3|NA
P028|4|Passive
P029|1|Current
P030|2|Former
;
run;

data peter.avg_vitals;
  length patient_num $5 meanBMI 8;
  infile datalines dlm='|' dsd truncover;
  input patient_num meanBMI;
  datalines;
P001|27.3
P002|34.3
P003|23.3
P004|30.3
P005|37.3
P006|26.3
P007|33.3
P008|22.3
P009|29.3
P010|36.3
P011|25.3
P012|32.3
P013|21.3
P014|28.3
P015|35.3
P016|24.3
P017|31.3
P018|20.3
P019|27.3
P020|34.3
P021|23.3
P022|30.3
P023|37.3
P024|26.3
P025|33.3
P026|22.3
P027|29.3
P028|36.3
P029|25.3
P030|32.3
;
run;

data peter.demog3;
  length patient_num $5 birth_date_shifted $10 death_d $10 race $30 sex $6;
  infile datalines dlm='|' dsd truncover;
  input patient_num birth_date_shifted death_d race sex;
  datalines;
P001|1950-10-28||White|Male
P002|1951-08-24||Black or African American|Female
P003|1952-06-19||Other|Male
P004|1953-04-15||Multiracial|Female
P005|1954-02-09||Asian|Male
P006|1954-12-06|2022-06-01|White|Female
P007|1955-10-02||Black or African American|Male
P008|1956-07-28||Other|Female
P009|1957-05-24||Multiracial|Male
P010|1958-03-20||Asian|Female
P011|1959-01-14||White|Male
P012|1959-11-10|2022-06-01|Black or African American|Female
P013|1960-09-05||Other|Male
P014|1961-07-02||Multiracial|Female
P015|1962-04-28||Asian|Male
P016|1963-02-22||White|Female
P017|1963-12-19||Black or African American|Male
P018|1964-10-14|2022-06-01|Other|Female
P019|1965-08-10||Multiracial|Male
P020|1966-06-06||Asian|Female
P021|1967-04-02||White|Male
P022|1968-01-27||Black or African American|Female
P023|1968-11-22||Other|Male
P024|1969-09-18|2022-06-01|Multiracial|Female
P025|1970-07-15||Asian|Male
P026|1971-05-11||White|Female
P027|1972-03-06||Black or African American|Male
P028|1972-12-31||Other|Female
P029|1973-10-27||Multiracial|Male
P030|1974-08-23|2022-06-01|Asian|Female
;
run;
