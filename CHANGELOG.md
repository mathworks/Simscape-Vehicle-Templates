# Changelog

All notable changes to **Simscape Vehicle Templates** are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). 
Release dates are written as `YYYY-MM`.

> **Compatibility:** Starting with version 3.0, Simscape Vehicle Templates requires 
MATLAB R2022a or later. Versions before 3.0 are compatible with MATLAB R2018b through R2024a.

## [5.1] - 2026-12
### Changed
1. Added "Open in MATLAB Online" button to README.md

## [5.0] - 2026-12

### Added
1. Markdown files for [FAQ](Docs/FAQ.md), [Suspension Modeling](Docs/suspension-modeling.md), [Maneuvers](Docs/maneuvers.md)

### Changed
1. **Suspension linkage names and variant labels changed.**  Naming convention accommodates 
attachment points for spring, damper, and anti-roll bar. See [Suspension Modeling](Docs/suspension-modeling.md) for details.
1. Updated mask images for suspension linkages
1. Version history info moved to CHANGELOG.md


## [4.13] - 2026-07

### Added
1. Asymmetric springs, dampers have unique force parameters.
1. Testrig for Air Oil Piston Spring.
1. Offroad Vehicle Dynamics exercises.

### Changed
1. Red vehicle (closed-loop pose target visual) can be turned off.

### Fixed
1. Maneuver block can handle trajectories exactly along +y and -y.
1. Fixed Fuel Cell 1D vehicle.
1. Fixed force application axis of "External Force and Torque WC" in sm_car_testrig_utilities_lib.slx.
1. Fixed steering column shafts in Pitman Arm cross steering with wheel actuation.

## [4.12] - 2026-07

### Added
1. Parameterized grid surface as Scene.
1. Trapezoidal bump maneuver.
1. Elk test maneuver with ice patch.
1. Parking maneuver.
1. Optimization example for minimizing rack force.
1. Bushing forces and deflections to logged signals.
1. Damping coefficient to steering rack.
1. Steering wheel actuator torque measurements.
1. Nonlinear asymmetrical spring variant.
1. Code to convert vehicle data structure to MATLAB code.

### Changed
1. Nonlinear spring force may have force preload, extension must be 0 at design position.
1. Changed friction coefficient scaling definition to lookup table.

### Fixed
1. Fixed tire parameterization (removed unused Mass, Inertia parameters; sOffset used in mask)

## [4.11] - 2026-04

### Added
1. Suspension template MacPherson with split lower arm.
1. Suspension template Panhard Rod with no steering.
1. Steering template with independent position commands for steering wheel and rack. 
Suitable for determining requirements for steer-by-wire control systems.
1. Roll center calculation with test scripts for half and full vehicle.
1. Test sequence to sweep jounce and steer motion for lookup table suspension.
1. Function output that summarizes measurements from KnC tests (sm_car_knc_calc_susp_metrics.m)

### Changed
1. Lookup table suspension uses 2D tables for kinematics, includes anti-roll bar behavior.
1. Half and quarter car testrigs adapted to handle case where wheel center height and tire radius are not the same.

### Fixed
1. Fixed suspension template Panhard Rod steering - symmetrical kinematic arm constraints.

## [4.10] - 2026-02

### Added
1. Lookup-table based kinematic suspension with compliance.
1. Lookup-table based steering, for use with Simple and LUT suspensions.
1. Hydropneumatic spring-damper in Springs subsystem
1. Two Trailing Arm with Panhard Rod suspension now accepts asymmetrical axle connections.
1. Suspension template 5 link, shock to lower center arm, non-steerable has optional bushings on all arm outboard connections to upright.
1. Drag Link steering permits non-vertical Pitman arm axis.
1. Option to omit damping in Dampers subsystem (not needed for Simple and LUT suspensions).
1. Kingpin Inclination (KPI) and caster angle parameters to Ackermann steering.
1. Calculate Suspension Metrics compatible with Simple Suspension.
1. Anti-roll bar with lever defined by 4 intermediate points.
1. Compatible with MF-Swift v2512.

