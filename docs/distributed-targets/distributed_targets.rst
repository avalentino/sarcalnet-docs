###################
Distributed Targets
###################

****************
Unique Target ID
****************

Unique target identifier computed automatically as follows::

  SSSS-TT-DDDD

with

- ``SSSS``: "Short Site ID",
- ``TT``: "Target Type ID" and
- ``DDDD``: "Short Target ID".

See also section 4.5.9.2 of the SARCalNet Handbook.

:Field ID:
    ``target_id``
:Units:
    --
:Required:
    automatic
:Validity range:
    --


*************
Short Site ID
*************

Unique short site identifier is defined by the site maintainer during the
submission of the proposal for a new site (it must not conflict with short site
identifiers already used for other calibration sites). It consists of a fixed
length identifier with 4 (four) alpha numerical characters. Only capital letters
and digits are allowed. In case of conflict with existing sites, the site
maintainer will be notified and modification will be agreed.

See also section 4.5.9.1 of the SARCalNet Handbook.

The value shall match the "Short site ID" provided in the "site" sheet.

:Field ID:
    ``short_site_id``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*********
Site Name
*********

Name of the calibration site

:Field ID:
    ``site_name``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


********
Sub-site
********

Sub-site name. Large calibration sites could be split in multiple sub-sites for
better management.

:Field ID:
    ``subsite``
:Units:
    --
:Required:
    optional
:Validity range:
    --


***********
Internal ID
***********

Target identifier used internally by the site maintainer.

This could be different form the "Short Site ID" used in SARCalNet (which has
constraints in terms of length and format).

E.g. some maintainer could have internal IDs using a naming that also includes
the coarse coordinates of target.

:Field ID:
    ``internal_id``
:Units:
    --
:Required:
    optional
:Validity range:
    --


***************
Short Target ID
***************

The short target identifier is provided by the site maintainer when the proposal
for the inclusion of the target in the SARCalNet database is submitted. It must
be unique within the calibration site. The short target identifier is an
alphanumeric identifier having a fixed length of 4 (four) characters. Only
capital letters and digits are allowed. It is recommended to reuse the "Internal
ID", if compatible with the specified format, otherwise the guideline is to use
progressive numbers starting from “0001”.

See also section 4.5.9.2 of the SARCalNet Handbook.

:Field ID:
    ``short_target_id``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


**************
Target Type ID
**************

The target type identifier. It is an enumeration with a fixed length of 2
capital letters.

See also section 4.5.9.2 of the SARCalNet Handbook.

:Field ID:
    ``target_type``
:Units:
    --
:Required:
    mandatory
:Validity range:
    Possible values:

    - LB - for Low Backscatter targets (e.g. calm sea)
    - SI - for Snow/Ice
    - OC - for Ocean
    - FR - for Forest
    - DE - for Desert
    - PS - for Persistent Scatterer


******************
Target description
******************

Description of the target type. E.g. "rain forest", "doldrums", "flat farmland
area".

This field is meant to optionally provide additional information w.r.t. to the
"Target Type ID" field.

:Field ID:
    ``target_description``
:Units:
    --
:Required:
    optional
:Validity range:
    --


****************
Bounding polygon
****************

Coordinates of the bounding polygon formatted as a WKT geometry string using
WGS84 coordinates

:Field ID:
    ``geometry``
:Units:
    WKT (WGS84)
:Required:
    mandatory
:Validity range:
    --


********
Coverage
********

Covered area in km2.

If not provided, it is automatically computed from the "Bounding polygon" (and
mask polygon, if provided).

:Field ID:
    ``coverage``
:Units:
    km2
:Required:
    optional
:Validity range:
    --


************
Mask polygon
************

Location of the areas that do not contribute to the estimation of the normalized
radar backscatter over the target (bounding polygon).

It must be provided as WKT multi-polygon using WGS84 coordinates or a link to a
raster mask in geographic coordinates.

:Field ID:
    ``mask``
:Units:
    WKT (WGS84)
:Required:
    optional
:Validity range:
    --


***********************
Start Monitoring Period
***********************

Data for the specific target are available only for dates subsequent or equal to
the specified one.

Date expressed in ISO format (UTC).

:Field ID:
    ``start_monitoring``
:Units:
    YYYY-MM-DD
:Required:
    mandatory
:Validity range:
    --


**********************
Stop Monitoring Period
**********************

Data for the specific target are available only for dates up to (and including)
the specified one.

Date expressed in ISO format (UTC).

A single dash "-" indicates that the site is currently active and does a
dismission date has not been planned.

:Field ID:
    ``stop_monitoring``
:Units:
    YYYY-MM-DD or "-"
:Required:
    mandatory
:Validity range:
    --
