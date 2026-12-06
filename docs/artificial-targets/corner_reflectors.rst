#################
Corner Reflectors
#################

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

    - TP - for Transponders (active artificial targets).
      This also includes Polarimetric Active Radar Calibrators PARCs.
    - CR - for Corner Reflectors (passive artificial targets)


******************
Target description
******************

Description of the target type. E.g. "trihedral corner reflector", "dihedral
corner reflector", di-directional Compact Active Transponder (CAT),
"Polarimetric Active RADAR Calibrator (PARC) in P-band".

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


****************************
Approximate Latitude (WGS84)
****************************

Approximate latitude of the calibrator expressed in the WGS84 coordinate system
(EPSG:4979 or EPSG:4326). This field is mostly meant for visualization and to
support geographical DB queries. The accurate target coordinates expressed in a
proper reference system are provided in the survey sheet.

:Field ID:
    ``approx_lat``
:Units:
    decimal deg
:Required:
    mandatory
:Validity range:
    -90 <= latitude <= 90


*****************************
Approximate Longitude (WGS84)
*****************************

Approximate longitude of the calibrator expressed in the WGS84 coordinate system
(EPSG:4979 or EPSG:4326). This field is mostly meant for visualization and to
support geographical DB queries. The accurate target coordinates expressed in a
proper reference system are provided in the survey sheet.

:Field ID:
    ``approx_lon``
:Units:
    decimal deg
:Required:
    mandatory
:Validity range:
    -180 <= longitude <= 180


*********************
Approximate elevation
*********************

Approximate elevation of the calibrator with respect to the WGS84 standard
ellipsoid (EPSG:4979). This field is mostly meant for visualization and to
support geographical DB queries. The accurate target coordinates expressed in a
proper reference system are provided in the survey sheet.

:Field ID:
    ``approx_h``
:Units:
    m
:Required:
    mandatory
:Validity range:
    --


***********************************
Approximate Boresight Azimuth angle
***********************************

Approximate azimuth angle of the boresight direction of the calibrator.

Note: in case of remotely controlled CRs the parking orientation can be
provided.

:Field ID:
    ``approx_boresight_azimuth_angle``
:Units:
    decimal deg
:Required:
    mandatory if pointing mode is not AUTOMATIC
:Validity range:
    0 <= approx_boresight_azimuth_angle < 360


*************************************
Approximate Boresight Elevation angle
*************************************

Approximate elevation angle of the boresight direction of the calibrator.

Note: in case of remotely controlled CRs the parking orientation can be
provided.

:Field ID:
    ``approx_boresight_elevation_angle``
:Units:
    decimal deg
:Required:
    mandatory if pointing mode is not AUTOMATIC
:Validity range:
    0 <= approx_boresight_elevation_angle <= 90


*****************
Primary direction
*****************

The primary direction of the target is meant to provide information about the
visibility of the target in ascending or descending passes of the satellite
(assuming a polar orbit).

:Field ID:
    ``primary_direction``
:Units:
    --
:Required:
    mandatory if pointing mode is not AUTOMATIC
:Validity range:
    Possible values:

    - EAST
    - WEST


**************
Alignment mode
**************

The alignment of a target can be done with different strategies.

In FIXED alignment mode, the target is pointed to a direction and kept fixed.
This category also covers the cases in which a re-pointing is done after a
(relatively) long time in coincidence of a maintenance or survey activity.

In AUTOMATIC alignment mode, the target is automatically aligned for the planned
passes and then moved back to a parking position. In the parking position the
target is not visible.

:Field ID:
    ``alignment_mode``
:Units:
    --
:Required:
    mandatory
:Validity range:
    Possible values:

    - FIXED
    - AUTOMATIC


***********
Side length
***********

The length of the side of a passive reflector, together with the information
provided in the "Target description" field (e.g. dihedral or trihedral CR) can
be used to infer a gross estimation of the RCS in different frequency bands.

The field shall be set to N/A for active targets.

:Field ID:
    ``size_length``
:Units:
    m
:Required:
    mandatory for passive targets
:Validity range:
    >0


**********
Photo link
**********

Link to an URL contain the photo of the calibrator. If the photo are provided as
files attached to the submission template, then this field should be filled with
the filename of the relevant file. Once uploaded into SARCalNet the filename
will be replaced automatically with a proper URL.

:Field ID:
    ``photo_link``
:Units:
    --
:Required:
    optional
:Validity range:
    --


***********
Operational
***********

This field is used to indicate whenever the specific calibrator is actively
maintained or, in any case, usable at the time of the submission of the
information to SARCalNet. When a calibrator becomes, for any reason, no longer
usable the updated information should be submitted to SARCalNet. In any case the
record of the calibrator stays in the SARCalNet database to allow the use of th
calibrator itself with historical SAR data.

:Field ID:
    ``operational``
:Units:
    --
:Required:
    mandatory
:Validity range:
    Possible values:

    - Y
    - N


************
Manufacturer
************

Name of the manufacturer of the calibrator (active or passive)

:Field ID:
    ``manufacturer``
:Units:
    --
:Required:
    optional
:Validity range:
    --


*****************
Purpose of target
*****************

Comma separated list of possible uses for which the calibrator has been designed
and installed. It could be, e.g., "geometric calibration", "absolute radiometric
calibration", "antenna pattern characterization", etc.

:Field ID:
    ``purpose``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*************
Reference RCS
*************

