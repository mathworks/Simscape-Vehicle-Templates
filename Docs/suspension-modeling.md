# Suspension Modeling in Simscape Vehicle Templates

Simscape Vehicle Templates includes a range of configurable suspension linkage models for exploring suspension architecture, steering capability, spring-damper placement, and anti-roll-bar connections. This page summarizes the linkage models included in the templates and helps users identify an appropriate model to explore.

> **Before opening a model:** Open `sm_car_proj.prj` to initialize the project. Model and variant names below are shown in monospaced text and are not hyperlinks.

## Contents

[Overview](#suspension-model-overview) | [Double Wishbone](#double-wishbone-suspensions) | [Five-Link](#five-link-suspensions) | [MacPherson](#macpherson-suspensions) | [Three-Link, Upper Arm](#three-link-suspensions-with-upper-arm) | [Naming](#understanding-the-model-names) | [Model selection index](#model-selection-index) | [Related resources](#related-resources)

## Suspension model overview

The templates include four main suspension architecture families:

| Architecture | # of variants | Upper | Lower | Steering |
| --- | ---: | --- | --- | --- |
| Double wishbone | 8 | Arm | Arm | Steering and non-steering  |
| Five-link | 6 | Two links | Two links | Steering and non-steering  |
| MacPherson | 2 | Strut | Arm or two links | Steering |
| Three-link with upper arm | 6 | Arm | Two links | Steering |

The model names describe both the suspension architecture and the placement of the spring-damper and anti-roll-bar connections. For example, `Linkage_Dw_Sarm_Aarm.slx` is a double wishbone linkage with the spring-damper connected to an arm and the anti-roll bar connected to an arm.

## Double wishbone suspensions

The double wishbone models use an upper arm and a lower arm. The variants differ in steering capability, spring-damper , and anti-roll-bar connection.

| Double Wishbone with: | Model | Variant label | Steering | Spring-damper | Anti-roll-bar |
| --- | --- | --- | :---: | --- | --- |
| Spring-damper to arm, anti-roll bar to arm | `Linkage_Dw_Sarm_Aarm.slx` | `DwSarmAarm` | Yes | Arm | Arm |
| Spring-damper to arm, anti-roll bar to arm, no steering via constraint | `Linkage_Dw_Sarm_Aarm_NSC.slx` | `DwSarmAarmNSC` | No | Arm | Arm |
| Spring-damper to arm, anti-roll bar to arm, rod to lower arm | `Linkage_Dw_Sarm_Abcr_Rarml.slx` | `DwSarmAbcrRarml` | Yes | Arm | Bellcrank |
| Spring-damper to arm, anti-roll bar to arm, rod to lower arm, no steering | `Linkage_Dw_Sarm_Abcr_Rarml_NS.slx` | `DwSarmAbcrRarmlNS` | No | Arm | Bellcrank |
| Spring-damper to arm, anti-roll bar to arm, rod to upper arm | `Linkage_Dw_Sarm_Abcr_Rarmu.slx` | `DwSarmAbcrRarmu` | Yes | Arm | Bellcrank |
| Spring-damper to arm, anti-roll bar to arm, rod to upper arm, no steering | `Linkage_Dw_Sarm_Abcr_Rarmu_NS.slx` | `DwSarmAbcrRarmuNS` | No | Arm | Bellcrank |
| Spring-damper decoupled, rod to upright | `Linkage_Dw_Sdec_Rupr.slx` | `DwSdecRupr` | Yes | Decoupled | Rod to upright |
| Spring-damper decoupled, rod to upright, no steering | `Linkage_Dw_Sdec_Rupr_NS.slx` | `DwSdecRuprNS` | No | Decoupled | Rod to upright |

### Which double wishbone model should I open?

- Open `Linkage_Dw_Sarm_Aarm.slx` for a conventional steerable double wishbone layout.
- Open `Linkage_Dw_Sarm_Aarm_NSC.slx` when you need a non-steering version constrained at the steering connection.
- Open `Linkage_Dw_Sarm_Abcr_Rarml.slx` or `Linkage_Dw_Sarm_Abcr_Rarmu.slx` to compare pushrod and pullrod suspensions.
- Open `Linkage_Dw_Sdec_Rupr.slx` to explore a decoupled spring-damper arrangement with a rod connected to the upright.

## Five-link suspensions

The five-link models use two upper links, two lower links, and a fifth link associated with steering or toe control. Variants provide several spring-damper and anti-roll-bar connection points.

| Five Link with: | Model | Variant label | Steering | Spring-damper | Anti-roll-bar |
| --- | --- | --- | :---: | --- | --- |
| Spring-damper to front link, anti-roll bar to rear link | `Linkage_L5_Slinkf_Alinkr.slx` | `L5SlinkfAlinkr` | Yes | Front link | Rear link |
| Spring-damper to rear link, anti-roll bar to rear link | `Linkage_L5_Slinkr_Alinkr.slx` | `L5SlinkrAlinkr` | Yes | Rear link | Rear link |
| Spring-damper to front link, anti-roll bar to front link, constraints | `Linkage_L5_Slinkf_Alinkf_CN.slx` | `L5SlinkfAlinkfCN` | Yes | Front link | Front link |
| Spring-damper to center, anti-roll bar to upright, no steering | `Linkage_L5_Slinkc_Aupr_NS.slx` | `L5SlinkcAuprNS` | No | Center | Upright |
| Spring-damper to rear link, anti-roll bar to upright | `Linkage_L5_Slinkr_Aupr.slx` | `L5SlinkrAupr` | Yes | Rear link | Upright |
| Spring-damper decoupled, rod to upright | `Linkage_L5_Sdec_Rupr.slx` | `L5SdecRupr` | Yes | Decoupled | Rod to upright |

### Which five-link model should I open?

- Open `Linkage_L5_Slinkf_Alinkr.slx` to begin with the spring-damper on the front link and anti-roll bar on the rear link.
- Compare it with `Linkage_L5_Slinkr_Alinkr.slx` to see the effect of moving the spring-damper connection to the rear link.
- Open `Linkage_L5_Slinkr_Aupr.slx` to explore an anti-roll bar connected directly to the upright.
- Open `Linkage_L5_Sdec_Rupr.slx` to explore a decoupled spring-damper arrangement.
- Open `Linkage_L5_Slinkc_Aupr_NS.slx` for a non-steering five-link layout.

## MacPherson suspensions

The templates include MacPherson variants with either one lower arm or two lower links. Both models use the strut as the upper connection and connect the spring-damper and anti-roll bar to the upright.

| MacPherson with: | Model | Variant label | Steering | Upper | Lower |
| --- | --- | --- | :---: | --- | --- |
| Spring-damper to upright, anti-roll bar to upright | `Linkage_Maca_Aupr.slx` | `MacaAupr` | Yes | Strut | Arm |
| Spring-damper to upright, anti-roll bar to upright | `Linkage_Macl2_Aupr.slx` | `Macl2Aupr` | Yes | Strut | Two links |

### Which MacPherson model should I open?

- Open `Linkage_Maca_Aupr.slx` for a MacPherson suspension with a conventional lower arm.
- Open `Linkage_Macl2_Aupr.slx` to explore a split lower-arm arrangement using two links.

## Three-link suspensions with upper arm

These models use an upper arm and two lower links. The variants place the spring-damper on either the front or rear lower link and connect the anti-roll bar to the rear link, damper, or upright.

| Three Link with: | Model | Variant label | Steering | Spring-damper | Anti-roll-bar |
| --- | --- | --- | :---: | --- | --- |
| Spring-damper to front link, anti-roll bar to rear link | `Linkage_L3a_Slinkf_Alinkr.slx` | `L3aSlinkfAlinkr` | Yes | Front link | Rear link |
| Spring-damper to front link, anti-roll bar to damper | `Linkage_L3a_Slinkf_Adam.slx` | `L3aSlinkfAdam` | Yes | Front link | Damper |
| Spring-damper to front link, anti-roll bar to upright | `Linkage_L3a_Slinkf_Aupr.slx` | `L3aSlinkfAupr` | Yes | Front link | Upright |
| Spring-damper to rear link, anti-roll bar to rear link | `Linkage_L3a_Slinkr_Alinkr.slx` | `L3aSlinkrAlinkr` | Yes | Rear link | Rear link |
| Spring-damper to rear link, anti-roll bar to damper | `Linkage_L3a_Slinkr_Adam.slx` | `L3aSlinkrAdam` | Yes | Rear link | Damper |
| Spring-damper to rear link, anti-roll bar to upright | `Linkage_L3a_Slinkr_Aupr.slx` | `L3aSlinkrAupr` | Yes | Rear link | Upright |

### Which three-link model should I open?

Select models according to the two principal choices:

1. **Spring-damper location:** front lower link (`Slinkf`) or rear lower link (`Slinkr`).
2. **Anti-roll-bar connection:** rear link (`Alinkr`), damper (`Adam`), or upright (`Aupr`).

For example, compare `Linkage_L3a_Slinkf_Aupr` and `Linkage_L3a_Slinkr_Aupr` to keep the anti-roll-bar connection at the upright while changing the spring-damper connection from the front link to the rear link.

## Understanding the model names

The model and variant names use abbreviations to describe the arrangement. The table below summarizes patterns visible in the supplied names.

| Abbreviation | Meaning in these models |
| --- | --- |
| `Dw` | Double wishbone |
| `L5` | Five-link |
| `Mac` | MacPherson |
| `L3a` | Three-link with upper arm |
| `Sarm` | Spring-damper connected to an arm |
| `Slinkf` | Spring-damper connected to the front link |
| `Slinkr` | Spring-damper connected to the rear link |
| `Slinkc` | Spring-damper connected at the center |
| `Sdec` | Decoupled spring-damper arrangement |
| `Aarm` | Anti-roll bar connected to an arm |
| `Alinkf` | Anti-roll bar connected to the front link |
| `Alinkr` | Anti-roll bar connected to the rear link |
| `Aupr` | Anti-roll bar connected to the upright |
| `Adam` | Anti-roll bar connected to the damper |
| `Rupr` | Rod connected to the upright |
| `Rarml` | Rod connected to the lower arm |
| `Rarmu` | Rod connected to the upper arm |
| `NS` | No steering |
| `NSC` | No steering via constraint |
| `CN` | Constraints |

These definitions are derived from the descriptions and names in the supplied table. Consult the model itself for the exact implementation and interfaces.

## Model selection index

Use this index when you know the feature you want to explore.

| I want to explore... | Suggested model or models |
| --- | --- |
| Conventional steerable double wishbone | `Linkage_Dw_Sarm_Aarm.slx` |
| Non-steering double wishbone | `Linkage_Dw_Sarm_Aarm_NSC.slx` |
| Double wishbone with pushrod | `Linkage_Dw_Sarm_Abcr_Rarml.slx` |
| Double wishbone with pullrod | `Linkage_Dw_Sarm_Abcr_Rarmu.slx` |
| Double wishbone, decoupled heave and roll| `Linkage_Dw_Sdec_Rupr.slx` |
| Five-link with spring-damper on front link | `Linkage_L5_Slinkf_Alinkr.slx` |
| Five-link with spring-damper on rear link | `Linkage_L5_Slinkr_Alinkr.slx` |
| Five-link with anti-roll bar on upright | `Linkage_L5_Slinkr_Aupr.slx` |
| Five-link, decoupled heave and roll | `Linkage_L5_Sdec_Rupr.slx` |
| MacPherson with lower arm | `Linkage_Maca_Aupr.slx` |
| MacPherson with two lower links | `Linkage_Macl2_Aupr.slx` |
| Three-link with anti-roll bar on damper | `Linkage_L3a_Slinkf_Adam` or `Linkage_L3a_Slinkr_Adam` |
| Three-link with anti-roll bar on upright | `Linkage_L3a_Slinkf_Aupr` or `Linkage_L3a_Slinkr_Aupr` |

## More Resources

- [Simscape Vehicle Templates Overview](https://www.mathworks.com/solutions/physical-modeling/simscape-vehicle-templates.html)
- [MATLAB Central File Exchange](https://www.mathworks.com/matlabcentral/fileexchange/79484-simscape-vehicle-templates)
- [GitHub Repository](https://github.com/mathworks/Simscape-Vehicle-Templates)
