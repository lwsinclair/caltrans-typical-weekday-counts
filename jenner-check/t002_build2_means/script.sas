*******************************************************************;
**  Adapted from Consume/legacy_sas/build2.sas                     ;
**  Proc Means from SAS File for each county                       ;
**  Reads bundled sample rows inline, then runs the original       ;
**  weekday filter and per-county PROC MEANS summaries             ;
*******************************************************************;
DATA count15; INFILE DATALINES missover lrecl=260 pad;
  INPUT ROUTE $ 1-4 ROUTESEQ 5-10 DISTRICTid 12-13
        COUNTY $ 14-16 POSTMILP $ 17-17 PM 18-23
        POSTMILS $ 24-24 LEG $ 25-25 DIR $ 26-26 ident $ 1-26
        ROADTYPE $ 27-27 LOCATION $ 28-28 STATION $ 33-35
        DESCRIP $ 36-65 YEAR 66-67 MONTH 68-69 DATE1 70-71
        @66 date yymmdd6. WEEKDAY $ 72-74 END1AM 75-80
        END1AMC $ 81-81 END2AM 82-87 END2AMC $ 88-88 END3AM 89-94
        END3AMC $ 95-95 END4AM 96-101 END4AMC $ 102-102 END5AM 103-108
        END5AMC $ 109-109 END6AM 110-115 END6AMC $ 116-116 END7AM 117-122
        END7AMC $ 123-123 END8AM 124-129 END8AMC $ 130-130 END9AM 131-136
        END9AMC $ 137-137 END10AM 138-143 END10AMC $ 144-144 END11AM 145-150
        END11AMC $ 151-151 END12NOO 152-157 END12NOC $ 158-158 END1PM 159-164
        END1PMC $ 165-165 END2PM 166-171 END2PMC $ 172-172 END3PM 173-178
        END3PMC $ 179-179 END4PM 180-185 END4PMC $ 186-186 END5PM 187-192
        END5PMC $ 193-193 END6PM 194-199 END6PMC $ 200-200 END7PM 201-206
        END7PMC $ 207-207 END8PM 208-213 END8PMC $ 214-214
        END9PM 215-220 END9PMC $ 221-221 END10PM 222-227 END10PMC $ 228-228
        END11PM 229-234 END11PMC $ 235-235 END12NIG 236-241 END12NIC $ 242-242
        TOTAL24 243-249 TOTAL24C $ 250-250 DAYTOT 251-257 DAYTOTC $ 258-258;
