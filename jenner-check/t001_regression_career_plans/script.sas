* Andrea Stancescu;
* St 499;
* logistic regression to determine variable importance on career plan (academia vs other);


libname ST499 ".";

/* mock survey rows standing in for the two .xlsx files read by proc import */
data ST499.EntryNums;
  length career_plans $40 University $8 Department $12;
  input career_plans $char40. University $ Department $ Cohort TimeinProgram Satisfied_w_feedback_from_adviso Advisor_respects_my_opinions I_feel_safe_voicing_feelings_to Rate_relationship_with_my_adviso Department_is_welcoming Department_emphasizes_the_import;
  datalines;
Job in industry or govt                 NCSU Stats 2 1 4 2 2 2 3 4
Job in industry then in academia        UNC Math 1 1 2 1 3 2 2 2
Job in industry then in academia        NCSU Stats 1 1 3 2 3 4 4 4
Job in industry then in academia        NCSU Math 2 3 5 5 3 5 4 5
Other                                   UNC Biostat 2 3 5 5 3 5 3 4
Job in academia                         UNC Biostat 2 2 5 4 5 5 5 5
Postdoc then job in industry or govt    NCSU Stats 2 3 5 5 4 4 4 4
Job in industry then in academia        UNC Stats 1 3 4 3 5 5 5 3
Job in industry then in academia        UNC Biostat 1 1 1 2 2 1 3 2
Postdoc then job in industry or govt    UNC Stats 1 3 5 4 5 5 5 5
Other                                   NCSU Stats 2 3 2 2 2 2 2 3
Other                                   NCSU Biostat 1 4 1 3 2 2 2 1
Job in industry then in academia        UNC Stats 2 4 3 2 1 1 2 2
Postdoc then job in industry or govt    NCSU Stats 1 1 2 2 3 2 3 2
Job in industry then in academia        UNC Stats 1 3 4 3 3 3 3 3
Postdoc then job in industry or govt    UNC Math 2 1 5 4 5 5 5 4
Job in industry then in academia        UNC Math 1 3 2 1 3 1 2 3
Job in industry then in academia        NCSU Math 2 2 4 2 3 3 3 2
Job in industry or govt                 NCSU Biostat 2 1 4 2 4 3 4 4
Other                                   NCSU Stats 2 3 3 5 3 4 3 4
Job in academia                         NCSU Biostat 1 1 3 4 3 4 3 3
Job in industry or govt                 NCSU Stats 1 3 2 1 2 3 2 1
Job in academia                         NCSU Math 2 2 3 3 4 4 2 3
Postdoc then job in industry or govt    NCSU Stats 1 3 3 3 2 2 2 2
Postdoc then job in industry or govt    UNC Biostat 2 2 2 4 3 3 3 4
Job in academia                         NCSU Biostat 1 3 4 3 3 5 4 4
Job in industry or govt                 NCSU Math 1 2 2 3 4 4 3 4
Job in academia                         NCSU Math 1 1 2 2 3 1 2 1
Other                                   NCSU Stats 1 3 5 5 5 5 5 5
Job in industry or govt                 NCSU Biostat 1 4 4 3 3 5 4 5
Job in academia                         NCSU Math 2 1 5 5 5 5 4 4
Other                                   UNC Biostat 1 3 4 5 4 5 5 4
Job in academia                         UNC Biostat 1 3 4 3 4 5 3 3
Job in academia                         UNC Math 1 1 2 3 2 3 2 3
Job in academia                         UNC Biostat 1 3 5 5 5 5 5 5
Postdoc then job in industry or govt    NCSU Biostat 1 3 4 5 5 5 5 5
Postdoc then job in academia            UNC Stats 1 1 4 4 5 4 4 5
Job in industry or govt                 UNC Stats 1 4 4 4 3 2 4 4
Job in industry then in academia        NCSU Stats 1 3 5 4 5 4 5 4
Postdoc then job in academia            UNC Biostat 2 3 5 4 4 4 4 4
Other                                   NCSU Math 2 3 4 3 4 3 3 4
Postdoc then job in academia            NCSU Stats 2 2 4 5 5 5 5 5
Job in industry or govt                 NCSU Biostat 1 1 3 5 4 3 4 3
Postdoc then job in academia            UNC Biostat 1 1 5 5 4 5 5 5
Job in academia                         UNC Stats 2 4 3 3 1 2 2 4
Postdoc then job in academia            NCSU Math 2 3 4 5 5 5 3 4
Job in industry or govt                 UNC Biostat 2 4 3 4 4 3 4 5
Postdoc then job in academia            UNC Stats 1 4 5 5 5 5 5 4
Job in academia                         UNC Stats 1 2 3 3 3 2 2 3
Postdoc then job in industry or govt    NCSU Stats 2 2 5 4 5 5 5 5
Job in industry or govt                 NCSU Biostat 2 1 3 2 2 1 1 3
Job in industry or govt                 UNC Stats 1 3 2 3 3 3 3 2
Job in industry or govt                 NCSU Biostat 2 1 2 3 3 3 3 3
Postdoc then job in industry or govt    NCSU Biostat 2 4 3 2 1 3 3 2
Postdoc then job in industry or govt    UNC Biostat 1 2 2 3 2 3 3 1
Job in academia                         NCSU Biostat 2 2 2 4 2 3 3 2
Job in industry or govt                 NCSU Math 1 1 2 4 4 3 3 3
Postdoc then job in industry or govt    UNC Math 2 3 4 3 3 2 3 4
Job in industry then in academia        UNC Stats 2 4 4 3 4 2 4 4
Job in academia                         NCSU Stats 2 2 2 3 3 2 3 2
  ;
