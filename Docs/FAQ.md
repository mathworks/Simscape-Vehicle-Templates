# Simscape Vehicle Templates: Frequently Asked Questions

Simscape Vehicle Templates provides configurable vehicle models, component libraries, test rigs, 
and workflows for MATLAB, Simulink, and Simscape.

**Start here:** [GitHub repository](https://github.com/mathworks/Simscape-Vehicle-Templates) 
| [MATLAB Central File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/79484-simscape-vehicle-templates)

> **Using the examples:** First open `sm_car_proj.prj` in MATLAB. Model and script filenames 
below are plain monospaced text, not hyperlinks. Select the appropriate configuration in the 
project UI. 

## Getting Started

### 1. What are Simscape Vehicle Templates?

<details>

<summary>See Answer</summary>

Simscape Vehicle Templates is a set of reusable models and libraries for building and simulating 
vehicles in Simulink using Simscape. It includes configurable models of suspensions, steering, 
powertrains, tires, brakes and other systems. You can test your designs in full vehicle models and 
test rigs for quarter- or half-car models.  Parameterized maneuvers are provided for testing your 
designs. Use a supplied configuration or extend it with your own.

**Explore:** `sm_car.slx` for two-axle vehicles; `sm_car_Axle3.slx`, for three-axle vehicles.

</details>

### 2. How do I create a vehicle model in Simulink?

<details>

<summary>See Answer</summary>

The Simcape Vehicle Templates contains many pre-configured vehicles. We recommend you start with an 
existing vehicle configuration rather than assembling every subsystem from scratch. 
Download the release for your MATLAB version, open `sm_car_proj.prj`, select a vehicle and maneuver, 
modify parameters in the `Vehicle` structure, and simulate. Replace subsystem variants as needed.

**Explore:** `sm_car.slx`. Try changing a vehicle parameter and comparing the results of the same maneuver.

</details>

### 3. How do I download and install Simscape Vehicle Templates?

<details>

<summary>See Answer</summary>

Download the package for your MATLAB release from 
[MATLAB File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/79484-simscape-vehicle-templates). 
Extract it to a writable folder and open `sm_car_proj.prj`. The first opening can take several minutes 
while parameters are loaded from Excel; later openings can use cached MAT-file data. Preserve the supplied 
folder structure.

</details>

### 4. Which MATLAB and Simulink products are required?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates core physical vehicle models use MATLAB, Simulink, Simscape, and 
Simscape Multibody. Certain subsystem variants and workflows need additional products; advanced 
powertrain configurations can require Simscape Electrical and Simscape Fluids. Check the requirements 
of your chosen release and configuration on [File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/79484-simscape-vehicle-templates).

</details>

### 5. Which MATLAB versions are supported?

<details>

<summary>See Answer</summary>

- MATLAB versions R2022a through R2026b are supported with the latest updates of the Simscape Vehicle Templates.
- Visit the [GitHub Releases page](https://github.com/mathworks/Simscape-Vehicle-Templates/releases) and select the most recent GitHub release for your MATLAB version.
- Files are provided for older MATLAB versions, but those files are not updated.

</details>

### 6. What is the difference between Simscape Vehicle Templates and Vehicle Dynamics Blockset?

<details>

<summary>See Answer</summary>

Simscape Vehicle Templates emphasizes configurable, physics-based architectures with inspectable mechanical 
and other physical subsystems. Vehicle Dynamics Blockset offers MathWorks vehicle dynamics models and 
workflows for vehicle behavior, maneuvers, and control development. They can be complementary; choose 
based on your fidelity, topology, workflow, and licensing needs.

</details>

## Suspension Modeling

### 7. How do I model a double wishbone suspension in Simscape Multibody?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates provides MacPherson suspension models double wishbone suspension models with
different designs. Select a double wishbone suspension variant and configure its upper and lower control-arm hardpoints, 
upright, steering connections, and spring-damper arrangement. Check kinematic consistency over the intended 
travel and use a suspension test rig to examine alignment and forces before integrating it into a vehicle.

**Explore:** `testrig_quarter_car_doublewishbone.slx` and `testrig_quarter_car.slx`, see also [Double Wishbone Suspensions](Docs/suspension-modeling.md#double-wishbone-suspensions)

</details>

### 8. How do I model a MacPherson strut suspension?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates provides MacPherson suspension models with different lower arm designs.  If the configuration you
are looking for is not provided, you can use the suspension components to assemble the suspension you are
designing. Define link hardpoints and constraints, connect the upright and spring-damper, 
and check constraints throughout travel before integrating it into the vehicle.

**Explore:** `testrig_quarter_car.slx`, see also [MacPherson Suspensions](Docs/suspension-modeling.md#macpherson-suspensions)

</details>

### 9. How do I model a multilink suspension?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates provides a number of 3- and 5-link suspension models. If the configuration you
are looking for is not provided, you can use the suspension components to assemble the suspension you are
designing. Define link hardpoints and constraints, connect the upright and spring-damper, 
and check constraints throughout travel before integrating it into the vehicle.

**Explore:** `testrig_quarter_car.slx`, see also [Suspension Modeling](Docs/suspension-modeling.md)

</details>

### 10. How do I calculate suspension kinematics and compliance?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates provides a suspension test rig model which imposes wheel displacements and 
loads. Quantities such as camber, toe, and wheel-center position are measured versus travel. To study 
compliance, enable bushings and apply suitable forces or moments. Many performance metrics are produced. 
You can compare them with design targets or K&C measurements.

**Explore:** `testrig_susp_knc.slx` and `testrig_quarter_car.slx`.

</details>

### 11. How do I model suspension bushings?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates provides bushing models which can be optionally enabled on many suspension types.
Specify stiffness and damping, then examine deflections and transmitted forces. The bushings can be configured
to have linear or lookup-table based force laws for stiffness and for damping. 

**Explore:** `testrig_susp_knc.slx`

</details>

## Powertrain and Vehicle Dynamics

### 12. How do I model an electric vehicle powertrain in Simulink?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates provides many powertrain templates. One, two, three, or four power sources
can apply torque to one or two axles, and also to wheels independently, Using the App, you can select an 
powertrain configuration. Inspect the electric machine, energy source, driveline, braking system, and vehicle 
dynamics connections. Change parameters and compare acceleration or braking maneuvers. 

**Explore:** `sm_car.slx`, configured for an electric vehicle.

</details>

### 13. How do I model tire forces in Simulink?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates supports many different tire models, including the Simscape Multibody
Magic Formula Force and Torque Block, MFeval, and Siemens MF-Tyre/MF-Swift tire models. Select a tire 
representation suitable for the study and check normal load, slip, steering, road friction, 
units, and coordinate conventions. Validate basic tire-force responses before using full-vehicle results.

**Explore:** `Tire_1x.slx` shows different tire variants that are integrated. 
For the Simscape Multibody Magic Formula tire implementation, inspect `Tire_MFMbody.slx`.

</details>

### 14. How do I simulate vehicle handling maneuvers?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates provides many parameterized maneuvers.  This includes open loop maneuvers,
such as step steer, fishhook, and braking, as well as closed-loop maneuvers such as a double-lane change
maneuver. Select an open-loop or closed-loop maneuver, run the simulation, and inspect trajectory, steering, 
and vehicle response. 

**Explore:** See [Maneuvers](Docs/maneuvers.md) for a list of parameterized maneuvers.

</details>

## Configuration and Workflows

### 15. How do I create a custom vehicle configuration?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates provides many pre-configured `Vehicle` data structures that will configure the
main simulation model with a specific configuration (suspension, steering, powertrain, ...). Start with the 
`Vehicle` preset that has the closest configuration. Modify the `Vehicle` data structure to choose subsystem 
variants for suspension, steering, brakes, tires, and powertrain that match your desired configuration. 
Add a new variant if the required component is not supplied. Record custom changes so they can be reproduced and 
migrated to later releases.

**Explore:** `sm_car_assemble_presets_vehicle_axle2.m` to see how Vehicle structures are assembled.

</details>

### 16. How do I import vehicle parameters from Excel?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates reads all default parameters from Excel. The Excel files are structured in a 
specific way to ensure consistent and streamlined assembly of the `Vehicle` data structures used by the models. 
If you wish to assemble structures for use with the models in the Simscape Vehicle Templates, it is recommended
you follow this structure.  Otherwise, standard MATLAB commands such as `readcell` and `readmatrix` can be used. 

**Explore:** sm_car_data_Linkage_Dw_Sarm_Aarm.xlsx` for an example of an Excel file where parameters are stored.

</details>

### 17. How do I visualize vehicle motion in 3D?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates animates simulation results within the Multibody Explorer. The animation is produced
automatically from the model. As the model configurations are changed and parameter values are modified, the changes
will be reflected in the animation produced by the simulation. Run a supported maneuver and use the supplied 3D 
visualization tools. Photorealistic visualization with Unreal Engine can be optionally enabled. 

**Explore:** Run a simulation using `sm_car.slx`. Select camera views by right-clicking in the visualization window.

</details>

### 18. How do I optimize suspension geometry?

<details>

<summary>See Answer</summary>

The Simscape Vehicle Templates includes suspension models that are parameterized using hardpoints. MATLAB optimization
capabilities can be used to tune the hardpoint locations until certain performance metrics are achieved. Define an 
objective such as camber change, toe change, or steering rack force, select adjustable hardpoints or component parameters, 
run repeated simulations, and compare the metrics. 

**Explore:** `testrig_quarter_car_sweep_optim_test.html` shows suspension optimization on a quarter car model to achieve
a certain amount of bump steer. `sm_car_sweep_optim_strfrc_test.html` shows how to tune suspension hardpoints to 
minimize required rack force.

</details>

## Troubleshooting and Extension

### 19. Why does my vehicle model fail to initialize?

<details>

<summary>See Answer</summary>

Typical causes include release mismatches, missing products, incomplete project files, invalid parameter values, 
or inconsistent mechanical constraints.

1. Confirm that the package matches your MATLAB release.
2. Open `sm_car_proj.prj` to initialize the project.
3. Read the first error in the Diagnostic Viewer.
4. Test an unchanged configuration in `sm_car.slx`.
5. Check edited parameters, units, cached data, and mechanical constraints.

When reporting a problem, include the MATLAB release, template version, configuration, and full error message.

</details>

### 20. How do I add my own components to the template libraries?

<details>

<summary>See Answer</summary>

The simplest approach is to take an existing system in the Simscape Vehicle Templates and modify it. That way,
the existing infrastructure for parameters and variant selection can be used. Implement the new suspension, steering, 
brake, or drivetrain subsystem with interfaces compatible with the surrounding model. Test it independently before 
running full-vehicle maneuvers. Keep customizations separate where possible to simplify future upgrades.

**Explore:** Folder `Libraries/Vehicle/Brakes/Axle 2/` is a good place to look to see an example of variants,
the parameters specific to each variant, and the library containing the Variant Subsystem that enables the
individual variants to be selected.

</details>

---

## More Resources

- [Simscape Vehicle Templates Overview](https://www.mathworks.com/solutions/physical-modeling/simscape-vehicle-templates.html)
- [MATLAB Central File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/79484-simscape-vehicle-templates)
- [GitHub Repository](https://github.com/mathworks/Simscape-Vehicle-Templates)