### Changed
1. Presets for Simple suspension modified to have Springs and Dampers set to None 
(spring and damper forces contained in suspension subsystem). Affects 2-axle and 1-axle presets.

### Fixed
1. Fixed torque sensor placement on several driveline templates.

## [4.9] - 2026-02

### Added
1. Coastdown maneuver.
1. Two-axle driveline with open center differential.
1. Suspension template split lower arm, shock to front, anti-roll bar to damper.
1. Suspension template split lower arm, shock to rear, anti-roll bar to damper.
1. Suspension template 5 link, shock to lower center arm, non-steerable.

### Changed
1. Adjusted options for joint position targets in linkages and bushings.
1. Adjusted bushing field names in VDatabase for consistency.

### Fixed
1. Fixed generate sm_car_traj_gen_straight_constant_speed.m to avoid wrapping issue.

## [4.8] - 2025-12

### Added
1. Test models for bushings.
1. Powertrain configurations Ideal FWD, Ideal RWD, 1 and 2 motor Electric FWD, 
   Electric RWD, 1 and 2 motor Ideal 4WD, three motor.

### Changed
1. Re-architected bushing models, adding sleeve and shell geometry.
1. Updated option names in sm_car_vehcfg_setDrv() for consistency.
1. Updated option names in configuration app.

## [4.7] - 2025-11

### Added
1. Steer-by-wire steering template and test (rack position controlled by motor, torque feedback to driver)
1. Variable steering ratio template (rack position set by controller)
1. Damper with nonlinear coefficient and nonlinear endstops.
1. Suspension template split lower arm, shock to rear, anti-roll bar to upper Arm.

### Changed

1. Divided steering parameter sets in sm_car_data_Steer_Rack_Column.xlsx to separate Excel files for each steering template.
1. Renamed steering controller files and blocks (Steer_Control_Axle2_SpdRatioRear.slx, Steer_Control_Axle3_FixRatioRear.slx)

### Fixed
1. Fixed mirroring of bushings with radial and axial compliance.

### Removed
1. Removed unused custom unidirectional DC-DC converter.

## [4.6] - 2025-09

### Added
1. Damper with variable coefficient and nonlinear endstops.
1. Damper with variable force and nonlinear endstops.
1. Control options for damper in vehicle controls.
1. Maneuver "Testrig 4 Post Data" which controls posts with height vs. time signal.
1. Parameterized maneuver "Testrig 4 Post Cycle 1" which uses posts to test pitch, heave, roll, and bump.
1. Plot of wheel slip angle difference between front and rear axles (indicates oversteer/understeer)

### Changed
1. Renamed maneuver "Testrig 4 Post" to "Testrig 4 Post Cycle 1".
1. Improved roll metric calculations in KnC test.

## [4.5] - 2025-09

### Added
1. Solid axle, 4 trailing arm, Watts link suspension.
1. Variable damper option, with damping coefficient set by input signal.

### Changed
1. Many suspension parts centralized to libraries 
(Linkage_Arms.slx, Linkage_Uprights.slx, Susp_Components.slx)
1. Minor adjustments to Hamba Sedan driveline differential and driveshafts to avoid CV singularity.
1. Anti-roll bar droplink rod to lower rear arm now used in many vehicle presets 
(previously constrained by planar joint)


## [4.4] - 2025-08

### Added
1. Hyperlinks to quarter car testrigs for full set of KnC calculations.

### Changed
1. Moved functions for kinematics and compliance calculations.

## [4.3] - 2025-08

### Added
1. Solid axle, 2 trailing arm, Panhard rod, steerable suspension.
1. Solid axle, 2 trailing arm, A-arm, steerable suspension.
1. External bumpstop element, used in solid axle suspensions.
1. Drag link steering with Pitman arm, cross-steering model.
1. Drag link steering with actuator, cross-steering model.
1. Independent gain for rear steering (nRearAct).
1. Bearing to Twist Beam suspension.
1. Vehicle SUV Landy to Body and 3D plotter.