run;
data ST499.ExitNums;
  length career_plans $40 University $8 Department $12;
  input career_plans $char40. University $ Department $ Cohort TimeinProgram Satisfied_w_feedback_from_adviso Advisor_respects_my_opinions I_feel_safe_voicing_feelings_to Rate_relationship_with_my_adviso Department_is_welcoming Department_emphasizes_the_import;
  datalines;
Job in academia                         UNC Biostat 1 3 2 4 2 3 2 3
Job in industry then in academia        UNC Stats 1 3 5 5 4 5 5 5
Postdoc then job in industry or govt    NCSU Math 1 3 2 3 2 2 2 1
Job in industry then in academia        NCSU Biostat 1 1 4 4 3 4 5 4
Job in academia                         NCSU Stats 1 4 1 3 2 3 3 4
Job in academia                         UNC Stats 1 1 2 2 2 1 2 3
Job in academia                         NCSU Math 2 1 1 3 2 3 2 3
Job in industry or govt                 NCSU Stats 2 3 3 1 3 3 3 1
Other                                   NCSU Stats 2 2 2 3 2 2 1 2
Postdoc then job in industry or govt    UNC Math 1 2 4 5 3 5 4 4
Postdoc then job in academia            UNC Stats 1 4 2 2 2 2 1 2
Job in academia                         UNC Biostat 2 1 4 3 2 3 4 4
Job in industry or govt                 NCSU Math 1 1 4 4 5 3 3 3
Job in industry then in academia        UNC Math 1 3 4 4 3 5 4 4
Postdoc then job in academia            NCSU Biostat 1 3 5 2 2 4 4 2
Job in industry or govt                 UNC Stats 2 4 5 5 5 4 5 5
Other                                   UNC Stats 1 3 4 5 4 4 4 4
Postdoc then job in academia            NCSU Biostat 1 4 4 4 4 4 5 3
Postdoc then job in industry or govt    UNC Math 2 2 1 3 2 2 3 2
Other                                   UNC Biostat 2 1 3 4 3 2 3 3
Job in industry then in academia        NCSU Math 2 2 5 5 5 4 5 5
Other                                   UNC Math 1 3 4 5 5 5 5 4
Job in industry or govt                 NCSU Biostat 2 2 5 4 5 5 4 5
Postdoc then job in academia            NCSU Biostat 2 2 2 3 3 3 4 3
Job in industry or govt                 UNC Stats 2 4 5 5 5 5 5 4
Job in academia                         NCSU Math 1 2 2 2 2 1 2 3
Postdoc then job in academia            UNC Math 1 1 5 5 5 4 5 5
Job in industry or govt                 UNC Biostat 2 3 5 5 4 5 5 4
Postdoc then job in industry or govt    NCSU Math 2 4 5 3 4 3 3 4
Postdoc then job in academia            UNC Biostat 2 4 2 2 2 3 2 1
Job in industry or govt                 UNC Math 1 4 4 5 4 4 3 3
Job in industry or govt                 NCSU Stats 1 1 1 3 1 3 1 3
Postdoc then job in industry or govt    NCSU Stats 2 4 1 2 2 2 2 1
Postdoc then job in industry or govt    NCSU Math 1 1 1 2 3 1 2 1
Postdoc then job in academia            NCSU Biostat 2 4 2 2 2 2 2 2
Other                                   UNC Biostat 2 4 3 3 3 4 4 5
Other                                   NCSU Math 2 1 3 2 3 4 4 3
Postdoc then job in academia            UNC Stats 1 3 5 4 5 4 4 5
Postdoc then job in academia            NCSU Math 2 4 3 4 2 4 3 3
Other                                   UNC Biostat 1 2 3 2 4 3 3 3
Postdoc then job in academia            UNC Stats 1 3 3 3 3 4 4 2
Job in industry then in academia        UNC Math 1 3 2 1 2 3 2 2
Job in academia                         UNC Stats 1 3 4 5 4 4 5 3
Job in industry or govt                 NCSU Math 1 1 2 4 3 3 3 3
Job in industry or govt                 UNC Biostat 2 1 4 5 5 5 5 4
Job in industry or govt                 UNC Math 1 4 5 5 4 5 5 5
Job in academia                         NCSU Math 2 2 4 5 5 5 5 5
Postdoc then job in industry or govt    UNC Stats 1 1 3 3 3 3 3 2
Other                                   UNC Stats 1 3 4 2 3 4 3 2
Postdoc then job in academia            NCSU Stats 1 2 3 2 4 3 4 4
Other                                   UNC Math 1 3 3 2 4 3 3 3
Job in industry or govt                 NCSU Biostat 2 1 5 5 5 4 4 4
Job in academia                         NCSU Math 1 1 4 4 5 4 3 5
Postdoc then job in academia            UNC Stats 2 1 2 3 2 2 3 3
Other                                   NCSU Math 2 4 2 4 3 2 3 3
Postdoc then job in academia            NCSU Biostat 1 3 3 1 1 2 2 2
Postdoc then job in academia            NCSU Stats 2 3 4 5 5 5 5 5
Other                                   NCSU Biostat 1 2 1 1 1 2 2 2
Job in industry or govt                 UNC Math 2 4 5 4 5 5 5 5
Job in industry or govt                 UNC Biostat 2 3 2 2 3 3 2 2
  ;