The reference RCS value of the calibrator. For passive calibrators the RCS is
typically characterized in laboratory before the installation. The RCS
information shall be complemented with information about the measurement
conditions: sensor/method, accuracy of the measurement, boresight angle,
wavelength and bandwidth (see other columns in this spreadsheet).

:Field ID:
    ``rcs``
:Units:
    dBm2
:Required:
    mandatory for radiometry
:Validity range:
    --


********************************
Reference RCS measurement sensor
********************************

Sensor/method used to measure the reference RCS value of the calibrator. For
passive calibrators the RCS is typically characterized in laboratory before the
installation. The RCS information shall be complemented with information about
the measurement conditions: sensor/method, accuracy of the measurement,
boresight angle, wavelength and bandwidth (see other columns in this
spreadsheet).

:Field ID:
    ``rcs_measurement_conditions``
:Units:
    --
:Required:
    mandatory for radiometry
:Validity range:
    --


*******************************************
Reference RCS measurement expected accuracy
*******************************************

Expected accuracy of  the reference RCS value of the calibrator. For passive
calibrators the RCS is typically characterized in laboratory before the
installation. The RCS information shall be complemented with information about
the measurement conditions: sensor/method, accuracy of the measurement,
boresight angle, wavelength and bandwidth (see other columns in this
spreadsheet).

Note: according to FRM principles this field should be mandatory for radiometry.
The requirement is currently relaxed to "optional" because, in practice, it is
technically extremely difficult to determine the RCS uncertainty of big passive
reflectors.

:Field ID:
    ``reference_rcs_accuracy``
:Units:
    dB
:Required:
    optional (strongly recommended for radiometry)
:Validity range:
    --


*****************************************
Reference RCS measurement boresight angle
*****************************************

Boresight angle use dto obtain the reference RCS measurement of the calibrator.
For passive calibrators the RCS is typically characterized in laboratory before
the installation. The RCS information shall be complemented with information
about the measurement conditions: sensor/method, accuracy of the measurement,
boresight angle, wavelength and bandwidth (see other columns in this
spreadsheet).

:Field ID:
    ``reference_rcs_boresight_angle``
:Units:
    decimal deg
:Required:
    mandatory for radiometry
:Validity range:
    --


************************************
Reference RCS measurement wavelength
************************************

Wavelength at which the reference RCS value of the calibrator has been measured.
For passive calibrators the RCS is typically characterized in laboratory before
the installation. The RCS information shall be complemented with information
about the measurement conditions: sensor/method, accuracy of the measurement,
boresight angle, wavelength and bandwidth (see other columns in this
spreadsheet).

:Field ID:
    ``reference_rcs_wavelength``
:Units:
    m
:Required:
    mandatory for radiometry
:Validity range:
    > 0


***********************************
Reference RCS measurement bandwidth
***********************************

Bandwidth of the signal used to measure the reference RCS value of the
calibrator. For passive calibrators the RCS is typically characterized in
laboratory before the installation. The RCS information shall be complemented
with information about the measurement conditions: sensor/method, accuracy of
the measurement, boresight angle, wavelength and bandwidth (see other columns in
this spreadsheet).

:Field ID:
    ``reference_rcs_bandwidth``
:Units:
    Hz
:Required:
    mandatory for radiometry
:Validity range:
    > 0


*********************************
RCS accuracy determination method
*********************************

Method used to derive the accuracy of the reference RCS value of the calibrator.
For passive calibrators the RCS is typically characterized in laboratory before
the installation. The RCS information shall be complemented with information
about the measurement conditions: sensor/method, accuracy of the measurement,
boresight angle, wavelength and bandwidth (see other columns in this
spreadsheet).

:Field ID:
    ``rcs_accuracy_determination``
:Units:
    --
:Required:
    mandatory if RCS accuracy is provided
:Validity range:
    --


*********************************
RCS angle dependency availability
*********************************

This field is used to communicate the availability of measurements or models for
the RCS values as a function of the observation angle. This fields only document
the availability or not of the information. The information itself, if
available, will be provided in the proper form in the page dedicated to the
calibration site in SARCalNet or made available directly by the calibration site
maintainer.

:Field ID:
    ``rcs_angle_dependency_availability``
:Units:
    --
:Required:
    mandatory for radiometry
:Validity range:
    Possible values:

    - Y
    - N


****************
Electronic delay
****************

Delay introduced by the device in re-transmitting the received echo.

The electronic delay have to be taken into account in the computation of the
geo-location of the target.

It is mostly relevant for active devices and shall be set to zero for passive
devices.

:Field ID:
    ``electronic_delay``
:Units:
    s
:Required:
    mandatory for active devices
:Validity range:
    --


*************************
Electronic delay accuracy
*************************

Three sigma accuracy of the electronic delay.

Shall be set to zero for passive targets.

:Field ID:
    ``electronic_delay_accuracy``
:Units:
    s
:Required:
    mandatory for active devices
:Validity range:
    --


***********
Composition
***********

Composition of the calibrator (mostly relevant for passive devices). The
composition is one of the parameter that determine the RCS or the suitability of
the decide at different frequency bands. Example: "0.125" Aluminum Alloy 5052
H32"

:Field ID:
    ``composition``
:Units:
    --
:Required:
    optional
:Validity range:
    --


*****************************
Characterization of reflector
*****************************

Characteristics of the calibrator material or construction (mostly relevant for
passive devices). The information is relevant for the determination of the RCS
or of the suitability of the device at different frequency bands. Example:
"perforated sheets with staggered round holes of size 0.188"

:Field ID:
    ``characterization``
:Units:
    --
:Required:
    optional
:Validity range:
    --
