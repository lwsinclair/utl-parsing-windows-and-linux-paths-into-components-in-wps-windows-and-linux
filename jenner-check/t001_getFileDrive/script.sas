/* getFileDrive: extract drive letter from a full path.                       */
/* From rogerjdeangelis/utl-parsing-windows-and-linux-paths-into-components.  */
/* Original macro signature uses /des="..." (a SAS naming convention for       */
/* autocall folders). The body — %qscan(&pth,1,":") — is unchanged.            */

%macro getFileDrive(pth);
    %qscan(&pth,1,":")
%mend getFileDrive;

%let full_path = d:/groundtruth/production/utl/testing.sas;

%let drive = %getFileDrive(&full_path);
%put Drive = &drive;
