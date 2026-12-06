########################
Calibration Site Surveys
########################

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

This field must be filled with one of the values defined in the "cr" sheet.

:Field ID:
    ``target_id``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


***********************************
Unique (survey) Campaign Identifier
***********************************

Automatically computed as follows::

  SSSS-YY-CCCCCC

with:

- ``SSSS``: "Short Site ID"
- ``YY``: "Primary Target Type ID"
- ``CCCCCC``: "Short (survey) Campaign Identifier"

:Field ID:
    ``unique_campaign_id``
:Units:
    --
:Required:
    automatic
:Validity range:
    --


**********************************
Short (survey) Campaign Identifier
**********************************

Unique survey campaign identifier is defined by the site maintainer during the
submission of the proposal.

It consists of a fixed length identifier with 6 (six) alpha numerical
characters.

Only capital letters and digits are allowed. In case of conflict with existing
sites, the site maintainer will be notified and modification will be agreed.

Example: ``2024Q2``

:Field ID:
    ``short_campaign_id``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


***********
Survey date
***********

Date of the survey in ISO format.

:Field ID:
    ``survey_date``
:Units:
    YYYY-MM-DD
:Required:
    mandatory
:Validity range:
    --


********
Latitude
********

Accurate value of the latitude measured during the survey expressed in decimal
degrees according to the Coordinate Reference System (CRS) documented in the
"Coordinate Reference System (or EPSG)" field.

The fields related to Cartesian coordinates are meant to replace the ones
providing accurate geographic coordinates. As a transitional solution, in v1.5
of the submission template, both the set of coordinates are requested. The CRS
(filed "J") should describe the reference frame and coordinates system and
reference epoch for the Cartesian coordinates. The geographic coordinates are
expected to share the same reference frame and CRS epoch.

:Field ID:
    ``lat``
:Units:
    decimal deg
:Required:
    mandatory
:Validity range:
    -90 <= latitude <= 90


*********
Longitude
*********

Accurate value of the longitude measured during the survey expressed in decimal
degrees according to the Coordinate Reference System (CRS) documented in the
"Coordinate Reference System (or EPSG)" field.

The fields related to Cartesian coordinates are meant to replace the ones
providing accurate geographic coordinates. As a transitional solution, in v1.5
of the submission template, both the set of coordinates are requested. The CRS
(filed "J") should describe the reference frame and coordinates system and
reference epoch for the Cartesian coordinates. The geographic coordinates are
expected to share the same reference frame and CRS epoch.

:Field ID:
    ``lon``
:Units:
    decimal deg
:Required:
    mandatory
:Validity range:
    -180 <= longitude <= 180


*********
Elevation
*********

Accurate value of the height of the target measured during the survey according
to the Coordinate Reference System (CRS) documented in the "Coordinate Reference
System (or EPSG)" field.

The fields related to Cartesian coordinates are meant to replace the ones
providing accurate geographic coordinates. As a transitional solution, in v1.5
of the submission template, both the set of coordinates are requested. The CRS
(filed "J") should describe the reference frame and coordinates system and
reference epoch for the Cartesian coordinates. The geographic coordinates are
expected to share the same reference frame and CRS epoch.

:Field ID:
    ``elevation``
:Units:
    m
:Required:
    mandatory
:Validity range:
    --


**********************
Cartesian x coordinate
**********************

Accurate value of the x (Cartesian coordinate) measured during the survey
expressed in meters according to the Coordinate Reference System (CRS)
documented in the "Coordinate Reference System (or EPSG)" field.

The fields related to Cartesian coordinates are meant to replace the ones
providing accurate geographic coordinates. As a transitional solution, in v1.5
of the submission template, both the set of coordinates are requested. The CRS
(filed "J") should describe the reference frame and coordinates system and
reference epoch for the Cartesian coordinates. The geographic coordinates are
expected to share the same reference frame and CRS epoch.

:Field ID:
    ``x``
:Units:
    m
:Required:
    mandatory
:Validity range:
    --


**********************
Cartesian y coordinate
**********************

Accurate value of the longitude measured during the survey expressed in decimal
degrees according to the Coordinate Reference System (CRS) documented in the
"Coordinate Reference System (or EPSG)" field.

The fields related to Cartesian coordinates are meant to replace the ones
providing accurate geographic coordinates. As a transitional solution, in v1.5
of the submission template, both the set of coordinates are requested. The CRS
(filed "J") should describe the reference frame and coordinates system and
reference epoch for the Cartesian coordinates. The geographic coordinates are
expected to share the same reference frame and CRS epoch.

:Field ID:
    ``y``
:Units:
    m
:Required:
    mandatory
:Validity range:
    --


**********************
Cartesian z coordinate
**********************

Accurate value of the height of the target measured during the survey according
to the Coordinate Reference System (CRS) documented in the "Coordinate Reference
System (or EPSG)" field.

The fields related to Cartesian coordinates are meant to replace the ones
providing accurate geographic coordinates. As a transitional solution, in v1.5
of the submission template, both the set of coordinates are requested. The CRS
(filed "J") should describe the reference frame and coordinates system and
reference epoch for the Cartesian coordinates. The geographic coordinates are
expected to share the same reference frame and CRS epoch.

:Field ID:
    ``z``
:Units:
    m
:Required:
    mandatory
