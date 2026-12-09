# Simscape Vehicle Templates

Configurable vehicle models, component libraries, test rigs, and workflows for vehicle modeling and simulation using MATLAB, Simulink, Simscape, and Simscape Multibody.

Simscape Vehicle Templates can be used to model vehicle dynamics, suspension systems, steering, brakes, tires, and conventional, electric, hybrid, and fuel-cell powertrains. Models can be configured for different vehicle architectures, fidelity levels, and open- or closed-loop maneuvers. The templates are designed to be extendable. Create your own variant for any portion 
of the vehicle model (such as the brakes, suspension, or drivetrain) and you can 
adjust the libraries so that variant can be selected.

**Test Models in MATLAB Online:** [![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=mathworks/Simscape-Vehicle-Templates&project=sm_car_proj.prj)

**Please visit the [Simscape Vehicle Templates](https://www.mathworks.com/solutions/physical-modeling/simscape-vehicle-templates.html) page** for animations and videos that show what you can do with these models.

**See also these slides for more details on how the templates work: [Simscape Vehicle Templates PDF](https://content.mathworks.com/viewer/650bf0f0aedcbc278788fb2d)**

![](Scripts_Data/sm_car_mechExp_OverviewVehicles_960x270.png)

[What You Can Do](#what-you-can-do) | [Quick Start](#quick-start) | [Explore the Repository](#explore-the-repository) 
| [Suspensions](#suspension-modeling) | [Vehicle and Powertrain ](#vehicle-and-powertrain-configurations) | 
[Maneuvers and Test Rigs](#maneuvers-and-test-rigs) | [Documentation](#documentation) | 
[MATLAB Compatibility](#matlab-release-compatibility) | [Product Requirements](#product-requirements) | 
[Extending the Templates](#extending-the-templates) | [Questions and Issues](#questions-and-issues) | [License](#license)

## What You Can Do

1. **Compare suspension designs** by moving hardpoints obtained from CAD.
1. **Integrate hydraulic and pneumatic systems** with custom multilink suspensions.
1. **Design active chassis controls** for anti-lock brakes, stability control, and active roll control.
1. **Explore powertrain architectures** for conventional, hybrid, battery electric, and fuel cell vehicles.
1. **Develop regenerative braking algorithms** connected to electric powertrains.
1. **Test your designs against realistic road profiles** by converting GPS data into 3D road definitions.
1. **Optimize vehicle-level performance** by tuning design parameters in any system. 
1. **Validate ADAS algorithms** in scenarios involving stoplights, vehicles, and pedestrians.
1. **Find stability limits** for vehicle-trailer combinations.
1. **Test your embedded software** against a virtual vehicle using HIL simulation.

## Quick Start

1. Download the package for your MATLAB release.
1. Open `sm_car_proj.prj`.
1. Use the Simscape Vehicle Template Configuration App to select a vehicle configuration and maneuver.
1. Run the simulation.
1. View the animation in the Simscape Multibody Explorer.
1. Use the App or hyperlinks to explore the simulation results.

The first time the project is opened, initialization may take several minutes while parameters 
for the model variants are loaded. Subsequent startups use cached data and are faster.

## Explore the Repository

| Interested in... | Start here |
| --- | --- |
| Two-axle vehicle model | `sm_car.slx` |
| Three-axle vehicle model | `sm_car_Axle3.slx` |
| Suspension architectures | [Suspension Modeling](Docs/suspension-modeling.md) |
| Vehicle component libraries | `sm_car_lib.slx` |
| Test rigs | Folder `Testrigs/` |
| Engineering workflows | Folder `Workflows/` |
| Common questions | [FAQ](Docs/FAQ.md) |
| Release history | [CHANGELOG](CHANGELOG.md) |

## Suspension Modeling

The templates include configurable double wishbone, five-link, MacPherson, three-link, and other suspension 
architectures, with multiple spring-damper and anti-roll-bar arrangements.

See **[Suspension Modeling](Docs/suspension-modeling.md)** for the available suspension models, variants, and configurations.

## Vehicle and Powertrain Configurations

The templates include vehicle configurations with conventional, electric, hybrid, and fuel-cell powertrains. 
These have can have one, two, three, or four motors and route power to any or all axles. Vehicle architectures 
include passenger vehicles, performance vehicles, multi-axle vehicles, and configurations for specialized applications.

## Maneuvers and Test Rigs

Models can be exercised using vehicle-level maneuvers and component-level test rigs. Examples include 
lane changes, racetracks, skidpad, rough roads, bump tests, four-post testing, and other handling and ride scenarios.

The `Testrigs/` and `Workflows/` folders contain additional examples for testing individual components 
and evaluating vehicle-level performance.

See **[Maneuvers](Docs/maneuvers.md)** for lists of the available test maneuvers.

## Documentation

- **[Frequently Asked Questions](Docs/FAQ.md)** - Installation, configuration, modeling, and troubleshooting
- **[Suspension Modeling](Docs/suspension-modeling.md)** - Suspension architectures and linkage variants included in the templates
- **[Maneuvers](Docs/maneuvers.md)** Lists of the available test maneuvers.
- **[Version History](CHANGELOG.md)** - Features, improvements, and fixes by release

## MATLAB Release Compatibility

- MATLAB versions R2022a through R2026b are supported with the latest updates of the Simscape Vehicle Templates.
- Visit the [GitHub Releases page](https://github.com/mathworks/Simscape-Vehicle-Templates/releases) and select the most recent GitHub release for your MATLAB version.
- Files are provided for older MATLAB versions, but those files are not updated.

## Product Requirements

Core vehicle models use:

- MATLAB
- Simulink
- Simscape
- Simscape Multibody

Some vehicle configurations, component models, and workflows require additional MathWorks products, 
including Simscape Electrical and Simscape Fluids.

## Extending the Templates

Simscape Vehicle Templates is designed to be extended. You can create your own variant for a suspension, 
brake, steering system, tire, drivetrain, powertrain, or other subsystem and configure it alongside the supplied variants.

## Questions and Issues

Start with the **[FAQ](Docs/FAQ.md)** for answers to common questions.

See also the Discussion tab on the [Simscape Vehicle Templates page on MATLAB File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/79484-simscape-vehicle-templates).

## License

See [LICENSE.md](LICENSE.md) for license information.