### Changed
1. Enabled bushings to be tuned in Fast Restart.
1. Longitudinal drivers are customizable, accounts for road friction and drag.
1. Vehicle initial speed set to maneuver trajectory speed for events with speed trajectory.
1. Compatible with MF-Swift v2406, v2412, v2506.

## [4.2] - 2025-06

### Fixed
1. Fixed capitalization in file names VehVisDataFSAE.mat, VehVisDataSedan.mat.

## [4.1] - 2025-06

### Added
1. Bushings with axial and torsional stiffness.
1. Bushings to MacPherson and Twist Arm suspensions.
1. Additional tests to KnC (force offset from contact patch, force at wheel center)
1. Visual elements for forces and torques in KnC test.
1. Simple UI for plotting results (2D)
1. Simple UI for plotting and animating results in 3D.
1. Optimization example (tune hardpoints to minimize roll angle in double lane change)
1. Added tests for parking maneuver, reverse driving double lane change maneuver.
1. Independently override commands for steering wheel, accelerator pedal, and brake pedal.

### Changed

1. Adjusted parameterized sedan profile to extend above driver, steering wheel.
1. Lateral drivers are customizable (Stanley and Pure Pursuit)
1. Function for visuals can update dimensions only (custom colors, opacities not overwritten)
1. KnC test on full vehicle supports Twist Arm and Live Axle suspensions (testrig_susp_knc.slx)
1. Optimization script can handle multiple performance metrics.
1. Sweep and optimization examples can handle any parameter, any axle.
1. Enhanced maneuver and driver so that vehicle can drive events in reverse.
1. Stop criteria uses lap counter to detect end of lap.

## [4.0] - 2025-05

### Added
1. Kinematics and Compliance test added to quarter, half, and full car models 
Includes roll, steering, lateral compliance, longitudinal compliance tests.
1. 47 metrics reported from KnC tests.
1. Suspension linkage with pushrod (steer, no steer)
1. Suspension linkage split lower arm, shock to front, anti-roll bar to upright
1. Suspension linkage MacPherson added.
1. Suspension twist beam.
1. Fishhook event.
1. Ramp Steer event.
1. Sine with Dwell event.
1. Slalom event.
1. Bushing force law (3-axis translation independent)
1. Optional bushing connections added to anti-roll bar.
1. European-style 3-axle truck (Truck Rhuqa).

### Changed
1. Updated geometry and images for Hamba and Makhulu vehicles.
1. Alignment of wishbone joints handled within variant subsystems.
1. Shock spring preload can be specified by deformation or force (new parameter fPreload).
1. Adjustments to trailer disturbance, straightline maneuvers.

## [3.9] - 2025-02

### Added
1. Event GS Uneven Road to show Grid Surface to Magic Formula Tire (R2024b and higher)
1. Example to go from CRG to STL to grid surface data.

### Changed
1. Updated Longitudinal Driver model.

## [3.8] - 2025-02

### Added
1. Added 12 KnC metrics to testrig_quarter_car* models.

### Changed
1. Made path-following driver robust when traveling far inside of a sharp corner.

## [3.7] - 2024-11

### Changes
1. Minor fixes to suspension metrics, hyperlinks in testrig_quarter_car* models.

## [3.6] - 2024-11

### Added
1. Suspension Tester App for sweeping and optimizing hardpoint locations.

### Changed
1. Hardpoints in all suspensions can be tuned without recompiling (use Fast Restart).

### Fixed
1. Fixed settings for Interactive Driver (for use with XBox controller)

## [3.5] - 2024-11

### Changed
1. Renamed suspension "PushUA" to "Pullrod".

## [3.4] - 2024-10

### Added
1. Optional compliance elements to all inboard connections of suspension arms.
1. Bushing testrig to test linear, nonlinear, and nonlinear with hysteresis force laws.

## [3.3] - 2024-10

### Added
1. Suspension metrics (bump steer, caster, steering angle inclination, etc.)

### Changed
1. Toe and camber calculations suitable for left and right sides.

