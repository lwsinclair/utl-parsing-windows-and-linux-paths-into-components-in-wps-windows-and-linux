/* getFileWithoutExtension: extract the file basename (no folder, no ext).   */
/* From rogerjdeangelis/utl-parsing-windows-and-linux-paths-into-components. */
/* A compact one-liner — %qscan with index -2 and delimiter set './\' picks   */
/* the second-to-last token, which is the filename without extension.        */

%macro getFileWithoutExtension(pth);
  %qscan(&pth,-2,'./\')
%mend getFileWithoutExtension;

%let full_path = d:/groundtruth/production/utl/testing.sas;

%let basename = %getFileWithoutExtension(&full_path);
%put File Without Extension = &basename;
