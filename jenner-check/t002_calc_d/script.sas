/* Adapted from Function/calc_d.sas (hms-hcp/sas-macro-snippets).
   Macro body reproduced unmodified; this bundle adds a small caller
   with sample lat/long pairs, since the repo ships the macro
   definition only, with no caller in the codebase. */

%macro calc_d(a_latitude=,a_longitude=,b_latitude=,b_longitude=);
R = 6371030;
pi = 4*atan(1);
if (&a_latitude=&b_latitude and &a_longitude=&b_longitude and &a_latitude ne . and &a_longitude ne .) then distance_meters=0;
else
distance_meters = Arcos(Cos(&a_latitude*pi/180) * Cos(&a_longitude*pi/180) * Cos(&b_latitude*pi/180) * Cos(&b_longitude*pi/180)
                + Cos(&a_latitude*pi/180) * Sin(&a_longitude*pi/180) * Cos(&b_latitude*pi/180) * Sin(&b_longitude*pi/180)
                + Sin(&a_latitude*pi/180) * Sin(&b_latitude*pi/180)) * R ;  ****DISTANCE IN METERS;

distance_miles = distance_meters/(52.8*12*2.54); ****DISTANCE IN MILES;
%mend calc_d;

data pairs;
   length city_a $20 city_b $20;
   input city_a & $20. a_lat a_lon city_b & $20. b_lat b_lon;
   %calc_d(a_latitude=a_lat, a_longitude=a_lon, b_latitude=b_lat, b_longitude=b_lon);
   datalines;
Boston            42.3601 -71.0589 New York          40.7128 -74.0060
Boston            42.3601 -71.0589 Boston            42.3601 -71.0589
Chicago           41.8781 -87.6298 Los Angeles       34.0522 -118.2437
Seattle           47.6062 -122.3321 Miami            25.7617 -80.1918
;
run;

proc print data=pairs noobs;
   var city_a city_b distance_miles;
run;