run;


ods trace on;
ods pdf file='AllStudentsAnalysis.pdf';


ods pdf exclude all;

*import both of the excel files;

data st499.EntryNums(rename=(Satisfied_w_feedback_from_adviso = advfeed
                            Advisor_respects_my_opinions = advopn
                            I_feel_safe_voicing_feelings_to = advfeel
                            Rate_relationship_with_my_adviso = advrel
                            Department_is_welcoming = depwelc
                            Department_emphasizes_the_import = depdiv));
  set st499.EntryNums;
  if career_plans in ('Job in academia', 'Postdoc then job in academia') then career_plans='Academia';
  if career_plans in ('Job in industry or govt', 'Postdoc then job in industry or govt') then career_plans='Industry/Govt';
  if career_plans in ('Job in industry then in academia', 'Other') then career_plans='Other';
run;




data st499.ExitNums(rename=(Satisfied_w_feedback_from_adviso = advfeed
                            Advisor_respects_my_opinions = advopn
                            I_feel_safe_voicing_feelings_to = advfeel
                            Rate_relationship_with_my_adviso = advrel
                            Department_is_welcoming = depwelc
                            Department_emphasizes_the_import = depdiv));
  set st499.ExitNums;
  if career_plans in ('Job in academia', 'Postdoc then job in academia') then career_plans='Academia';
  if career_plans in ('Job in industry or govt', 'Postdoc then job in industry or govt') then career_plans='Industry/Govt';
  if career_plans in ('Job in industry then in academia', 'Other') then career_plans='Other';
