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

This field must be filled with one of the values defined in the "dt" sheet.

:Field ID:
    ``target_id``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*******************
Start Survey Period
*******************

Date at which the survey started.

Date expressed in ISO format (UTC).

:Field ID:
    ``survey_start``
:Units:
    YYYY-MM-DD
:Required:
    mandatory
:Validity range:
    --


******************
Stop Survey Period
******************

Date at which the survey ended.

Date expressed in ISO format (UTC).

:Field ID:
    ``survey_stop``
:Units:
    YYYY-MM-DD
:Required:
    mandatory
:Validity range:
    --


*******
Mission
*******

Name of the mission for which data is provided.

This field should include the "mission identifier" as defined in the CEOS
database [1] and, in case the mission has multiple payloads, the sensor
identifier.

[1] https://database.eohandbook.com/database/missionindex.aspx

:Field ID:
    ``mission``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*****************
Carrier Frequency
*****************

Central frequency of the SAR in GHz.

:Field ID:
    ``carrier_frequency``
:Units:
    GHz
:Required:
    mandatory
:Validity range:
    > 0


********************
Polarization Channel
********************

Available polarization channels for the data acquired by "Mission".

None: the "instrument polarization mode" (e.g. DH or DV for Sentinel-1 or QP for
quad-pol acquisitions) shall be reported in column "R" (Acquisition Mode).

:Field ID:
    ``polarizations``
:Units:
    --
:Required:
    mandatory
:Validity range:
    Possible values:
    - HH: co-polar H
    - HV: cross-polar HV
    - VH: cross-polar VH
    - VV: co-polar V
    - CLH: Circular Left H
    - CLV: Circular Left V
    - CRH: Circular Right H
    - CRV: Circular Right V


********************
UTC Observation Time
********************

The scene is typically observed at a specific UTC time for a specific "Relative
orbit".

This field is mostly aimed at allowing the identification of the product in the
catalogues.

:Field ID:
    ``observation_time``
:Units:
    HH:MM
:Required:
    mandatory
:Validity range:
    --


**********************
Local Observation time
**********************

The scene is typically observed at a specific local time for a specific
"Relative orbit".

The RCS of distributed targets could slightly depend on the local time.

:Field ID:
    ``local_observation_time``
:Units:
    HH:MM
:Required:
    optional
:Validity range:
    --


*********************
Incidence Angle Range
*********************

Range of incidence angles expressed in decimal degrees in the form: "min_angle -
max_angle".

:Field ID:
    ``incidence_angle_range``
:Units:
    "min - max", in decimal deg
:Required:
    mandatory
:Validity range:
    --


****************************
Backscatter coefficient type
****************************

The backscatter coefficient can be normalized in different ways. For distributed
targets typically gamma or sigma are used.

Moreover the normalization can be performed using different reference surfaces
(e.g. ellipsoid or DEM).

This field shall indicates for which kind of backscatter coefficient the
information (mean and std) is provided.

Note: details about the reference surface DEM or ellipsoid (including possible
mean height above the ellipsoid) should be specified in column M: "Reference
Surface"

:Field ID:
    ``backscatter_coefficient_type``
:Units:
    --
:Required:
    mandatory
:Validity range:
    Possible values:

    - gamma_0_e: gamma nought normalized w.r.t. the ellipsoid
    - gamma_0_t: gamma nought normalized w.r.t. the terrain (DEM)
    - sigma_0_e: sigma nought normalized w.r.t. the ellipsoid
    - sigma_0_t: sigma nought normalized w.r.t. the terrain (DEM)


****************************
Mean Backscatter Coefficient
****************************

Mean value of the backscatter coefficient expressed in dB.

The mean is intended over all the valid samples both in a spatial sense (the
entire valid area, i.e. excluding the masked regions) and in temporal sense.
The temporal span should match "Start Survey Period" and "End Survey Period".

The backscatter normalization with local contributing area is recommended.

:Field ID:
    ``backscatter_coeff_mean``
:Units:
    dB
:Required:
    mandatory
:Validity range:
    --


******************************************
Backscatter Coefficient Standard Deviation
******************************************

Standard deviation of the backscatter coefficient expressed in dB.

The standard deviation is intended over all the valid samples both in a spatial
sense (the entire valid area, i.e. excluding the masked regions) and in temporal
sense. The temporal span should match "Start Survey Period" and "End Survey
Period".

The backscatter normalization with local contributing area is recommended.

:Field ID:
    ``backscatter_coeff_std``
:Units:
    dB
:Required:
    mandatory
:Validity range:
    --


*****************
Reference Surface
*****************

Reference surface used for the backscatter normalization.

It can be a Digital Elevation Model (in which case the ID, posting and version
should be indicated), a geoid (in which case ID and version should be indicated)
or one of the, possibly inflated, standard ellipsoids (in this case the ID and
if applicable the reference height above the standard ellipsoid should be
indicated).

:Field ID:
    ``reference_surface``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*******
Samples
*******

Number of acquisitions used for the estimation of the mean and std of the
normalized backscattering coefficient.

:Field ID:
    ``samples``
:Units:
    --
:Required:
    mandatory
:Validity range:
    > 0


**************
Relative Orbit
**************

Relative orbit number for which data over the target are available for
"Mission".

:Field ID:
    ``relative_orbit``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


***************
Orbit direction
***************

Indicates whether the acquisition happens in the ascending or descending part of
the orbit.

:Field ID:
    ``orbit_dir``
:Units:
    --
:Required:
    mandatory
:Validity range:
    Possible values:

    - ASC
    - DES


*********
Look side
*********

Indicate the side of the antenna pointing w.r.t. to the flight direction during
the side looking SAR acquisition.

:Field ID:
    ``look_side``
:Units:
    --
:Required:
    mandatory
:Validity range:
    Possible values:

    - LEFT
    - RIGHT


****************
Acquisition Mode
****************

Instrument acquisition mode.

Note: information about which polarizations are acquired should be also reported
in this field. E.g. "IW DH" for Sentinel-1.

:Field ID:
    ``acquisition_mode``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*******
Beam ID
*******

Radar beam identifier.

:Field ID:
    ``beam_id``
:Units:
    --
:Required:
    mandatory
:Validity range:
    --


*******************
Scene identifier(s)
*******************

Comma separated list of scene identifiers.

A scene identifier is a mission-specific identifier univocally associated to a
specific area. E.g. Sentinel-1 uses BurstIDs.

:Field ID:
    ``scene_ids``
:Units:
    --
:Required:
    optional
:Validity range:
    --


*********
Query URL
*********

URL to the data catalogue that selects only the relevant data described in this
row.

:Field ID:
    ``query_url``
:Units:
    --
:Required:
    optional
:Validity range:
    --
