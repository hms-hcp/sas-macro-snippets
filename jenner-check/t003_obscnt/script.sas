/* Adapted from Data wrangling/obscnt.sas (hms-hcp/sas-macro-snippets).
   Macro body reproduced unmodified; caller mirrors the example in the
   macro's own header comment (originally against a synthetic `test`
   dataset), swapped to sashelp.class so it runs standalone here. */

%macro obscnt( dsn );
   %local nobs dsnid rc ;
   %let nobs = . ;
   %* Open the data set of interest ;
   %let dsnid = %sysfunc( open( &dsn )) ;

   %* If the OPEN was successful get # of observations and CLOSE ;
   %if &dsnid %then %do ;
      %let nobs = %sysfunc( attrn( &dsnid, nlobs )) ;
      %let rc   = %sysfunc( close( &dsnid )) ;
   %end;
   %else %do;
      %put WARNING: Unable to open &dsn ;
      %put %sysfunc( sysmsg()) ;
   %end;

   %* Return the number of observations;
   &nobs
%mend obscnt;

%put NOTE: The number of observations in data set 'sashelp.class' is %obscnt( sashelp.class ). ;
