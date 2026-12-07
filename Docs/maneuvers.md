# Maneuvers in Simscape Vehicle Templates

This guide summarizes the maneuver selectors in `sm_car_config_maneuver.m`. Different selectors can 
share one source file.

## Contents

[Selecting a maneuver](#selecting-a-maneuver) | [Open loop](#open-loop-maneuvers) | 
[Closed loop](#closed-loop-maneuvers) | [Driver overrides](#maneuvers-with-driver-overrides) | 
[How configuration works](#how-configuration-works) | [Source files](#source-files)

## Selecting a maneuver

Choose a maneuver in the configuration app, or configure a loaded vehicle model using:

```matlab
sm_car_config_maneuver('sm_car', 'double lane change');
```

## Maneuver catalog

The tables separate open-loop commands, closed-loop trajectory following, and maneuvers with explicit 
driver overrides. The categories are mutually exclusive. Drive-cycle presets are listed under closed loop 
because their configuration uses the closed-loop driver. The Mallory Park obstacle preset is listed under 
overrides because it enables a scene/obstacle override, although it does not enable the same driver-command 
override block as the other entries. Stop times are configured upper limits, and may be superseded by 
termination checks.  If Stop Time is Derived, the stop time is calculated and varies by vehicle type.

### Open-loop maneuvers

| Maneuver selector | Driver mode | Road/scene preset | Stop time (s) | Purpose | Maneuver data source file |
|---|---|---|---:|---|---|
| `crg plateau` | Open loop | CRG Plateau | 30 | Up and down a plateau. | `sm_car_maneuverdata_accel_nobrake.m` |
| `default` | Open loop | Plane Grid | 40 | Wide open throttle, braking. | `sm_car_maneuverdata_wot_braking.m` |
| `ice patch` | Open loop | Ice Patch | 20 | Low-friction surface. | `sm_car_maneuverdata_ice_patch.m` |
| `knc` | Open loop | KnC | 192 | Knc maneuver. | `sm_car_maneuverdata_knc.m` |
| `low speed steer` | Open loop | Plane Grid | 40 | Left-and-right steer with braking. | `sm_car_maneuverdata_low_speed_steer.m` |
| `none` | Open loop | Plane Grid | 40 | No inputs. | `sm_car_maneuverdata_none.m` |
| `plateau z only` | Open loop | Plateau Z Only | 30 | Plateau with no slope. | `sm_car_maneuverdata_accel_nobrake.m` |
| `rdf plateau` | Open loop | RDF Plateau | 30 | Plateau defined using RDF. | `sm_car_maneuverdata_accel_nobrake.m` |
| `testrig 4 post cycle 1` | Open loop | Testrig 4 Post | Derived | Simple test cycle. | `sm_car_maneuverdata_none.m` |
| `testrig 4 post data` | Open loop | Testrig 4 Post | Derived | Test cycle from input data. | `sm_car_maneuverdata_testrig4Post_randFreqLim.m` |
| `turn` | Open loop | Plane Grid | 40 | Left or right turn with braking. | `sm_car_maneuverdata_turn.m` |
| `wot braking` | Open loop | Plane Grid | 40 | WOT and braking. | `sm_car_maneuverdata_wot_braking.m` |

### Closed-loop maneuvers

| Maneuver selector | Driver mode | Road/scene preset | Stop time (s) | Purpose | Maneuver data source file |
|---|---|---|---:|---|---|
| `constant radius closed-loop` | Closed loop | Constant Radius | 25 | Constant radius closed-loop maneuver. | `sm_car_maneuverdata_constant_radius_cl.m` |
| `crg custom` | Closed loop | CRG Custom | 200 | For custom test. | `sm_car_maneuverdata_crg_custom.m` |
| `crg custom f` | Closed loop | CRG Custom F | 200 | For custom test with no elevation. | `sm_car_maneuverdata_crg_custom_f.m` |
| `crg hockenheim` | Closed loop | CRG Hockenheim | 400 | Hockenheim ring. | `sm_car_maneuverdata_crg_hockenheim.m` |
| `crg hockenheim f` | Closed loop | CRG Hockenheim F | 400 | Hockenheim with no elevation. | `sm_car_maneuverdata_crg_hockenheim_f.m` |
| `crg kyalami` | Closed loop | CRG Kyalami | 280 | Kyalami test track. | `sm_car_maneuverdata_crg_kyalami.m` |
| `crg kyalami f` | Closed loop | CRG Kyalami F | 280 | Kyalami test track no elevation. | `sm_car_maneuverdata_crg_kyalami_f.m` |
| `crg mallory park` | Closed loop | CRG Mallory Park | 200 | Mallory Park test track. | `sm_car_maneuverdata_crg_mallory_park.m` |
| `crg mallory park f` | Closed loop | CRG Mallory Park F | 200 | Mallory Park no elevation. | `sm_car_maneuverdata_crg_mallory_park_f.m` |
| `crg nurburgring n` | Closed loop | CRG Nurburgring N | 1134 | Nurburgring. | `sm_car_maneuverdata_crg_nurburgring_n.m` |
| `crg nurburgring n f` | Closed loop | CRG Nurburgring N F | 1140 | Nurburgring no elevation. | `sm_car_maneuverdata_crg_nurburgring_n_f.m` |
| `crg pikes peak` | Closed loop | CRG Pikes Peak | 1485 | Pikes Peak driving up. | `sm_car_maneuverdata_crg_pikes_peak.m` |
| `crg pikes peak down` | Closed loop | CRG Pikes Peak | 1485 | Pikes Peak driving down. | `sm_car_maneuverdata_crg_pikes_peak.m` |
| `crg rough road` | Closed loop | CRG Rough Road | 34 | Rough Road. | `sm_car_maneuverdata_rdf_rough_road.m` |
| `crg suzuka` | Closed loop | CRG Suzuka | 310 | Suzuka test track. | `sm_car_maneuverdata_crg_suzuka.m` |
| `crg suzuka f` | Closed loop | CRG Suzuka F | 310 | Suzuka test track no elevation. | `sm_car_maneuverdata_crg_suzuka_f.m` |
| `double lane change` | Closed loop | Double Lane Change | 100 | Double lane change. | `sm_car_maneuverdata_double_lane_change.m` |
| `double lane change iso3888` | Closed loop | Double Lane Change ISO3888 | 35 | Double lane change iso3888. | `sm_car_maneuverdata_double_lane_change_iso3888.m` |
| `drive cycle ftp75` | Drive cycle | Plane Grid | 900 | Drive Cycle FTP75. | `sm_car_maneuverdata_drivecycle.m` |
| `drive cycle urbancycle1` | Drive cycle | Plane Grid | 195 | Drive Cycle simple. | `sm_car_maneuverdata_drivecycle.m` |
| `elk test` | Closed loop | Elk Test | 100 | Custom double lane change. | `sm_car_maneuverdata_elk_test.m` |
| `gs grid surface bumptrpz` | Closed loop | GS Grid Surface | 25 | Drive over trapezoidal bump. | `sm_car_maneuverdata_straight_constant_speed_12_50.m` |
| `gs grid surface flat` | Closed loop | GS Grid Surface | 30 | Flat Grid Surface. | `sm_car_maneuverdata_straight_constant_speed_12_50.m` |
| `gs uneven road` | Closed loop | GS Uneven Road | 100 | Austrian test track. | `sm_car_maneuverdata_gs_uneven_road.m` |
| `mallory park` | Closed loop | Track Mallory Park | 200 | Mallory Park custom. | `sm_car_maneuverdata_track_mallory_park.m` |
| `mallory park ccw` | Closed loop | Track Mallory Park | 200 | Mallory Park custom, counterclockwise. | `sm_car_maneuverdata_track_mallory_park.m` |
| `mcity` | Closed loop | MCity | 50 | Drive through MCity facility. | `sm_car_maneuverdata_mcity.m` |
| `rdf rough road` | Closed loop | RDF Rough Road | 34 | Rough Road defined using RDF. | `sm_car_maneuverdata_rdf_rough_road.m` |
| `rough road z only` | Closed loop | Rough Road Z Only | 34 | Rough Road with no slope. | `sm_car_maneuverdata_rdf_rough_road.m` |
| `skidpad` | Closed loop | Skidpad | 100 | Formula Student figure 8. | `sm_car_maneuverdata_skidpad.m` |
| `slalom` | Closed loop | Slalom | 25 | Slalom. | `sm_car_maneuverdata_slalom.m` |
| `straight constant speed` | Closed loop | Road Two Lane | 25 | Straight constant speed. | `sm_car_maneuverdata_straight_constant_speed_12_50.m` |
| `trailer disturbance` | Closed loop | Road Two Lane | 25 | Straight with wind disturbance. | `sm_car_maneuverdata_straight_constant_speed_12_50.m` |

### Maneuvers with driver overrides

| Maneuver selector | Driver mode | Road/scene preset | Stop time (s) | Purpose | Maneuver data source file |
|---|---|---|---:|---|---|
| `coastdown` | Closed loop | Plane Grid | Derived | Coast to zero from target speed. | `sm_car_maneuverdata_coastdown.m` |
| `fishhook` | Closed loop | Plane Grid | Derived | Fishhook. | `sm_car_maneuverdata_fishhook.m` |
| `mallory park obstacle` | Closed loop | Mallory Park with traffic lights | 200 | Mallory park obstacle maneuver. | `sm_car_maneuverdata_track_mallory_park.m` |
| `parking` | Closed loop | Plane Grid | Derived | Zero and low-speed steering. | `sm_car_maneuverdata_parking.m` |
| `ramp steer` | Closed loop | Plane Grid | Derived | Parameterized ramp steer. | `sm_car_maneuverdata_ramp_steer.m` |
| `sine with dwell` | Closed loop | Plane Grid | Derived | Sine steering input with pause. | `sm_car_maneuverdata_sine_dwell.m` |

## How configuration works

`sm_car_config_maneuver(modelname, maneuver)` selects the vehicle initial state, maneuver data from `MDatabase`, driver parameters from `DDatabase` where applicable, road or scene, and termination criteria. The same maneuver-data file may serve several road variants or directions of travel.

## Special behavior

- **Default:** selects WOT braking on a plane grid and sets the variable-step solver.
- **Elk test, double lane change, and skidpad:** use a distance threshold based on `Maneuver.xMax.Value` to end the run.
- **Skidpad, constant-radius, and Suzuka:** enable a trajectory-point search window for self-crossing paths.
- **Parking, fishhook, coastdown, sine with dwell, and ramp steer:** enable a driver-command override for part of the maneuver, with stop time derived from maneuver data.
- **Mallory Park obstacle:** enables a separate obstacle/scene override rather than the driver-command override used above.
- **Trailer disturbance:** enables a wind disturbance using `sm_car_config_wind(modelname,0,1)`.
- **CRG circuits:** use `sm_car_scene_stl_create` to create scene geometry. The `f` variants are the same path but no elevation change.
- **Four-post test rig:** locks wheel spin and constrains yaw; **KnC:** constrains the vehicle body and locks wheel spin.
- **Height-only road variants:** use the `Road Surface Height` excitation, meaning vehicle does not have to resist gravity.

## Source files

- `sm_car_config_maneuver.m`: maneuver selector, driver mode, scene and termination logic.
- `sm_car_maneuverdata_*.m`: maneuver definitions, commands and trajectory references.
- `sm_car_import_maneuver_data.m`: imports/builds the maneuver database.
- `sm_car_gen_init_database.m`: initial-condition database.
- `sm_car_gen_driver_database.m`: closed-loop driver parameter database.
- `sm_car_config_road.m` and `sm_car_config_wind.m`: road and environmental settings.
- `sm_car_scene_stl_create.m`: creates scene geometry for applicable CRG roads.

## More Resources

- [Simscape Vehicle Templates Overview](https://www.mathworks.com/solutions/physical-modeling/simscape-vehicle-templates.html)
- [MATLAB Central File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/79484-simscape-vehicle-templates)
- [GitHub Repository](https://github.com/mathworks/Simscape-Vehicle-Templates)