## [3.2] - 2024-10

### Added
1. Method to terminate simulation when vehicle distance along trajectory exceeds threshold.

### Changed
1. Improved trajectory follower with smoother transitions between segments.
1. Changed double lane change and skidpad maneuvers to stop when 
distance along trajectory exceeds threshold.
1. Adjusted initial conditions for Mallory Park, Mallory Park CCW.

### Fixed
1. Fixed data types for lap counter.

## [3.1] - 2024-09

### Added
1. Preset for pushrod 4 motor FSAE.
1. Quarter car testrigs, pushrod, and Hockenheim Flat to FSAE.

### Changed
1. Default maneuver is Hockenheim Flat for Formula Student model.
1. Quarter car testrigs and half car testrigs no longer reference VDatabase for sharing.

## [3.0] - 2024-09

***For versions 3.0 and higher, Simscape Vehicle Templates requires MATLAB R2022a or later.***

### Added
1. Formula Student body based on CAD.
1. Formula Student parameter set for standard double-wishbone suspension.
1. Example integrating Dynamic Scenario Designer.

### Changed
1. Using correct @Simulink filter for finding active variants.
1. Moved all source blocks out of sm_car_lib.slx (only contains links now).
1. Maneuver definitions now defined using MATLAB code (was Excel)
1. Mechanical connections to passengers pass through vehicle body.
1. Set CV Joints to use "Rotation Sequence" instead of "Quaternion" for internal state Eliminates need for "Primitive Bushing" in driveline and "Primitive Gimbal" in suspension Computationally more efficient.
1. Road height can be passed in as an external input for Simscape Multibody tire.
1. Eliminated reference project - Simscape Parts Library directly within project.

### Fixed
1. Fixed display battery cooling threshold (0 -> 0.5)
1. Fixed shutdown script to properly eliminate Custom_lib.slx.
1. Fixed opening and closing of UI to avoid errors when project is closed.
1. Fixed hp testrig.
1. Fixed optimization objective function in lap time optimization scripts. ## ## ##.

### Removed
1. Removed mask code and mask parameters to trigger variant changes Added sm_car_config_variants() to trigger externally as needed.
1. Removed mask code to set mask images.
1. Removed Contact Force Library Used Spatial Contact Force block instead.
1. Removed all internal test harnesses.

## [2.16] - 2024-04

### Changed
1. Compatible with MF-Swift v2312.
1. Adjusted double-lane change to match Unreal scene (R2022b and higher)
1. Made project shortcuts compatible with MATLAB Online.

### Fixed
1. Fixed capitalization error in sm_car_database_Maneuver.xlsx (...Hockenheim_F_ --> Hockenheim_f_)

## [2.15] - 2024-03

### Changed
1. Compatible with R2024a. Updated scripts to run with Fast Restart.

## [2.15] - 2023-09

### Added
1. Test harness to check driver and passenger mass.

### Changed
1. Mass and inertia of driver and passengers are adjustable.
1. Compatible with MF-Swift v2306.

## [2.14] - 2023-03

### Added
1. Linkage parameterizations for Sedan Hamba 
(Five Link Shock to Rear, Split Lower Arm Shock to Front)
1. Script to check hardpoint consistency between linkage, spring, and damper systems.
1. Measurement bus from within Linkage subsystems.
1. Steering testrig, camera testrig.
1. Shock model with endstop on upper hardpoint.

### Changed
1. Softened springs in Sedan Hamba.
1. Adjusted hardpoints for all linkage suspensions (shorter control arms, shock placement)
1. Enabled steering variant to be adjusted and keep location of driver.
1. Adjusted and republished Overview.
1. Converted hydraulic brakes 4 channel to Isothermal Liquid domain (R2020a and higher)
1. Compatible with MF-Swift v2212.
1. Linked all shocks to library Linkage_Shock.slx.

### Removed
1. Eliminated unsupported parameters in Truck_430_50R38.tir.
1. Detached test harnesses from sm_car_lib.slx.

## [2.13] - 2023-02