format date date7.;
DATALINES;
0001100001 04SF M  1.00ROSML    229RTE 0001 NR JCT               150424TUE                                            4517A   762A  4887A                                            3506A   310A   294A                                            17280A  17280A
0080100002 04SF M  9.31RASML    734RTE 0080 NR JCT               151123FRI                                            3486A  1855A  3729A                                            4877A  2328A   103A                                            25926A  25926A
0880100003 04SF M 16.90ROSML    221RTE 0880 NR JCT               150504TUE                                            3162A   842A  2990A                                            2867A  4995A  2216A                                            10695A  10695A
0880100004 04SF M 18.38RAWML    081RTE 0880 NR JCT               151010FRI                                            3012A  4779A  1625A                                             619A   425A  1916A                                            42930A  42930A
0024100005 04SM M  9.31RAWML    285RTE 0024 NR JCT               150921THU                                            1382A  3082A  2960A                                            1766A  2237A   634A                                            84840A  84840A
0880100006 04SM M  6.85RBSML    474RTE 0880 NR JCT               150909FRI                                            1849A  2706A   508A                                            1926A   312A  2634A                                            57581A  57581A
0001100007 04SCLM  8.44ROSML    672RTE 0001 NR JCT               150913MON                                            1220A  2219A  1193A                                            2070A  4648A  4465A                                            39438A  39438A
0880100008 04SCLM 23.38RXEML    225RTE 0880 NR JCT               150417MON                                             794A   435A   948A                                            1302A  1360A  3508A                                            83172A  83172A
0001100009 04SCLM 15.39RXEML    995RTE 0001 NR JCT               151028TUE                                             988A  4448A  2235A                                            2836A   963A  2454A                                            61985A  61985A
0280100010 04ALAM  0.13ROSML    520RTE 0280 NR JCT               150328THU                                            4208A  1679A  1302A                                            3113A  1373A  4468A                                            74514A  74514A
0001100011 04ALAM 23.96RXNML    115RTE 0001 NR JCT               150527THU                                            2011A   524A  2023A                                            4697A   695A   751A                                            68699A  68699A
0024100012 04CC M 21.31RBSML    676RTE 0024 NR JCT               150918WED                                            2221A  4372A  3516A                                            1785A  4467A  1697A                                            45857A  45857A
0280100013 04CC M 39.81ROWML    922RTE 0280 NR JCT               151015TUE                                            2080A  1890A   574A                                            2819A   222A  4869A                                            77603A  77603A
0680100014 04SOLM  8.81RANML    235RTE 0680 NR JCT               150302THU                                             630A  4261A  1999A                                            2331A  4026A  1805A                                            75678A  75678A
0080100015 04SOLM 28.93RXSML    804RTE 0080 NR JCT               150926MON                                            1609A   822A   844A                                            3581A  2952A  3519A                                            58883A  58883A
0024100016 04NAPM 29.16RANML    413RTE 0024 NR JCT               151111TUE                                            2086A  1619A  1608A                                            4443A  3725A  1198A                                            60296A  60296A
0080100017 04NAPM 11.14RBNML    454RTE 0080 NR JCT               151004TUE                                            4478A   170A   814A                                            1986A  1412A  3379A                                            68653A  68653A
0280100018 04NAPM  8.55RXNML    169RTE 0280 NR JCT               150901MON                                            2222A  3777A  2386A                                            3515A  4602A  4036A                                            25289A  25289A
0101100019 04SONM  8.71RANML    766RTE 0101 NR JCT               150502TUE                                            4835A  3955A  4169A                                            4400A  1339A   515A                                            71562A  71562A
0001100020 04SONM 34.05RANML    692RTE 0001 NR JCT               150413TUE                                            4716A  2066A  4792A                                            4920A   375A   721A                                            59948A  59948A
0680100021 04MRNM 22.61ROEML    210RTE 0680 NR JCT               151123THU                                            2005A  2225A  3292A                                            1122A  2507A  3795A                                            46441A  46441A
0024100022 04MRNM 37.43RAWML    637RTE 0024 NR JCT               151004TUE                                            4454A  1796A  4194A                                            2222A  1135A  2909A                                            14016A  14016A
0080100023 04MRNM 14.78RBWML    854RTE 0080 NR JCT               151023THU                                            4383A   114A  4593A                                            2502A   898A  1150A                                            39664A  39664A
0001100024 04MRNM 35.59RBEML    289RTE 0001 NR JCT               151007THU                                            1717A  2212A  4190A                                            4052A  2107A   466A                                            17097A  17097A
0280100025 04SJ M 33.17RANML    342RTE 0280 NR JCT               150421THU                                            1373A  3669A  4569A                                            3553A  4644A   129A                                            19663A  19663A
0001100026 04SJ M 37.80RBNML    855RTE 0001 NR JCT               150519FRI                                            1263A  3570A  1094A                                             392A  2575A  3037A                                            10229A  10229A
0101100027 04SJ M  8.40RBNML    363RTE 0101 NR JCT               151028MON                                            1316A  1989A  1381A                                            1500A  3427A   253A                                            28509A  28509A
0880100028 04SJ M 36.98RXSML    274RTE 0880 NR JCT               150426TUE                                            3183A   367A  3905A                                            1872A  1684A  3820A                                            50830A  50830A
0024100029 04SCRM 31.81RBSML    025RTE 0024 NR JCT               151107MON                                            2739A  2332A   618A                                            2336A  2926A  4223A                                            57386A  57386A
0880100030 04SCRM 39.25RONML    119RTE 0880 NR JCT               150506FRI                                            2224A   363A   938A                                            4937A  3609A  2881A                                            46114A  46114A
0280100031 04SCRM 24.25RAWML    922RTE 0280 NR JCT               151007THU                                             413A  3622A    63A                                            4309A  4460A  1664A                                            52739A  52739A
0001100032 04YOLM 37.95ROEML    680RTE 0001 NR JCT               150324THU                                            4204A  2583A  3395A                                            2722A  3346A  2472A                                            77667A  77667A
0080100033 04YOLM  7.67RXSML    631RTE 0080 NR JCT               151010MON                                            4538A    53A  2539A                                            2400A  1771A  3571A                                            81019A  81019A
0680100034 04YOLM 26.19RXWML    453RTE 0680 NR JCT               151107FRI                                            3926A  1440A   744A                                            2374A  4272A  2795A                                            17240A  17240A
0880100035 04LAKM 12.42RBSML    026RTE 0880 NR JCT               150308MON                                             646A  3780A  3445A                                            4765A  1642A  3195A                                            69799A  69799A
0280100036 04LAKM  9.76RANML    798RTE 0280 NR JCT               150908WED                                            4293A  3855A   461A                                            4616A  2091A  1044A                                            64829A  64829A
0024100037 04SBTM 18.59ROWML    628RTE 0024 NR JCT               151117MON                                            4538A  3702A  1353A                                            3938A  3736A  2173A                                            37406A  37406A
0024100038 04SBTM 25.51RXSML    282RTE 0024 NR JCT               150903THU                                            1970A  2275A  2801A                                            2669A  4474A   710A                                            23136A  23136A
;
run;
DATA OUT1IN; SET count15;
 IF END7AM=0 THEN END7AM=.;
 IF END8AM=0 THEN END8AM=.;
 IF END9AM=0 THEN END9AM=.;
 IF END4PM=0 THEN END4PM=.;
 IF END5PM=0 THEN END5PM=.;
 IF END6PM=0 THEN END6PM=.;
 IF TOTAL24=0 THEN TOTAL24=.;
