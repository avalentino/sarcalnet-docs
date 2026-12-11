#################
Calibration Sites
#################

**************
Unique Site ID
**************

Automatically computed as follows::

  SSSS-YY

with:

- ``SSSS``: "Short Site ID" and
- ``YY``: "Primary Target Type ID".

See also section 4.5.9.1 of the SARCalNet Handbook.

:Field ID:
    ``unique_site_id``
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


*******
Country
*******

Country in which the calibration site is located

:Field ID:
    ``country``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*************************
Province / state / region
*************************

:Field ID:
    ``province_state_region``
:Units:
    --
:Required:
    optional
:Validity range:
    --


**********************
Primary Target Type ID
**********************

Primary target type identifier for the site. A calibration target can, in
general, include different target types. The primary target type is the most
common one in the site or the one which better represents the primary purpose of
the calibration site. The primary target type identifier is an enumeration with
a fixed length of 2 characters.

See also section 4.5.9.1 of the SARCalNet Handbook.

:Field ID:
    ``primary_target_type_id``
:Units:
    --
:Required:
    mandatory
:Validity range:
    Possible values:

    - AT - for Artificial Targets
    - DT - for Distributed Targets (e.g. rain forest or deserts)
    - MX - for sites containing multiple types of targets


************
Target Types
************

Comma separated list of target types in the calibration site. A calibration site
could have different kinds of distributed targets into it (e.g. rain forest,
calm water, farmland, natural area with topography) or a mix of artificial and
natural targets.

A calibration site could have different kinds of artificial targets installed
into it (e.g. trihedral corner reflector and active transponders) or a mix of
artificial and natural targets.

:Field ID:
    ``target_types``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


**************
Primary Sensor
**************

The sensor for which the calibration site was designed and set-up.

This field should include the "mission identifier" as defined in the CEOS
database [1] and, in case the mission has multiple payloads, the sensor
identifier.

[1] https://database.eohandbook.com/database/missionindex.aspx

:Field ID:
    ``primary_sensor``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


************************************
Willing to consider special requests
************************************

This field is set to true when the maintainer of the  of the site is available
to consider requests to perform calibrator operations on demand (e.g. cleaning,
re-pointing or re-surveying) .

The kind of specific operation and the time(s) at which it has to be performed
must be agreed with the calibration site maintainer.

Note: for distributed targets this field indicates the possibility to request to
maintainers a custom acquisition with the "Primary Sensor".

:Field ID:
    ``special_requests``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


************************
Responsible Organization
************************

For calibrations sites including artificial targets this field is used to report
the agency or entity providing the funding, or the ones in charge of the
calibration site operations and maintenance activities.

For sites including natural targets this field indicates the agency or entity
regularly using the calibration site in their cal/val activities (this usually
also means that regular acquisitions are planned by the agency over the natural
targets).

:Field ID:
    ``responsible_organization``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*******
Website
*******

URL of the website in which detailed information about the calibration site can
be found. Such website is normally made available by the maintainer of the
calibration site and it is not under the responsibility of the SARCalNet
initiative.

:Field ID:
    ``website``
:Units:
    --
:Required:
    optional
:Validity range:
    --


***********
Active from
***********

Data for targets belonging to the calibration site are available only for dates
subsequent or equal to the specified one.

Date expressed in ISO format (UTC)

Note: for distributed target this is the first relevant acquisition performed by
the "Primary Sensor".

:Field ID:
    ``active_from``
:Units:
    YYYY-MM-DD
:Required:
    mandatory
:Validity range:
    --


************
Active until
************

Data for targets belonging to the calibration site are available only for dates
up to (and including) the specified one.

Date expressed in ISO format (UTC).

A single dash "-" indicates that the site is currently active and a dismission
date has not been planned.

Note: for distributed target this is the last relevant acquisition performed by
the "Primary Sensor".

:Field ID:
    ``active_until``
:Units:
    YYYY-MM-DD
:Required:
    mandatory
:Validity range:
    YYYY-MM-DD or "-"


********
POC Name
********

Name of the Point of Contact person or team.

:Field ID:
    ``poc_name``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*********
POC email
*********

Email address of the Point of Contact person or team.

:Field ID:
    ``poc_email``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*******************
Additional POC Name
*******************

Name of a possible, alternative, Point of Contact person or team.

This should be used only in case the primary POC is not reachable for any
reasons.

:Field ID:
    ``poc_name2``
:Units:
    --
:Required:
    optional
:Validity range:
    --


********************
Additional POC email
********************

Email address of possible alternative Point of Contact person or team.

This should be used only in case the primary POC is not reachable for any
reason.

:Field ID:
    ``poc_email2``
:Units:
    --
:Required:
    optional
:Validity range:
    --


********************
Centroid of the site
********************

Coarse geographic centroid of the calibration site in WGS84 coordinates
(epsg:4326)..

This information is only used for map visualization purposes and it is optional.
If not provided it is automatically inferred from the "Boundaries" field.

The expected format is WKT::

  POINT (longitude latitude)

:Field ID:
    ``centroid``
:Units:
    (latitude, longitude) in decimal deg
:Required:
    optional
:Validity range:
    --


**********
Boundaries
**********

Coordinates of the bounding polygon formatted as a WKT geometry string using
WGS84 coordinates

:Field ID:
    ``boundaries``
:Units:
    WKT (WGS84)
:Required:
    mandatory
:Validity range:
    --


****************************
Planned maintenance schedule
****************************

Information about the maintenance schedule (one ISO formatted date per line) or
about the frequency of the maintenance operations (e.g. "monthly", "yearly",
"quarterly", "twice per year", etc)

Note: for distributed targets this field indicates the frequency of planned
acquisitions from the "Primary Sensor".

:Field ID:
    ``maintenance_schedule``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


***************
Characteristics
***************

Short description of the characteristics of the terrain and of the land-cover on
the calibration site.

E.g. rain forest, farmland, pastures, parks, grasslands, airport, etc.

:Field ID:
    ``landcover``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*******
License
*******

SPDX license ID (see https://spdx.org/licenses) or URL to the license text
applicable to the data associated to the calibration site.

"Public Domain" is also allowed.

E.g. for the "Creative Commons Attribution 4.0 International" (CC-BY-4.0)
license, one of the following options could be used:

- CC-BY-4.0
- https://spdx.org/licenses/CC-BY-4.0.html
- https://creativecommons.org/licenses/by/4.0/legalcode
- Public Domain

:Field ID:
    ``license``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --
