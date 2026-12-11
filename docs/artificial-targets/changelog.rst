##############
Change History
##############

*******************
v1.7.1 (2026-12-11)
*******************

- Improve description of the "License" filed (columns "V") in the "site" sheet.
- Fix the validation and format of columns "AC" ("Electronic delay") and "AD"
  ("Electronic Delay Accuracy") of sheet "cr'.
- Update description of "Approximate Latitude" (columns "I") and "Approximate
  Longitudes" (column "J") to remove "WGS84" (it is in the description and
  units).
- Small updates to the description of "Unique Site ID" (column "A") and "Unique
  Target ID" (column "B") in the "unavailability" sheet. "

*******************
v1.7.0 (2026-12-07)
*******************

- Fix several typos.
- Drop non-ascii characters.
- Improve formatting of description text and bullet lists.
- Units are now in a dedicated row (4) in the sheets header.
- New fields ("AC" and "AD") in "cr" sheet for "electronic delay" and the
  relative accuracy (see https://github.com/sarcalnet/curation/issues/5).
- The "Side length" files ("P") of the "cr" sheet is now mandatory only for
  passive targets (see https://github.com/sarcalnet/WG-actions/issues/6).
- The field "Reference RCS measurement expected accuracy" ("W") of the "cr"
  sheet is no longer considered mandatory (see
  https://github.com/sarcalnet/WG-actions/issues/3).
- The field "RCS accuracy determination method" ("AA") in the "cr" sheet is now
  considered mandatory only if the "Reference RCS measurement expected accuracy"
  is actually provided (see https://github.com/sarcalnet/curation/issues/64).
- New "Alignment mode" ("O") field in the "cr" sheet for AT pointing mode
  (https://github.com/sarcalnet/WG-actions/issues/1).
- Add enumeration for "Alignment mode" in sheet "definitions"
  (https://github.com/sarcalnet/WG-actions/issues/1).
- The pointing information (columns "P", "Q", "R" in the "survey" sheet and
  columns "L", "M", and "N" in the "cr" sheet) are now mandatory only if the
  pointing mode is not AUTOMATIC (see
  https://github.com/sarcalnet/WG-actions/issues/1).
- Align the naming if variable IDs for pointing angles to refer always to the
  boresight (form "azimuth/elevation_angle" into
  "boresight_azimuth/elevation_angle"). Columns "L" and "M" of the "cr" sheet
  and columns "N" and "o". of the "survey" sheet.
- Fix validity ranges for CRS velocity in sheet "survey" columns "K", "L", and
  "M".
- New mandatory field "License" (column "V") in the "site" sheet
  (https://github.com/sarcalnet/mysppa-calvalportal-sarcalnet/issues/12).
- New fields for "Unique (survey) campaign ID" and "Short (survey) campaign ID"
  (columns "C" and "D") of sheet "survey" (
  https://github.com/sarcalnet/mysppa-calvalportal-sarcalnet/issues/13).

*******************
v1.6.0 (2026-09-01)
*******************

- Added figures for orientation angles conventions in the "definitions" sheet
- Fix typos in the description field of columns "C" to "H" of sheet "survey"

*******************
v1.5.0 (2025-12-18)
*******************

- Typo in sheet "cr" cell ("AA", 1)
- Improved description of field "Target Description" (column "H") in the "cr"
  sheet
- Improved description of column "R" ("Centroid of the site") in the "site"
  sheet
- Improved description of approximate geographic coordinates in fields "I", "J"
  and "K" of the "cr" sheet
- Updated name and description of fields "L" and "M" of the "cr" sheet
  (approximate azimuth and elevation angles for the boresight direction).
- Updated name and description of fields "N" and "O" of the "survey" sheet
  (azimuth and elevation angles for boresight direction)
- New "x", "y" and "z" fields (columns from "F" to "H") in the "survey" sheet
  for accurate Cartesian coordinates of the CR

*******************
v1.4.0 (2025-07-11)
*******************

- Survey sheet column G: add clarifications about dynamic reference frames in
  the description
- Added columns H, I and J to the survey sheet for CRS velocity

*******************
v1.3.0 (2025-03-07)
*******************

- Include unavailability sheet to track known unavailabilities.

*******************
v1.2.1 (2024-10-08)
*******************

- Set date format for columns L and M in the "site" Better specify cell formats
  and validation

*******************
v1.2.0 (2024-09-02)
*******************

- Updated definition of "Short Target ID" in the "cr" sheet.
- Specified validity ranges for orientation parameters: approximate
  azimuth/boresight angles (sheet 'cr' columns L and M), azimuth/boresight/tilt
  angles (sheet 'survey' columns "H", "I" and "J").
- Typo corrections.

*******************
v1.1.0 (2024-08-07)
*******************

- Inclusion of approximate orientation fields in CR page (approximate azimuth
  angle and approximate boresight angle)

*******************
v1.0.2 (2024-07-26)
*******************

- Harmonization of site page with DT template
- Removal of DT specific options in the cr sheet
- Typo corrections

*******************
v1.0.1 (2024-07-19)
*******************

- Fix typos in fields description (all sheets)
- Improve the README sheet (cell C15 removed)
- Row 3 of "site", "cr" and "survey" sheets is now bold to emphasize mandatory
  parameters.

*******************
v1.0.0 (2024-06-01)
*******************

- Initial official version
