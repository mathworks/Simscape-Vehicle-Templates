# Changelog

All notable changes to **​​Formula Student Vehicle with Simscape&trade;** are documented in this file.
>Not all changes to Simscape Vehicle Templates affect this repository

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/). 
Release dates are written as `YYYY-MM`.

## [5.0] - 2026-12

### Changed
1. **Suspension linkage names and variant labels changed.**  Naming convention accommodates 
attachment points for spring, damper, and anti-roll bar. 
1. Updated mask images for suspension linkages
1. Version history info moved to CHANGELOG.md

## [4.13] - 2026-07

### Changed
1. Red vehicle (closed-loop pose target visual) can be turned off.

### Fixed
1. Maneuver block can handle trajectories exactly along +y and -y.
1. Fixed force application axis of "External Force and Torque WC" in sm_car_testrig_utilities_lib.slx.

## [4.12] - 2026-07

### Added
1. Bushing forces and deflections to logged signals.
1. Damping coefficient to steering rack.
1. Steering wheel actuator torque measurements.

### Changed
1. Changed friction coefficient scaling definition to lookup table.

### Fixed
1. Fixed tire parameterization (removed unused Mass, Inertia parameters; sOffset used in mask)

## [4.11] - 2026-04

### Added
1. Function output that summarizes measurements from KnC tests (sm_car_knc_calc_susp_metrics.m)

## [4.10] - 2026-02

### Added
1. Anti-roll bar with lever defined by 4 intermediate points.
1. Compatible with MF-Swift v2512.

### Fixed
1. Fixed torque sensor placement on several driveline templates.

## [4.9] - 2026-02

### Added
1. Coastdown maneuver.

### Changed
1. Adjusted options for joint position targets in linkages and bushings.
1. Adjusted bushing field names in VDatabase for consistency.

### Fixed
1. Fixed generate sm_car_traj_gen_straight_constant_speed.m to avoid wrapping issue.

## [4.8] - 2025-12

### Added
1. Test models for bushings.

### Changed
1. Re-architected bushing models, adding sleeve and shell geometry.

## [4.7] - 2025-11

### Added
1. Damper with nonlinear coefficient and nonlinear endstops.

### Changed
1. Renamed steering controller files and blocks (Steer_Control_Axle2_SpdRatioRear.slx, Steer_Control_Axle3_FixRatioRear.slx)

### Fixed
1. Fixed mirroring of bushings with radial and axial compliance.

## [4.6] - 2025-09

### Added
1. Damper with variable coefficient and nonlinear endstops.
1. Damper with variable force and nonlinear endstops.
1. Control options for damper in vehicle controls.
1. Plot of wheel slip angle difference between front and rear axles (indicates oversteer/understeer)

### Changed
1. Improved roll metric calculations in KnC test.

## [4.5] - 2025-09

### Added
1. Variable damper option, with damping coefficient set by input signal.

### Changed
1. Many suspension parts centralized to libraries 
(Linkage_Arms.slx, Linkage_Uprights.slx, Susp_Components.slx)
1. Anti-roll bar droplink rod to lower rear arm now used in many vehicle presets 
(previously constrained by planar joint)


## [4.4] - 2025-08

### Added
1. Hyperlinks to quarter car testrigs for full set of KnC calculations.

### Changed
1. Moved functions for kinematics and compliance calculations.

## [4.3] - 2025-08

### Changed
1. Enabled bushings to be tuned in Fast Restart.
1. Longitudinal drivers are customizable, accounts for road friction and drag.
1. Vehicle initial speed set to maneuver trajectory speed for events with speed trajectory.

## [4.2] - 2025-06

### Fixed
1. Fixed capitalization in file names VehVisDataFSAE.mat, VehVisDataSedan.mat.

## [4.1] - 2025-06

### Added
1. Bushings with axial and torsional stiffness.
1. Additional tests to KnC (force offset from contact patch, force at wheel center)
1. Visual elements for forces and torques in KnC test.
1. Simple UI for plotting results (2D)
1. Simple UI for plotting and animating results in 3D.
1. Independently override commands for steering wheel, accelerator pedal, and brake pedal.

### Changed
1. Lateral drivers are customizable (Stanley and Pure Pursuit)
1. Function for visuals can update dimensions only (custom colors, opacities not overwritten)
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
1. Bushing force law (3-axis translation independent)
1. Optional bushing connections added to anti-roll bar.

### Changed
1. Alignment of wishbone joints handled within variant subsystems.
1. Shock spring preload can be specified by deformation or force (new parameter fPreload).

## [3.9] - 2025-02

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
First release, R2022a - R2024a
1. Double-Wishbone Suspension, Decoupled Double-Wishbone Suspension
1. Skidpad, Hockenheim, Accel/Decel maneuvers
1. Example torque vectoring algorithm 