:Validity range:
    --


*****************
Position accuracy
*****************

Position accuracy of the survey. Please note that the accuracy is always
expressed in cm even if the latitude and longitude are provided in decimal
degrees.

:Field ID:
    ``position_accuracy``
:Units:
    cm
:Required:
    mandatory
:Validity range:
    > 0


***************************
Coordinate Reference System
***************************

Coordinate reference system provided as WKT string or EPSG code in the form
"epsg:4979". For dynamic reference frames it is mandatory to provide the
reference epoch. In case of dynamic reference frames it is recommended to
express the coordinates w.r.t. to a common time reference having an EPSG code
(e.g. ITRF2020 - EPSG:9989) and provide the velocity parameters (see columns H,
I and J) used for the conversion from the epoch of the measurement to the
reference epoch.

:Field ID:
    ``crs``
:Units:
    WKT or EPSG
:Required:
    mandatory
:Validity range:
    --


**************
CRS X velocity
**************

For dynamic reference frames this parameter shall indicate the X component of
the CRS velocity valid for the measurement epoch. For non dynamic reference
frames the field shall be set to 0 (zero).

Note: the conversion from mm/year to m/s should assume 1 year =  365.25 days

:Field ID:
    ``crs_vx``
:Units:
    mm/year
:Required:
    mandatory
:Validity range:
    --


**************
CRS Y velocity
**************

For dynamic reference frames this parameter shall indicate the Y component of
the CRS velocity valid for the measurement epoch. For non dynamic reference
frames the field shall be set to 0 (zero).

Note: the conversion from mm/year to m/s should assume 1 year =  365.25 days

:Field ID:
    ``crs_vy``
:Units:
    mm/year
:Required:
    mandatory
:Validity range:
    --


**************
CRS Z velocity
**************

For dynamic reference frames this parameter shall indicate the Z component of
the CRS velocity valid for the measurement epoch. For non dynamic reference
frames the field shall be set to 0 (zero).

Note: the conversion from mm/year to m/s should assume 1 year =  365.25 days

:Field ID:
    ``crs_vz``
:Units:
    mm/year
:Required:
    mandatory
:Validity range:
    --


***********************
Boresight azimuth angle
***********************

Boresight azimuth angle describing the calibrator orientation.

Please refer to the "definitions" sheet for a detailed description of the
conventions.

:Field ID:
    ``boresight_azimuth_angle``
:Units:
    decimal deg
:Required:
    mandatory if pointing mode is not AUTOMATIC
:Validity range:
    0 <= boresight_azimuth_angle < 360


*************************
Boresight elevation angle
*************************

Boresight elevation angle describing the calibrator orientation.

Please refer to the "definitions" sheet for a detailed description of the
conventions.

:Field ID:
    ``boresight_boresight_angle``
:Units:
    decimal deg
:Required:
    mandatory if pointing mode is not AUTOMATIC
:Validity range:
    0 <= boresight_boresight_angle <= 90


****
Tilt
****

Tilt angle describing the calibrator orientation.

Please refer to the "definitions" sheet for a detailed description of the
conventions.

This parameter is relevant, e.g. for active transponders, to check the alignment
of the polarization planes.

For trihedral reflectors it is not relevant and can be set to zero.

:Field ID:
    ``tilt_angle``
:Units:
    decimal deg
:Required:
    mandatory if pointing mode is not AUTOMATIC
:Validity range:
    0 <= tilt_angle < 360


*****************
Pointing accuracy
*****************

Accuracy of the calibrator orientation information.

:Field ID:
    ``pointing_accuracy``
:Units:
    decimal deg
:Required:
    mandatory
:Validity range:
    >= 0


*****
Fence
*****

Field used to indicate the presence of a fence protecting the calibrator.

:Field ID:
    ``fence``
:Units:
    --
:Required:
    mandatory
:Validity range:
    Possible values:

    - Y
    - N


******************
Measurement method
******************

Measurement method(s) used during the survey. Example: "GNSS".

:Field ID:
    ``measurement_method``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*************
Offset method
*************

Method used during the survey to determine the offset of the calibrator phase
center w.r.t. the measured position.

:Field ID:
    ``offset_method``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*******************
Applied corrections
*******************

Field used to document the correction applied to the measurement to provide the
final survey result. E.g. solid Earth tides corrections or plate motion
corrections.

:Field ID:
    ``applied_corrections``
:Units:
    --
:Required:
    mandatory for geometry and instrument
:Validity range:
    --


*************************
GNSS measurement duration
*************************

Duration of the GNSS measurement performed during the survey.

:Field ID:
    ``gnss_measurement_duration``
:Units:
    hh:mm:ss
:Required:
    mandatory for geometry and instrument
:Validity range:
    --


**********
Photo link
**********

Link to an URL containing the photo of the calibrator. If the photo is provided
as a file attached to the submission template then this field should be filled
with the filename of the relevant file. Once uploaded into SARCalNet the
filename will be replaced automatically with a proper URL.

:Field ID:
    ``photo_link``
:Units:
    --
:Required:
    optional
:Validity range:
    --


*************
Status report
*************

Any relevant information of regarding observations, standard maintenance or
corrective actions performed during the survey.

:Field ID:
    ``report_status``
:Units:
    --
:Required:
    optional
:Validity range:
    --