### Added
1. Added 4 electric motor powertrain for 2 axle car.

## [2.12] - 2022-10

### Fixed
1. Fixed plotting script in workshop exercise 6 (temperature -> cell_temperature)

## [2.11] - 2022-09

### Added
1. Function sm_car_lib_activeVariantBlock.m to get active variant for variant subsystem icon.

### Changed
1. Adjusted variant subsystems to use sm_car_lib_activeVariantBlock.m.
1. Adjusted CAD frames on STEP files in Kumanzi, truck wheels.

## [2.10] - 2022-08

### Added
1. Double Lane Change ISO 3888 (conforms to ISO standard)
1. Event CRG Hockenheim, CRG Hockenheim F.

### Changed
1. Steering wheel geometry can be set to FSAE (Formula Student)


## [2.9] - 2022-07

### Added
1. Default value for roadFile to sm_car_data_Tire_MFMbody.xlsx.

### Changed
1. Enabled scrollable setting on configuration app.

## [2.8] - 2022-06

### Added
1. Code to define CRG surface from grid of points.
1. Event CRG Rough Road.
1. Code to test protecting vehicle model.

### Changed
1. Updated suspension linkage parameterization to enable run-time parameter tuning in protected models.

## [2.7] - 2022-05

### Added
1. Added files for OpenCRG v1.1.2 under Apache license.

### Changed
1. Simscape Multibody tire can be used on uneven roads with slope and banking 
(CRG defined, R2022a and higher)
1. Models tested with Siemens MF-Tyre/MF-Swift Software v2022.1.
1. Replaced two geometry files to address issue on Mac only.

## [2.6] - 2021-11

### Added
1. Suspension linkage templates: 
decoupled double wishbone, decoupled double wishbone no steer, decoupled 5 link.
1. Decoupled roll and heave stiffness and damping.
1. Method for generating GGV diagram by sweeping gravity vector and aero loads.
1. Option to constrain vehicle with no yaw (for GGV tests)
1. Option to vary gravity vector (for GGV tests)
1. Option to terminate simulation based on maximum speed (for GGV tests)
1. Unique aero settings for sedan and FSAE vehicle.

### Changed
1. Adjusted project startup script to work with parallel simulations.
1. Adjusted four-wheel steering algorithm to make rear steer gain speed-dependent, updated test.

### Fixed
1. Fixed plots for showing fastest lap from optimization.
1. Fixed startup script to avoid 'dir(**/*)' command on Mac and Linux (for MF-Swift)

## [2.5.1] - 2021-10

### Changed
1. Reduced scaling factor for initial speed in lap time optimizations.

## [2.5] - 2021-10

### Changed
1. Increased initial speed for racetrack events to avoid wheels losing traction at start.

## [2.4] - 2021-09

### Added
1. Option to use Simscape Multibody tire model (R2021b and higher)

### Changed
1. Changed "Inertia" parameter to "mjRim" for rim mass and inertia.

### Fixed
1. Fixed parameterization of rim and tire mass, inertia.

## [2.3] - 2021-06

### Added
1. Basic torque vectoring algorithm (rear axle only).
1. Suspension linkage templates for double-wishbone suspension, pushrod to upper arm.
1. Anti-roll bar with rod linkage.
1. Preset based on Formula SAE car sizing.
1. Basic control parameters for default, ideal powertrain.
1. Display elements for battery temperature with test script.

### Changed
1. Adjusted controller and steering systems to permit steering on multiple axles.
1. Camera frame definitions from MATLAB (was Excel), adjusted Mechanics Explorer configuration.
1. Updated model for replaying results in Unreal to show two vehicles.

### Fixed
1. Fixed Ice Patch maneuver, Swift tire (use external road).

## [2.2] - 2021-05

### Added
1. General Exercises 1-7 to teach basics of Simscape Vehicle Templates.
1. Library and code to work with Simcenter Tire 2021.1 (new .tir parser)

### Changed
1. Updated fuel cell variant to work with boost converter, averaged switch (R20a and higher only)

