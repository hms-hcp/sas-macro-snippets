/* Adapted from Data wrangling/count_n.sas (hms-hcp/sas-macro-snippets).
   Macro body reproduced unmodified; this bundle adds a small caller
   against sashelp.class, since the repo ships the macro definition
   only, with no caller in the codebase. */

%macro count_n(ds_name);
    %global n_obs;
    data _null_;
      call symput('n_obs',left(put(num,8.)));
      stop;
      set &ds_name nobs=num;
    run;
    %put The Data Set &ds_name contains &n_obs Observations.;
%mend count_n;

%count_n(sashelp.class)

data _null_;
   put "n_obs macro variable = &n_obs";
run;
