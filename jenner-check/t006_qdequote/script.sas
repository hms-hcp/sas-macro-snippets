/* Adapted from Function/qdequote.sas (hms-hcp/sas-macro-snippets),
   by Roland Rashleigh-Berry. Macro body reproduced unmodified; this
   bundle adds a small caller exercising quoted and unquoted strings,
   since the repo ships the macro definition only, with no caller in
   the codebase. Quoted sample strings are built via QUOTE()/symputx
   rather than literal %str(%'...%') source text, which keeps the
   caller independent of how the source file's own quoting is parsed. */

%macro qdequote(str);
  %if (%qsubstr(&str,1,1) EQ %str(%') and %qsubstr(&str,%length(&str),1) EQ %str(%'))
  or (%qsubstr(&str,1,1) EQ %str(%") and %qsubstr(&str,%length(&str),1) EQ %str(%"))
  %then %do;
    %if %length(&str) LE 2 %then %qtrim();
    %else %qsubstr(&str,2,%length(&str)-2);
  %end;
  %else %qtrim(&str);
%mend qdequote;

data _null_;
  call symputx('sq_phrase', "'hello world'");
  call symputx('dq_phrase', quote('quoted phrase'));
  call symputx('bare_phrase', 'no_quotes_here');
run;

%put NOTE: single-quoted input &sq_phrase dequoted -> %unquote(%qdequote(&sq_phrase));
%put NOTE: double-quoted input &dq_phrase dequoted -> %unquote(%qdequote(&dq_phrase));
%put NOTE: unquoted input &bare_phrase dequoted -> %unquote(%qdequote(&bare_phrase));