run;






data st499.EntryNums;
  set st499.EntryNums;
  if career_plans = 'Academia' then career_plans=1;
  if career_plans = 'Industry/Govt' then career_plans=0;
  if career_plans = 'Other' then career_plans=0;
run;



data st499.ExitNums;
  set st499.ExitNums;
  if career_plans = 'Academia' then career_plans=1;
  if career_plans = 'Industry/Govt' then career_plans=0;
  if career_plans = 'Other' then career_plans=0;
run;





ods pdf exclude none;







*ANALYSIS;
*run logistic regression;

title 'Entry Career Plan Logistic Regression - All Students';
title2 'Find most significant variable to predict career plan at entrance';
proc logistic data=ST499.EntryNums descending;
  model Career_plans(event= '1') = advfeed
                                    advopn
                                    advfeel
                                    advrel
                                    depwelc
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.EntryNumsLogistic p=new;
  store entyrynums_logistic;
run;
title;



title 'Exit Career Plan Logistic Regression - All Students';
title2 'Find most significant variable to predict career plan at exit';
proc logistic data=ST499.ExitNums descending;
  model Career_plans(event= '1') = advfeed
                                    advopn
                                    advfeel
                                    advrel
                                    depwelc
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.ExitNumsLogistic p=new;
  store exitnums_logistic;
run;
title;





*logistic regression by university;


*NCSU;
title 'Entry Career Plan Logistic Regression - NCSU Students';
title2 'Find most significant variable to predict career plan at entrance';
proc logistic data=ST499.EntryNums descending;
  where University="NCSU";
  model Career_plans(event= '1') = advfeed
                                    advopn
                                    advfeel
                                    advrel
                                    depwelc
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.EntryNumsLogistic p=new;
  store entyrynums_logistic;
run;
title;


title 'Exit Career Plan Logistic Regression - NCSU Students ';
title2 'Find most significant variable to predict career plan at exit';
proc logistic data=ST499.ExitNums descending;
  where University = "NCSU";
  model Career_plans(event= '1') = advfeed
                                    advopn
                                    advfeel
                                    advrel
                                    depwelc
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.ExitNumsLogistic p=new;
  store exitnums_logistic;
run;
title;





* UNCC;
title 'Entry Career Plan Logistic Regression - UNCC Students';
title2 'Find most significant variable to predict career plan at entrance';
proc logistic data=ST499.EntryNums descending;
  where University="UNCC";
  model Career_plans(event= '1') = advfeed
                                    advopn
                                    advfeel
                                    advrel
                                    depwelc
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.EntryNumsLogistic p=new;
  store entyrynums_logistic;
run;
title;


title 'Exit Career Plan Logistic Regression - UNCC Students';
title2 'Find most significant variable to predict career plan at exit';
proc logistic data=ST499.ExitNums descending;
  where University = "UNCC";
  model Career_plans(event= '1') = advfeed
                                    advopn
                                    advfeel
                                    advrel
                                    depwelc
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.ExitNumsLogistic p=new;
  store exitnums_logistic;
run;
title;



