# **Formula Student Vehicle with Simscape&trade;**

This library contains a multibody model of a formula student vehicle 
with an electric powertrain.  
You can:

   1. Select different suspension types.
   2. Adjust parameter values for the selected vehicle configuration.
   3. Configure the vehicle model to run different maneuvers.
   4. Visualize the simulation results in a 3D animation.

The templates are designed to be extendable. Create your own variant for any portion 
of the vehicle model (such as the brakes, suspension, or drivetrain) and you can 
adjust the libraries so that variant can be selected.

Test Models in MATLAB Online: [![Open in MATLAB Online](https://www.mathworks.com/images/responsive/global/open-in-matlab-online.svg)](https://matlab.mathworks.com/open/github/v1?repo=simscape/Formula-Student-Vehicle-Simscape&project=SSVT_FSAE.prj)

View on File Exchange:  [![View Formula Student Vehicle with Simscape on File Exchange](https://www.mathworks.com/matlabcentral/images/matlab-file-exchange.svg)](https://www.mathworks.com/matlabcentral/fileexchange/172279-formula-student-vehicle-with-simscape)  

**Please visit the [Simscape Vehicle Templates](https://www.mathworks.com/solutions/physical-modeling/simscape-vehicle-templates.html) page** for animations and videos that show what you can do with these models.

![](Scripts_Data/Overview/Simscape_Vehicle_Templates_FSAE_animation.png)

![](Scripts_Data/Overview/Simscape_Vehicle_Templates_FSAE_model.png)

## **Getting Started**
1. Open the project file `SSVT_FSAE.prj` 
2. Click on the hyperlinks to swap suspension types and maneuver. 
3. Modify parameter values in the `Vehicle` data structure in the MATLAB workspace.

Copyright 2026 The MathWorks, Inc.
 
### **Release History**
(Not all changes to Simscape Vehicle Templates affect this repository)
- **[Version History](CHANGELOG.md)** - Features, improvements, and fixes by release

## MATLAB Release Compatibility

- MATLAB versions R2022a through R2026b are supported with the latest updates of the Formula Student Vehicle with Simscape&trade;
- Visit the [GitHub Releases page](https://github.com/simscape/Formula-Student-Vehicle-Simscape/releases) and select the most recent GitHub release for your MATLAB version.

## Product Requirements

Core vehicle models use:

- MATLAB
- Simulink
- Simscape
- Simscape Multibody

Some vehicle configurations, component models, and workflows require additional MathWorks products, 
including Simscape Electrical and Simscape Fluids.

## License

See [LICENSE.md](LICENSE.md) for license information.
