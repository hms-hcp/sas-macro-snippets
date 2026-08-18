/* Adapted from Data wrangling/varlistc.sas and Data wrangling/varlistn.sas
   (hms-hcp/sas-macro-snippets), by Roland Rashleigh-Berry. Macro bodies
   reproduced unmodified; this bundle adds a small caller against
   sashelp.class, since the repo ships the macro definitions only, with
   no caller in the codebase. */

%macro varlistc(ds);
%local dsid rc nvars i varlist;
%let dsid=%sysfunc(open(&ds,is));
%if &dsid EQ 0 %then %do;
  %put ERROR: (varlistc) Dataset &ds not opened due to the following reason:;
  %put %sysfunc(sysmsg());
%end;
%else %do;
  %let nvars=%sysfunc(attrn(&dsid,nvars));
  %if &nvars LT 1 %then %put ERROR: (varlistc) No variables in dataset &ds;
  %else %do;
    %do i=1 %to &nvars;
      %if "%sysfunc(vartype(&dsid,&i))" EQ "C" %then %do;
        %if %length(&varlist) EQ 0 %then %let varlist=%sysfunc(varname(&dsid,&i));
        %else %let varlist=&varlist %sysfunc(varname(&dsid,&i));
      %end;
    %end;
  %end;
  %let rc=%sysfunc(close(&dsid));
%end;
&varlist
%mend;

%macro varlistn(ds);
%local dsid rc nvars i varlist;
%let dsid=%sysfunc(open(&ds,is));
%if &dsid EQ 0 %then %do;
  %put ERROR: (varlistn) Dataset &ds not opened due to the following reason:;
  %put %sysfunc(sysmsg());
%end;
%else %do;
  %let nvars=%sysfunc(attrn(&dsid,nvars));
  %if &nvars LT 1 %then %put ERROR: (varlistn) No variables in dataset &ds;
  %else %do;
    %do i=1 %to &nvars;
      %if "%sysfunc(vartype(&dsid,&i))" EQ "N" %then %do;
        %if %length(&varlist) EQ 0 %then %let varlist=%sysfunc(varname(&dsid,&i));
        %else %let varlist=&varlist %sysfunc(varname(&dsid,&i));
      %end;
    %end;
  %end;
  %let rc=%sysfunc(close(&dsid));
%end;
&varlist
%mend;

%put NOTE: character variables in sashelp.class -> %varlistc(sashelp.class);
%put NOTE: numeric variables in sashelp.class -> %varlistn(sashelp.class);
