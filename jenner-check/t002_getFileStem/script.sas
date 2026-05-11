/* getFileStem: extract the path stem (everything up to and including the    */
/* last folder delimiter) from a full path.                                   */
/* From rogerjdeangelis/utl-parsing-windows-and-linux-paths-into-components.  */
/* The algorithm: reverse the path, find the first folder delimiter, take     */
/* the substring from there, reverse again. For the test path                 */
/*   d:/groundtruth/production/utl/testing.sas                                */
/* the test input only uses forward slashes, so we look for "/" specifically. */

%macro getFileStem(pth);
  %local revstr cutstr gotstm;
  %let revstr=%qsysfunc(reverse(&pth));
  %let cutstr=%qsubstr(&revstr,%sysfunc(index(&revstr,/)));
  %let gotstm=%qsysfunc(reverse(&cutstr));
%str(&gotstm)
%mend getFileStem;

%let full_path = d:/groundtruth/production/utl/testing.sas;

%let stem = %getFileStem(&full_path);
%put Stem = &stem;
