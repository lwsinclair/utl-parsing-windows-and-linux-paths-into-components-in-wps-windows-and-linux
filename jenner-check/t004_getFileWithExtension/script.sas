/* getFileWithExtension: extract the filename + extension from a full path.  */
/* From rogerjdeangelis/utl-parsing-windows-and-linux-paths-into-components. */
/* The algorithm: reverse the path, scan for the first token separated by    */
/* '/' or '\', reverse again to get the original filename.                   */

%macro getFileWithExtension(pth);
  %local revpth gotfyl;
  %let revpth=%qscan(%qsysfunc(reverse(&Pth)),1,%str(/\));
  %let gotfyl=%qsysfunc(reverse(&revpth));
%str(&gotfyl)
%mend getFileWithExtension;

%let full_path = d:/groundtruth/production/utl/testing.sas;

%let filename = %getFileWithExtension(&full_path);
%put File With Extension = &filename;
