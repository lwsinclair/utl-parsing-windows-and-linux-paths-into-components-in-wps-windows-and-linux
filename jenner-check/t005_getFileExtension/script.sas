/* getFileExtension: extract the file extension from a full path.           */
/* From rogerjdeangelis/utl-parsing-windows-and-linux-paths-into-components. */
/* The neatest one-liner of the set — %qscan with negative index and a '.'   */
/* delimiter picks the last dot-separated segment.                           */

%macro getFileExtension(pth);
  %qscan(&pth,-1,'.')
%mend getFileExtension;

%let full_path = d:/groundtruth/production/utl/testing.sas;

%let ext = %getFileExtension(&full_path);
%put File Extension = &ext;