*NCA&T;
title 'Entry Career Plan Logistic Regression - NCA&T Students';
title2 'Find most significant variable to predict career plan at entrance';
proc logistic data=ST499.EntryNums descending;
  where University = 'NCA&T';
  model Career_plans(event= '1') = advfeed
                                    advopn
                                    advfeel
                                    advrel
                                    depwelc
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.EntryNumsLogistic p=new;
  store entyrynums_logistic;
run;
title;


title 'Exit Career Plan Logistic Regression - NCA&T Students';
title2 'Find most significant variable to predict career plan at exit';
proc logistic data=ST499.ExitNums descending;
  where University = 'NCA&T';
  model Career_plans(event= '1') = advfeed
                                    advopn
                                    advfeel
                                    advrel
                                    depwelc
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.ExitNumsLogistic p=new;
  store exitnums_logistic;
run;
title;















*CONTINGENCY TABLES - check for covariance & multicollinearity among inputs / predictors;

*from the output we see that all 6 predictors have VIF < 10;


*from the output we see that all 6 predictors have VIF < 10;


* let's create a correlation matrix to find all pairwise correlations between the 6 predictors;
* if the correlation is close to +1 or -1 then we know that those 2 vars have a high cov / are highly correlated;
* this will result in some multi collinearity as we are seeing in the logistic regression models;
title 'correlation matrix for entry data predictors';
proc corr data=ST499.EntryNums;
    var advfeed
        advopn
        advfeel
        advrel
        depwelc
        depdiv;
run;
title;

title 'correlation matrix for exit data predictors';
proc corr data=ST499.ExitNums;
    var advfeed
        advopn
        advfeel
        advrel
        depwelc
        depdiv;
run;
title;

















*ANALYSIS pt 2;
*let's re-run  the logistic regression with only 2 predictors instead of the 6 highly correlated predictors ;

title 'Entry Career Plan Logistic Regression - All Universities';
title2 'Find most significant variable to predict career plan at entrance';
proc logistic data=ST499.EntryNums descending plots=EFFECT plots=ROC;
  model Career_plans(event= '1') = advrel
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.EntryNumsLogistic p=yhat;
  store entyrynums_logistic;
run;
title;

proc gplot data=ST499.EntryNumsLogistic ; /*generates logistic curve*/
  plot yhat*Career_plans;
run;

proc plm restore=entyrynums_logistic;
   effectplot;
run;




title 'Exit Career Plan Logistic Regression - All Universities';
title2 'Find most significant variable to predict career plan at exit';
proc logistic data=ST499.ExitNums descending plots=EFFECT plots=ROC;
  model Career_plans(event= '1') = advrel
                                    depdiv/ selection=stepwise expb stb lackfit;
  output out = ST499.ExitNumsLogistic p=yhat;
  store exitnums_logistic;
run;
title;

proc plm restore=exitnums_logistic;
   effectplot;
run;






* let's run the logistic regression to see how career plan relates to the time in program;

title 'Entry Career vs TimeInProgram - All Universities';
title2 'Find relationship between career plan and time in program at entrance';
proc logistic data=ST499.EntryNums descending plots=EFFECT plots=ROC;
  class timeinprogram;
  model Career_plans = TimeinProgram / selection=stepwise expb stb lackfit;
  output out = ST499.EntryNumsTime p=yhat;
  store entyrynums_time;
run;
title;

proc plm restore=entyrynums_time;
   effectplot;
run;




title 'Exit Career Plan vs TimeInProgram - All Universities';
title2 'Find relationship between career plan and time in program at exit';
proc logistic data=ST499.ExitNums descending plots=EFFECT plots=ROC;
  class timeinprogram;
  model Career_plans = TimeinProgram / selection=stepwise expb stb lackfit;
  output out = ST499.ExitNumsTime p=yhat;
  store exitnums_time;
run;
title;

proc plm restore=exitnums_time;
   effectplot;
run;

























ods pdf close;
ods trace off;
quit;
