/* Adapted from Function/age_years.sas (hms-hcp/sas-macro-snippets).
   The macro body is reproduced unmodified; this bundle adds a small
   caller with sample dates to exercise it, since the repo ships the
   macro definition only, with no caller in the codebase. */

%macro age_years ( DATE, BIRTH ) ;

   floor (( intck( 'month', &BIRTH, &DATE ) -
            ( day( &DATE ) < day( &BIRTH ))) / 12 )

%mend age_years ;

data ages;
   length name $12;
   input name $ dob :date9.;
   asof = "28NOV2025"d;
   age = %age_years( asof, dob );
   format dob asof date9.;
   datalines;
Alice 15JAN2008
Bob 04JAN2009
Carol 28NOV1999
Dave 29NOV2007
Eve 01DEC2010
;
run;

proc print data=ages noobs;
   var name dob asof age;
run;