## [2.1] - 2021-03

### Added
1. Serial regenerative braking algorithm for battery 2 motor powertrain.
1. Presets for battery 2 motor powertrain with brake-by-wire for serial regenerative braking.
1. Optimization example for lap time that considers battery SOC in cost function.
1. Modified code to handle update to find_system() for active variants in R2021a.

### Changed
1. Updated regenerative braking model to properly account for available motor torque.
1. Increased bandwidth of brake actuators in PedalAbstract.

### Fixed
1. Fixed bug in Simscape Vehicle Templates interface to MFeval CPI tire model.

## [2.0] - 2020-12

***This release introduced major changes to support multi-axle vehicles. 
Datasets created for earlier releases require changes before they can be used with this version.***

### Added
1. Semi-truck (3 axles, 10 wheels), box trailer and tank trailer (2 axles, 8 wheels)
1. Optional pendulum slosh model to tank trailer.
1. Second base model (sm_car_Axle3.slx) for 3-axle vehicles pulling 2-axle trailers.
1. MATLAB App can be used with base models of any name (model name is a dialog box field)

### Changed
1. Maneuver setup sets initial speed for trailer wheels.
1. Axles enumerated 1, 2, 3 instead of front, rear.
1. Initial values for maneuvers specified in MATLAB (was Excel)
1. Data for driver models specified in MATLAB (was Excel)

## [1.6] - 2020-10

### Added
1. Event Constant Radius.
1. Event CRG Custom (slot for custom events, copy of CRG Mallory Park)
1. Event Drive Cycle UrbanCycle1.
1. Stop simulation conditions (lateral deviation too high, lap complete)
1. Example optimization for lap time (Workflows/Optimize)

### Changed
1. Adjusted default trajectory CRG Mallory Park, CRG Nurburgring.
1. Adjusted maneuver configuration to stop after one lap (lap events only)
1. Logged results includes lateral deviation.
1. Cleaned up trajectory definition sm_car_trajectory_double_lane_change.m.

### Fixed
1. Corrected lateral deviation calculation.

### Removed
1. Removed discrete signals from traffic light signal.

## [1.5] - 2020-08

### Added
1. Power Fuel Cell 1 Motor.
1. Control data structure with control parameters.
1. Driveline template FDiff for front wheel drive.
1. Example model ssc_car_FuelCell1Motor.
1. Event Drive Cycle FTP75, Driver Drive Cycle.

### Changed
1. Consistent parameterization for all electric motor powertrains.

### Fixed
1. Fixed bug in import of 2D tables from Excel (were flipped up/down)

## [1.4] - 2020-08

### Added
1. Sensors to passengers.
1. Ability to specify road height based on wheel position.
1. Events Plateau Z Only, Rough Road Z Only.
1. Event CRG Plateau.
1. Option to create CRG files based on x-y-z data.

### Changed
1. Moved vehicle Body sensor to CG (Vehicle, Vehicle_1Axle). Affects VehBus.
1. Adjusted diagnostic for tire types in sm_car_config_road.m.
1. Revised full test scripts - more modular, eliminate FastRestart warnings (sm_car_test_variants.m, added sm_car_test_variants_testloop.m)

## [1.3] - 2020-07

### Added
1. Scene Track Mallory Park Obstacle with stoplights to override speed.
1. Scene MCity with default trajectory and script to define one from UI.
1. Event CRG Kyalami.

### Changed
1. Changed sm_car top level to accommodate overrides from obstacles in scenes.
1. Adjusted sm_car_config_maneuver to adjust stop conditions, wind conditions.
1. Adjusted xTrajectory.vx and Maneuver.vGain so that all vGain values are one.

## [1.2] - 2020-05

### Added
1. Added MF-Swift, CRG roads (Nurburg, Suzuka, Pikes, Mallory)
1. Swapped in MFeval 4.0.

### Fixed
1. Fixed original Mallory park.

## [1.1] - 2020-03

### Added
1. Added electric powertrain options with cooling circuit.

## [1.0] - 2020-03

> First release