IF LEG='A' OR LEG='B' OR LEG='O' OR LEG='X' THEN DO;
  IF TOTAL24C='A' THEN DO;
     IF WEEKDAY='TUE' OR WEEKDAY='WED' OR WEEKDAY='THU'
     THEN DO; OUTPUT OUT1IN; END;
  END;
END;
********* San Francisco County  **********;
DATA TEMP1; SET OUT1IN;
 IF COUNTY='SF' THEN OUTPUT TEMP1;
 PROC SORT DATA=temp1; BY route pm dir leg descrip;
 PROC MEANS maxdec=0;
 BY route pm dir leg descrip;
 VAR END7AM END8AM END9AM END4PM END5PM END6PM TOTAL24;
 TITLE1 'Statistical Summary';
 TITLE2 '2015 Observed Traffic Counts-State Highways-San Francisco County';
 TITLE3 'Count Days: Tuesdays, Wednesdays and Thursdays';
RUN;
********* San Mateo County  **********;
DATA TEMP1; SET OUT1IN;
 IF COUNTY='SM' THEN OUTPUT TEMP1;
 PROC SORT DATA=temp1; BY route pm dir leg descrip;
 PROC MEANS maxdec=0;
 BY route pm dir leg descrip;
 VAR END7AM END8AM END9AM END4PM END5PM END6PM TOTAL24;
 TITLE1 'Statistical Summary';
 TITLE2 '2015 Observed Traffic Counts-State Highways-San Mateo County';
 TITLE3 'Count Days: Tuesdays, Wednesdays and Thursdays';
RUN;
********* Santa Clara County  **********;
DATA TEMP1; SET OUT1IN;
 IF COUNTY='SCL' THEN OUTPUT TEMP1;
 PROC SORT DATA=temp1; BY route pm dir leg descrip;
 PROC MEANS maxdec=0;
 BY route pm dir leg descrip;
 VAR END7AM END8AM END9AM END4PM END5PM END6PM TOTAL24;
 TITLE1 'Statistical Summary';
 TITLE2 '2015 Observed Traffic Counts-State Highways-Santa Clara County';
 TITLE3 'Count Days: Tuesdays, Wednesdays and Thursdays';
RUN;
********** Alameda County ***************;
DATA TEMP1; SET OUT1IN;
 IF COUNTY='ALA' THEN OUTPUT TEMP1;
 PROC SORT DATA=temp1; BY route pm dir leg descrip;
 PROC MEANS maxdec=0;
 BY route pm dir leg descrip;
 VAR END7AM END8AM END9AM END4PM END5PM END6PM TOTAL24;
 TITLE1 'Statistical Summary';
 TITLE2 '2015 Observed Traffic Counts-State Highways-Alameda County';
 TITLE3 'Count Days: Tuesdays, Wednesdays and Thursdays';
RUN;
