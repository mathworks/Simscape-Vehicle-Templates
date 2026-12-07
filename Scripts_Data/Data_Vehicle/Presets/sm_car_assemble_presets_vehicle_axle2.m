function sm_car_assemble_presets_vehicle_axle2
% Script to generate Vehicle data structures for various configurations
% Copyright 2019-2024 The MathWorks, Inc.

%% Change to directory for vehicle data
cd(fileparts(which(mfilename)));

% If VDatabase does not exist in base workspace, create it
W = evalin('base','whos'); %or 'base'
doesExist = ismember('VDatabase',{W(:).name});
if(~doesExist)
   VDatabase = sm_car_import_vehicle_data(0,1);
   assignin('base','VDatabase',VDatabase)
end

% Sets for which to generate configurations
Aero_Set  =  {'Sedan_HambaLG'};
ArbF_Set  =  {'DroplinkRod_Sedan_HambaLG_LA_f'};
ArbR_Set  =  {'DroplinkRod_Sedan_HambaLG_LA_r'};
Body_Set  =  {'Sedan_HambaLG'};
BodyGeometry_Set  =  {'Sedan_HambaLG'};
Passenger_Set  =  {'Sedan_HambaLG_0111'};
Power_Set = {'Ideal_A1_A2_default'};
Brakes_Set = {'Axle2_PedalAbstract_DiscDisc_Sedan_HambaLG'};
SteerF_Set  =  {'RackWheel_Sedan_HambaLG_f'};
SteerR_Set  =  {'None_default'};
DriverHumanF_Set  =  {'Sedan_HambaLG'};
Springs_Set  =  {'SHLlinA1_SHLlinA2'};
Dampers_Set  =  {'SHLlinA1_SHLlinA2'};
%SuspA2_Set_cfg = {'dwa_SHL'};
SuspR_Set = {'DwSarmAarmNSC_Sedan_HambaLG_r'};
SuspF_Set_cfg = {'dwb_SHL','dwa_SHL','S2LAF_SHL','S2LAR_SHL','5S2LAF_SHL','5S2LAR_SHL','5CS2LAF_SHL','15DOF_SHL'};
SuspF_Set = {'DwSarmAarm_Sedan_HambaLG_f','DwSarmAarmNSC_Sedan_HambaLG_f','L3aSlinkfAlinkr_Sedan_HambaLG_f','L3aSlinkrAlinkr_Sedan_HambaLG_f','L5SlinkfAlinkr_Sedan_HambaLG_f','L5SlinkrAlinkr_Sedan_HambaLG_f','L5SlinkfAlinkfCN_Sedan_HambaLG_f','Simple15DOF_Sedan_HambaLG_f'};
Tire_Set  = {'MFEval_Generic_235_50R24','MFSwift_Generic_235_50R24'};
Tire_Dyn_Set = {'steady','lintra'};
%TireBody_Set = {'Parameterized'};
Drv_Set = {'A2_D1D2_1D_1D_HL','A2_D1D2_1D3D_1D_HL','A2_D1D2_CVpCV_1D_HL','A2_D1D2_CVpCVflex_1D_HL'};

%% Assemble individual configurations by looping on sets defined above

% Vehicle configuration index: 0 --> num configs
veh_ind = -1;
for AEi = 1:length(Aero_Set)
for AFi = 1:length(ArbF_Set)
for ARi = 1:length(ArbR_Set)
for BOi = 1:length(Body_Set)
for BGi = 1:length(BodyGeometry_Set)
for PAi = 1:length(Passenger_Set)
for POi = 1:length(Power_Set)
for BRi = 1:length(Brakes_Set)
for SPi = 1:length(Springs_Set)
for DAi = 1:length(Dampers_Set)
for SRi = 1:length(SuspR_Set)
for SFi = 1:length(SuspF_Set)
for ERi = 1:length(SteerR_Set)
for EFi = 1:length(SteerF_Set)
for DFi = 1:length(DriverHumanF_Set)
for TYi = 1:length(Tire_Set)
for TDi = 1:length(Tire_Dyn_Set)
%for TBi = 1:length(TireBody_Set)
    for DRi = 1:length(Drv_Set)
        veh_ind = veh_ind+1;
        
        if strcmp(SuspF_Set_cfg{SFi},'15DOF_SHL')
            % For presets, if 15DOF in front, use it in the rear
            suspr_set_i  = 'Simple15DOF_Sedan_HambaLG_r';
            % Ackermann steering for 15DOF only 
            steerf_set_i = 'Ackermann_HambaLG_f';
        else
            suspr_set_i  = SuspR_Set{SRi};
            steerf_set_i = SteerF_Set{EFi};
        end
        
        % Assemble vehicle configuration set
        vehcfg_set = {
            'Aero',         Aero_Set{AEi},        '';...
            'Body',         Body_Set{BOi},        '';...
            'BodyGeometry', BodyGeometry_Set{BGi},'';...
            'BodyLoad',     'None',               '';...
            'Passenger',    Passenger_Set{PAi},   '';...
            'Power',        Power_Set{POi},       '';...
            'Brakes',       Brakes_Set{BRi},      '';...
            'Springs',      'Axle2_Independent',   Springs_Set{SPi};...
            'Dampers',      'Axle2_Independent',   Dampers_Set{DAi};...
            'Susp',         SuspF_Set{SFi},      'SuspA1';
            'Susp',         suspr_set_i,         'SuspA2';
            'Steer',        steerf_set_i,        'SuspA1';...
            'Steer',        SteerR_Set{ERi},     'SuspA2';...
            'DriverHuman',  DriverHumanF_Set{DFi},    'SuspA1';...
            'AntiRollBar',  ArbF_Set{AFi},       'SuspA1';...
            'AntiRollBar',  ArbR_Set{ARi},       'SuspA2';...
            'Tire',         Tire_Set{TYi},       'TireA1';
            'Tire',         Tire_Set{TYi},       'TireA2';
            'TireDyn',      Tire_Dyn_Set{TDi},   'TireA1';
            'TireDyn',      Tire_Dyn_Set{TDi},   'TireA2';
            'Driveline',    Drv_Set{DRi},        ''};
        assignin('base','vehcfg_set',vehcfg_set)
        % Assemble vehicle
        Vehicle = sm_car_vehcfg_assemble_vehicle(vehcfg_set);
        
        % For Constraint variant, only overwrite class.Value
        if(strcmpi(SuspF_Set_cfg{SFi},'5CS2LAF_f'))
            Vehicle.Chassis.SuspA1.Linkage.class.Value = 'L5SlinkfAlinkfCN';
        end
        if(contains(SuspF_Set_cfg{SFi},'15DOF'))
            Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','NoSpringA1_NoSpringA2_None');
            Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
        end

        % Assemble configuration description in string
        bodystrings = strsplit(Body_Set{BOi},'_');
        
        %Vehicle.config = [bodystrings{2} '_' SuspF_Set{SFi} '_' Tire_Set{TYi} '_' Tire_Dyn_Set{TDi} '_' Drv_Set{DRi}];
        Vehicle.config = [bodystrings{2} '_' SuspF_Set_cfg{SFi} '_' Tire_Set{TYi} '_' Tire_Dyn_Set{TDi} '_' Drv_Set{DRi}];

        % Remove suffixes that indicate platform and tire properties
        remove_str = {'_SHL', '_SH', '_235_50R24', '_213_40R21', '_Generic'};
        Vehicle.config = replace(Vehicle.config,remove_str,'');
        
        % Save under Vehicle_###
        veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
        eval([veh_var_name ' = Vehicle;']);
        save(veh_var_name,veh_var_name);
        disp([pad(veh_var_name,12) ': ' Vehicle.config]);
    end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
end
%end

% For comparison purposes only
%Vehicle_000 = Vehicle_a000;
%Vehicle_002 = Vehicle_a002;

% Use _000 as initial vehicle (default)
Vehicle = Vehicle_000;

%% Custom Configuration 1: One Driveshaft
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D12v_CVpCV_1D_HL');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Ideal_A1_default');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_HambaLG','SuspA1');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
%Vehicle.config = 'HambaLG_dwb_MFEval_steady_oneShaft';
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_oneShaft';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 2: CVpCV Front and Rear
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_CVpCV_CVpCV_HL');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
%Vehicle.config = 'HambaLG_dwb_MFEval_steady_fCVrCV';
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_fCVrCV';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 3: ABS
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_1D3D_1D_HL');
Vehicle = sm_car_vehcfg_setBrakes(Vehicle,'Axle2_HydraulicValves_Channel4_Sedan_HambaLG');

% Configure tire dynamics
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFEval_steady_1D3DABS';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 4: Nonlinear Spring
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_1D3D_1D_HL');
%Vehicle = sm_car_vehcfg_setSpring(Vehicle,'in_nlFlinR_SHL');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Independent','SHLnonlinA1_SHLlinA2');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_sprFnl';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 5: Interconnected Springs, Nonlinear Rear
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_1D3D_1D_HL');
%Vehicle = sm_car_vehcfg_setSpring(Vehicle,'con_linFnlR_SHL');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Interconnected','SHLlinA1_SHLnonlinA2');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_sprconRnl';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 6: Independent Spring, Linear only (no variants)
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_1D3D_1D_HL');
%Vehicle = sm_car_vehcfg_setSpring(Vehicle,'lin_linFlinR_SHL');
%Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Linear','SHLlinA1_SHLlinA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Linear_Sedan_HambaLG','None');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_sprLin';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 7: Independent Damper, Nonlinear Rear
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_1D3D_1D_HL');
%Vehicle = sm_car_vehcfg_setDamper(Vehicle,'in_linFnlR_SHL');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHLlinA1_SHLnonlinA2');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_daminRnl';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 8: Interconnected Damper, Nonlinear Front
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_1D3D_1D_HL');
%Vehicle = sm_car_vehcfg_setDamper(Vehicle,'con_nlFlinR_SHL');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Interconnected','SHLnonlinA1_SHLlinA2');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_damconFnl';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 9: Driveline CVCVp
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_CVCVp_1D_HL');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_CVCVp1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 10: Stiff Suspension
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
%Vehicle = sm_car_vehcfg_setSpring(Vehicle,'in_linStiffFlinStiffR_SHL');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Independent','SHLlinStiffA1_SHLlinStiffA2');
%Vehicle = sm_car_vehcfg_setDamper(Vehicle,'in_linStiffFlinStiffR_SHL');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHLlinStiffA1_SHLlinStiffA2');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_f1Dr1D_stiff';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 11: Stiff Suspension, Wheel Steer
veh_ind = veh_ind+1;
Vehicle = Vehicle_000;
%Vehicle = sm_car_vehcfg_setSpring(Vehicle,'in_linStiffFlinStiffR_SHL');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Independent','SHLlinStiffA1_SHLlinStiffA2');
%Vehicle = sm_car_vehcfg_setDamper(Vehicle,'in_linStiffFlinStiffR_SHL');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHLlinStiffA1_SHLlinStiffA2');

Vehicle = sm_car_vehcfg_setSteer(Vehicle,'WheelDrivenRack_Sedan_HambaLG_f','SuspA1');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_HambaLG','SuspA1');

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFMbody_steady_f1Dr1D_stiff_RC';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 12: Sedan Hamba MFEval, Steady State
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Sedan_Hamba;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Sedan_Hamba;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Sedan_Hamba_0111;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_Hamba;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Sedan_Hamba_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Sedan_Hamba_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHlinA1_SHlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFEval_213_40R21;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_213_40R21;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFEval_213_40R21;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_213_40R21;

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Sedan_Hamba;

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_MFEval_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 13: Sedan Hamba MFSwift
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Sedan_Hamba;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Sedan_Hamba;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Sedan_Hamba_0111;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_Hamba;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Sedan_Hamba_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Sedan_Hamba_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHlinA1_SHlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFSwift_213_40R21;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_213_40R21;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFSwift_213_40R21;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_213_40R21;

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Sedan_Hamba;

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_MFSwift_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 14: Sedan Hamba MFEval, Linear
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Sedan_Hamba;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Sedan_Hamba;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Sedan_Hamba_0111;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_Hamba;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Sedan_Hamba_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Sedan_Hamba_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHlinA1_SHlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFEval_213_40R21;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_213_40R21;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFEval_213_40R21;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_213_40R21;

% Configure tire dynamics
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA1');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA2');

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Sedan_Hamba;

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_MFEval_lintra_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 13: Sedan Hamba MFSwift, Linear
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Sedan_Hamba;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Sedan_Hamba;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Sedan_Hamba_0111;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_Hamba;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Sedan_Hamba_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Sedan_Hamba_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHlinA1_SHlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFSwift_213_40R21;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_213_40R21;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFSwift_213_40R21;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_213_40R21;

% Configure tire dynamics
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA1');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA2');

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Sedan_Hamba;

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_MFSwift_lintra_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 14: Bus Makhulu, 6 tires MFEval
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Bus_Makhulu;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Bus_Makhulu;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Bus_Makhulu_1111;
Vehicle.Chassis.Aero = VDatabase.Aero.Bus_Makhulu;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Bus_Makhulu;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Bus_Makhulu_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Bus_Makhulu_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Bus_Makhulu_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','BMlinA1_BMlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFEval_270_70R22;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_270_70R22;
Vehicle.Chassis.TireA2 = VDatabase.Tire.Tire2x_270_70R22;
Vehicle.Chassis.TireA2.TireOuter = VDatabase.Tire.MFEval_270_70R22;
Vehicle.Chassis.TireA2.TireInner = VDatabase.Tire.MFEval_270_70R22;
Vehicle.Chassis.TireA2.TireOuter.TireBody = VDatabase.TireBody.CAD_270_70R22_2x;
Vehicle.Chassis.TireA2.TireInner.TireBody = VDatabase.TireBody.None;

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Bus_Makhulu;

% Assemble configuration description in string
Vehicle.config = 'Makhulu_dwb_MFEval2x_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 15: Bus Makhulu 4 tires MFEval
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Bus_Makhulu;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Bus_Makhulu;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Bus_Makhulu_1111;
Vehicle.Chassis.Aero = VDatabase.Aero.Bus_Makhulu;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Bus_Makhulu;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Bus_Makhulu_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Bus_Makhulu_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Bus_Makhulu_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','BMlinA1_BMlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFEval_270_70R22;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_270_70R22;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFEval_270_70R22;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_270_70R22;

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Bus_Makhulu;

% Assemble configuration description in string
Vehicle.config = 'Makhulu_dwb_MFEval_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 16: Bus Makhulu 6 tires MFSwift
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Bus_Makhulu;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Bus_Makhulu;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Bus_Makhulu_1111;
Vehicle.Chassis.Aero = VDatabase.Aero.Bus_Makhulu;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Bus_Makhulu;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Bus_Makhulu_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Bus_Makhulu_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Bus_Makhulu_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','BMlinA1_BMlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFSwift_270_70R22;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_270_70R22;
Vehicle.Chassis.TireA2 = VDatabase.Tire.Tire2x_270_70R22;
Vehicle.Chassis.TireA2.TireOuter = VDatabase.Tire.MFSwift_270_70R22;
Vehicle.Chassis.TireA2.TireInner = VDatabase.Tire.MFSwift_270_70R22;
Vehicle.Chassis.TireA2.TireOuter.TireBody = VDatabase.TireBody.CAD_270_70R22_2x;
Vehicle.Chassis.TireA2.TireInner.TireBody = VDatabase.TireBody.None;

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Bus_Makhulu;

% Assemble configuration description in string
Vehicle.config = 'Makhulu_dwb_MFSwift2x_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 17: Bus Makhulu 4 tires MFSwift
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Bus_Makhulu;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Bus_Makhulu;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Bus_Makhulu_1111;
Vehicle.Chassis.Aero = VDatabase.Aero.Bus_Makhulu;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Bus_Makhulu;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Bus_Makhulu_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Bus_Makhulu_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Bus_Makhulu_Linear_A2;

Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.Bus_Makhulu_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.Bus_Makhulu_Linear_A2;

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFSwift_270_70R22;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_270_70R22;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFSwift_270_70R22;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_270_70R22;

% Configure tire dynamics
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
%Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Bus_Makhulu;

% Assemble configuration description in string
Vehicle.config = 'Makhulu_dwb_MFSwift_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 18: Sedan Hamba CFL
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Sedan_Hamba;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.Sedan_HambaLG;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Sedan_Hamba_0111;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_Hamba;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Sedan_Hamba_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Sedan_Hamba_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHlinA1_SHlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.CFL_213_40R21;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.Parameterized;
Vehicle.Chassis.TireA2 = VDatabase.Tire.CFL_213_40R21;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.Parameterized;

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Sedan_Hamba;

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_CFL_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 19: Sedan Hamba Testrig Post
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Sedan_Hamba;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Sedan_Hamba;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Sedan_Hamba_0111;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_Hamba;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Sedan_Hamba_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Sedan_Hamba_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHlinA1_SHlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.Testrig_Post_213_40R21;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_213_40R21;
Vehicle.Chassis.TireA2 = VDatabase.Tire.Testrig_Post_213_40R21;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_213_40R21;

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Sedan_Hamba_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Sedan_Hamba;

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_TestrigPost_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 20: Bus Makhulu Testrig Post
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Bus_Makhulu;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Bus_Makhulu;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.None;
Vehicle.Chassis.Aero = VDatabase.Aero.Bus_Makhulu;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Bus_Makhulu;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Bus_Makhulu_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Bus_Makhulu_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Bus_Makhulu_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','BMlinA1_BMlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.Testrig_Post_270_70R22;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_270_70R22;
Vehicle.Chassis.TireA2 = VDatabase.Tire.Testrig_Post_270_70R22;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_270_70R22;

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Bus_Makhulu;

% Assemble configuration description in string
Vehicle.config = 'Makhulu_dwb_TestrigPost_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 20: Sedan HambaLG Testrig Post
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');

Vehicle.Chassis.TireA1 = VDatabase.Tire.Testrig_Post_235_50R24;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.Parameterized;
Vehicle.Chassis.TireA2 = VDatabase.Tire.Testrig_Post_235_50R24;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.Parameterized;

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_TestrigPost_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 21: Sedan HambaLG Steering Rack_Sedan_HambaLG
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');

Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.Rack_Sedan_HambaLG_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_HambaLG;

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFEval_steady_Rack';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 22: Sedan HambaLG Steering RackWheel_Sedan_HambaLG_f
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');

Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Sedan_HambaLG_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_HambaLG;

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFEval_steady_RackWheel';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 23: Sedan HambaLG Steering RackStaticShafts_Sedan_HambaLG_f
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');

Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackStaticShafts_Sedan_HambaLG_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_HambaLG;

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFEval_steady_RackStaticShafts';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 24: Sedan HambaLG Steering RackDrivenShafts_Sedan_HambaLG_f
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');

Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackDrivenShafts_Sedan_HambaLG_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_HambaLG;

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFEval_steady_RackDrivenShafts';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 25: Sedan HambaLG Steering WheelDrivenRack_Sedan_HambaLG_f
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');

Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.WheelDrivenRack_Sedan_HambaLG_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Sedan_HambaLG;

% Assemble configuration description in string
Vehicle.config = 'HambaLG_dwb_MFEval_steady_WheelDrivenRack';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 26: ABS Hamba
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
Vehicle = sm_car_vehcfg_setBrakes(Vehicle,'Axle2_HydraulicValves_Channel4_Sedan_Hamba');

% Configure tire dynamics
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_MFEval_steady_1D3DABS';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 27: Bus Makhulu, 6 tires MFEval lintra
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.Bus_Makhulu;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_Bus_Makhulu;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.Bus_Makhulu_1111;
Vehicle.Chassis.Aero = VDatabase.Aero.Bus_Makhulu;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_f;
Vehicle.Chassis.SuspA1.Steer = VDatabase.Steer.RackWheel_Bus_Makhulu_f;
Vehicle.Chassis.SuspA1.Steer.DriverHuman = VDatabase.DriverHuman.Bus_Makhulu;

Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_Bus_Makhulu_r;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Bus_Makhulu_LA_r;

Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Bus_Makhulu_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Bus_Makhulu_Linear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','BMlinA1_BMlinA2_None');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFEval_270_70R22;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_270_70R22;
Vehicle.Chassis.TireA2 = VDatabase.Tire.Tire2x_270_70R22;
Vehicle.Chassis.TireA2.TireOuter = VDatabase.Tire.MFEval_270_70R22;
Vehicle.Chassis.TireA2.TireInner = VDatabase.Tire.MFEval_270_70R22;
Vehicle.Chassis.TireA2.TireOuter.TireBody = VDatabase.TireBody.CAD_270_70R22_2x;
Vehicle.Chassis.TireA2.TireInner.TireBody = VDatabase.TireBody.None;

Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA1');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA2');

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_Bus_Makhulu_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Bus_Makhulu;

% Assemble configuration description in string
Vehicle.config = 'Makhulu_dwb_MFEval2x_lintra_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);


%% Custom Configuration 28: Hamba Live Axle, MFEval
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
Vehicle.Chassis.SuspA2 = VDatabase.Susp.LiveAxle_Sedan_Hamba_r;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.No_Spring;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.Sedan_Hamba_LiveAxle_A2;

% Assemble configuration description in string
Vehicle.config = 'Hamba_LiveAxle_MFEval_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 29: Hamba Live Axle, MFSwift
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
Vehicle.Chassis.SuspA2 = VDatabase.Susp.LiveAxle_Sedan_Hamba_r;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.No_Spring;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.Sedan_Hamba_LiveAxle_A2;

% Assemble configuration description in string
Vehicle.config = 'Hamba_LiveAxle_MFSwift_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 30: Hamba Electric2Motor, MFEval
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
Vehicle.Powertrain.Power = VDatabase.Power.Electric_A1_A2_default;
% Assemble configuration description in string
Vehicle.config = 'Hamba_E2sha_MFEval_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 31: Hamba Electric2Motor, MFSwift
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
Vehicle.Powertrain.Power = VDatabase.Power.Electric_A1_A2_default;
% Assemble configuration description in string
Vehicle.config = 'Hamba_E2sha_MFSwift_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 32: Hamba 3 power shaft, MFEval
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
Vehicle.Powertrain.Power = VDatabase.Power.Electric_A1_L2_R2_default;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1S2_CVpCV_1D_HL');
% Assemble configuration description in string
Vehicle.config = 'Hamba_E3sha_MFEval_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 33: Hamba 3 power shaft, MFSwift
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
Vehicle.Powertrain.Power = VDatabase.Power.Electric_A1_L2_R2_default;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1S2_CVpCV_1D_HL');
% Assemble configuration description in string
Vehicle.config = 'Hamba_E3sha_MFSwift_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 34: Hamba 15DOF, MFEval
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF_MFEval_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 35: Hamba 15DOF, MFSwift
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF_MFSwift_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 36: Hamba 15DOF, MFEval, 2Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_A1_A2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'Liquid_Loop1');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF2MotC_MFEval_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 37: Hamba 15DOF, MFSwift, 2 Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_A1_A2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'Liquid_Loop1');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF2MotC_MFSwift_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);


%% Custom Configuration 36: Hamba 15DOF, MFEval, 3Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_A1_L2_R2_default');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1S2_CVpCV_1D_HL');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'Liquid_Loop1');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF3MotC_MFEval_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 37: Hamba 15DOF, MFSwift, 3Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_A1_L2_R2_default');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1S2_CVpCV_1D_HL');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'Liquid_Loop1');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF3MotC_MFSwift_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);


%% Custom Configuration 38: Hamba 15DOF, MFSwift, 1D
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_1D_1D_HL');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF_MFSwift_steady_A2_D1D2_1D_1D_HL';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);


%% Custom Configuration 39: Hamba double wishbone, Delft, fCVpCVr1D
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;

hold_config = Vehicle.config;
% Must use Delft Tire Software for RDF tests
Vehicle = sm_car_vehcfg_setTire(Vehicle,'Delft_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
Vehicle = sm_car_vehcfg_setTireSlip(Vehicle,'combined','TireA1');
Vehicle = sm_car_vehcfg_setTireContact(Vehicle,'smooth','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'Delft_CAD_213_40R21','TireA2');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTireSlip(Vehicle,'combined','TireA2');
Vehicle = sm_car_vehcfg_setTireContact(Vehicle,'smooth','TireA2');
% Put original config string back in Vehicle.config
Vehicle.config = hold_config;
Vehicle.config = strrep(Vehicle.config,'MFSwift','Delft');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')];
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);


%% Custom Configuration 40: Makhulu, Delft, fCVpCVr1D
veh_ind = veh_ind+1;
Vehicle = Vehicle_146;

% Save configuration - needed for post-processing
hold_config = Vehicle.config;

% Take driver and people out of bus so it goes straight
% Modifies Vehicle.config
Vehicle = sm_car_vehcfg_setPeopleOnOff(Vehicle,[0 0 0 0 0],'SuspA1');

% Must use Delft Tire Software for RDF tests
Vehicle = sm_car_vehcfg_setTire(Vehicle,'Delft_CAD_270_70R22','TireA1');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA1');
Vehicle = sm_car_vehcfg_setTireSlip(Vehicle,'combined','TireA1');
Vehicle = sm_car_vehcfg_setTireContact(Vehicle,'smooth','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'Delft_CAD_270_70R22','TireA2');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'steady','TireA2');
Vehicle = sm_car_vehcfg_setTireSlip(Vehicle,'combined','TireA2');
Vehicle = sm_car_vehcfg_setTireContact(Vehicle,'smooth','TireA2');

% Put original config string back in Vehicle.config
Vehicle.config = hold_config;
Vehicle.config = strrep(Vehicle.config,'MFSwift','Delft');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')];
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 41: Hamba 15DOF, MFSwift, 1D Fuel Cell
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1_CVpCV_FC');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'FuelCell_A1_default');

Vehicle = sm_car_vehcfg_setBrakes(Vehicle,'Axle2_PressureAbstract_DiscDisc_Sedan_Hamba');
Vehicle.Brakes.Axle1.Caliper.lCylinderDiameter.Value = Vehicle.Brakes.Axle1.Caliper.lCylinderDiameter.Value*5;

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF_MFSwift_steady_fwd3D_FuelCell';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 42: Hamba 15DOF, MFeval, 1D Fuel Cell
veh_ind = veh_ind+1;
Vehicle = Vehicle_164;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1_CVpCV_FC');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'FuelCell_A1_default');

Vehicle = sm_car_vehcfg_setBrakes(Vehicle,'Axle2_PressureAbstract_DiscDisc_Sedan_Hamba');
Vehicle.Brakes.Axle1.Caliper.lCylinderDiameter.Value = Vehicle.Brakes.Axle1.Caliper.lCylinderDiameter.Value*5;

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF_MFEval_steady_fwd3D_FuelCell';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 43: Real-Time Basic, MFeval with lintra
veh_ind = veh_ind+1;
Vehicle = Vehicle_170;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFEval_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFEval_CAD_213_40R21','TireA2');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA2');
Vehicle.Chassis.SuspA1.Simple.Roll.d.Value = Vehicle.Chassis.SuspA1.Simple.Roll.d.Value*0.5;
Vehicle.Chassis.SuspA2.Simple.Roll.d.Value = Vehicle.Chassis.SuspA2.Simple.Roll.d.Value*0.5;
Vehicle.Chassis.SuspA1.Simple.Roll.K.Value = Vehicle.Chassis.SuspA1.Simple.Roll.K.Value*0.5;
Vehicle.Chassis.SuspA2.Simple.Roll.K.Value = Vehicle.Chassis.SuspA2.Simple.Roll.K.Value*0.5;
Vehicle.config = 'Hamba_15DOF_MFEval_lintra_f1Dr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 44: Real-Time Full, MFeval with lintra
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFEval_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFEval_CAD_213_40R21','TireA2');
Vehicle = sm_car_vehcfg_setTireDyn(Vehicle,'lintra','TireA2');
Vehicle.config = 'Hamba_dwb_MFEval_lintra_f1Dr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 45: Makhulu dwb, MFSwift, 1D Fuel Cell
veh_ind = veh_ind+1;
Vehicle = Vehicle_145;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1_CVpCV_FC');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'FuelCell_A1_default');

Vehicle = sm_car_vehcfg_setBrakes(Vehicle,'Axle2_PressureAbstract_DiscDisc_Bus_Makhulu');
Vehicle.Brakes.Axle1.Caliper.lCylinderDiameter.Value = Vehicle.Brakes.Axle1.Caliper.lCylinderDiameter.Value*5;

% Assemble configuration description in string
Vehicle.config = 'Makhulu_dwb_MFSwift2x_steady_fwd3D_FuelCell';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 46: Makhulu dwb, MFeval, 1D Fuel Cell
veh_ind = veh_ind+1;
Vehicle = Vehicle_143;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1_CVpCV_FC');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'FuelCell_A1_default');

Vehicle = sm_car_vehcfg_setBrakes(Vehicle,'Axle2_PressureAbstract_DiscDisc_Bus_Makhulu');
Vehicle.Brakes.Axle1.Caliper.lCylinderDiameter.Value = Vehicle.Brakes.Axle1.Caliper.lCylinderDiameter.Value*5;

% Assemble configuration description in string
Vehicle.config = 'Makhulu_dwb_MFEval_steady_fwd3D_FuelCell';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 47: Sedan, MFeval, Battery 2 Motor for Regen
veh_ind = veh_ind+1;
Vehicle = Vehicle_166;
vehcfg = Vehicle.config;

Vehicle.Brakes.class.Value = 'PressureAbstract_DiscDisc';
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_A1_A2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'None');

% Assemble configuration description in string
Vehicle.config = [vehcfg '_regen'];

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 48: Sedan, MFSwift, Battery 2 Motor for Regen
veh_ind = veh_ind+1;
Vehicle = Vehicle_167;
vehcfg = Vehicle.config;

Vehicle.Brakes.class.Value = 'PressureAbstract_DiscDisc';
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_A1_A2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'None');

% Assemble configuration description in string
Vehicle.config = [vehcfg '_regen'];

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 49: Sedan, MFeval, Ideal 4 motor
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setPower(Vehicle,'Ideal_L1_R1_L2_R2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'None');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_S1S2_1D_1D_HA');

% Assemble configuration description in string
Vehicle.config = [vehcfg '_4motor'];

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 50: Sedan, MFSwift, Ideal 4 motor
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setPower(Vehicle,'Ideal_L1_R1_L2_R2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'None');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_S1S2_1D_1D_HA');

% Assemble configuration description in string
Vehicle.config = [vehcfg '_4motor'];

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 51: Achilles, MFEval, Ideal 2 motor
veh_ind = veh_ind+1;

vehcfg_set = {
    'Aero',         'FSAE_Achilles',                                '';...
    'Body',         'FSAE_Achilles',                                '';...
    'BodyGeometry', 'FSAE_Achilles',                                '';...
    'BodyLoad',     'None',                                         '';...
    'Passenger',    'None',                                         '';...
    'Power',        'Ideal_A1_A2_default',                          '';...
    'Brakes',       'Axle2_PedalAbstract_DiscDisc_FSAE_Achilles',   '';...
    'Springs',      'Axle2_Independent',                            'AClinA1_AClinA2';...
    'Dampers',      'Axle2_Independent',                            'AClinA1_AClinA2';...
    'Susp',         'DwSarmAbcrRarmu_FSAE_Achilles_f',              'SuspA1';
    'Susp',         'DwSarmAbcrRarmuNS_FSAE_Achilles_r',            'SuspA2';
    'Steer',        'WheelDrivenRack1UJoint_Achilles',              'SuspA1';...
    'Steer',        'None_default',                                 'SuspA2';...
    'DriverHuman',  'None',                                         'SuspA1';...
    'AntiRollBar',  'DroplinkRod_FSAE_Achilles_BC_f',               'SuspA1';...
    'AntiRollBar',  'DroplinkRod_FSAE_Achilles_BC_r',               'SuspA2';...
    'Tire',         'MFEval_Generic_190_50R10',                     'TireA1';
    'Tire',         'MFEval_Generic_190_50R10',                     'TireA2';
    'TireDyn',      'steady',                                       'TireA1';
    'TireDyn',      'steady',                                       'TireA2';
    'Driveline',    'A2_D1D2_1D_1D_HL',                                   ''};

Vehicle = sm_car_vehcfg_assemble_vehicle(vehcfg_set);
Vehicle.config = 'Achilles_dwpull_MFEval_steady_f1Dr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 51: Achilles, MFSwift, Ideal 2 motor
veh_ind = veh_ind+1;

vehcfg_set = {
    'Aero',         'FSAE_Achilles',                                '';...
    'Body',         'FSAE_Achilles',                                '';...
    'BodyGeometry', 'FSAE_Achilles',                                '';...
    'BodyLoad',     'None',                                         '';...
    'Passenger',    'None',                                         '';...
    'Power',        'Ideal_A1_A2_default',                          '';...
    'Brakes',       'Axle2_PedalAbstract_DiscDisc_FSAE_Achilles',   '';...
    'Springs',      'Axle2_Independent',                            'AClinA1_AClinA2';...
    'Dampers',      'Axle2_Independent',                            'AClinA1_AClinA2';...
    'Susp',         'DwSarmAbcrRarmu_FSAE_Achilles_f',              'SuspA1';
    'Susp',         'DwSarmAbcrRarmuNS_FSAE_Achilles_r',            'SuspA2';
    'Steer',        'WheelDrivenRack1UJoint_Achilles',              'SuspA1';...
    'Steer',        'None_default',                                 'SuspA2';...
    'DriverHuman',  'None',                                         'SuspA1';...
    'AntiRollBar',  'DroplinkRod_FSAE_Achilles_BC_f',               'SuspA1';...
    'AntiRollBar',  'DroplinkRod_FSAE_Achilles_BC_r',               'SuspA2';...
    'Tire',         'MFSwift_Generic_190_50R10',                    'TireA1';
    'Tire',         'MFSwift_Generic_190_50R10',                    'TireA2';
    'TireDyn',      'steady',                                       'TireA1';
    'TireDyn',      'steady',                                       'TireA2';
    'Driveline',    'A2_D1D2_1D_1D_HL',                                   ''};

Vehicle = sm_car_vehcfg_assemble_vehicle(vehcfg_set);
Vehicle.config = 'Achilles_dwpull_MFSwift_steady_f1Dr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 52: Sedan, MFeval, four wheel steering
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'DwSarmAarm_Sedan_Hamba_f','SuspA2');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Rack_Sedan_Hamba_r','SuspA2');

% Since front suspension (with steering) has been placed on rear
% also put springs and dampers from front on rear
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.Sedan_Hamba_Linear_A1;


% Assemble configuration description in string
Vehicle.config = [vehcfg '_4whlstr'];

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 53: Sedan, MFSwift, four wheel steering
veh_ind = veh_ind+1;
Vehicle = Vehicle_140;
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'DwSarmAarm_Sedan_Hamba_f','SuspA2');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Rack_Sedan_Hamba_r','SuspA2');

% Since front suspension (with steering) has been placed on rear
% also put springs and dampers from front on rear
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.Sedan_Hamba_Linear_A1;

% Assemble configuration description in string
Vehicle.config = [vehcfg '_4whlstr'];

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 54: Sedan, MFeval, 2 Motor no cooling, four wheel steering
veh_ind = veh_ind+1;

Vehicle = Vehicle_166;
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA2');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'None');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF2Mot_MFEval_steady_fCVpCVr1D_4whlstr';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 55: Sedan, MFSwift, 2 Motor no cooling, four wheel steering
veh_ind = veh_ind+1;

Vehicle = Vehicle_167;
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA2');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'None');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF2Mot_MFSwift_steady_fCVpCVr1D_4whlstr';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 56: Sedan Hamba MFMbody
veh_ind = veh_ind+1;

Vehicle = Vehicle_140;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 57: Sedan Hamba MFMbody Live Axle
veh_ind = veh_ind+1;

Vehicle = Vehicle_159;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 58: Sedan Hamba MFMbody EMotor 2x
veh_ind = veh_ind+1;

Vehicle = Vehicle_161;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 59: Sedan Hamba MFMbody EMotor 3x
veh_ind = veh_ind+1;

Vehicle = Vehicle_163;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 60: Sedan Hamba MFMbody, 15DOF
veh_ind = veh_ind+1;

Vehicle = Vehicle_165;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 61: Sedan Hamba MFMbody, 15DOF E2x Cool
veh_ind = veh_ind+1;

Vehicle = Vehicle_167;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 62: Sedan Hamba MFMbody, 15DOF E3x Cool
veh_ind = veh_ind+1;

Vehicle = Vehicle_169;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 63: Sedan Hamba MFMbody, 15DOF Fuel Cell
veh_ind = veh_ind+1;

Vehicle = Vehicle_173;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 64: Sedan Hamba MFMbody, 15DOF E2x Reg
veh_ind = veh_ind+1;

Vehicle = Vehicle_180;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 65: FSAE Achilles MFMbody
veh_ind = veh_ind+1;

Vehicle = Vehicle_184;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_190_50R10','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_190_50R10','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 66: Makhulu 6whl MFMbody
veh_ind = veh_ind+1;

Vehicle = Vehicle_145;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_270_70R22','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_2x_CAD_270_70R22','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);


%% Custom Configuration 67: Makhulu 4whl MFMbody
veh_ind = veh_ind+1;

Vehicle = Vehicle_146;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_270_70R22','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_270_70R22','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 68: Makhulu 6whl MFMbody
veh_ind = veh_ind+1;

Vehicle = Vehicle_177;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_270_70R22','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_2x_CAD_270_70R22','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 69: Hamba 15DOF steady_A2_D1D2_1D_1D_HL MFMbody
veh_ind = veh_ind+1;

Vehicle = Vehicle_170;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 70: Hamba dwb steady ideal 4motor MFMbody
veh_ind = veh_ind+1;

Vehicle = Vehicle_182;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 71: Achilles DW Decoupled MFeval
veh_ind = veh_ind+1;

Vehicle = Vehicle_183;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'DwSdecRupr_Achilles_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'DwSdecRuprNS_Achilles_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Decoupled','ACdecLinA1_ACdecLinA2');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Decoupled','ACdecLinA1_ACdecLinA2');
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'None','SuspA1');
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'None','SuspA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'_dwpull','_dwdec');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 71: Achilles DW Decoupled MFSwift
veh_ind = veh_ind+1;

Vehicle = Vehicle_204;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFSwift_Generic_190_50R10','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFSwift_Generic_190_50R10','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFEval','MFSwift');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 72: FSAE Achilles MFMbody
veh_ind = veh_ind+1;

Vehicle = Vehicle_205;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_190_50R10','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_190_50R10','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFSwift','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 73: Achilles FiveLink Decoupled MFeval
veh_ind = veh_ind+1;

Vehicle = Vehicle_204;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L5SdecRupr_Achilles_f','SuspA1');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'dwdec','5ldec');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 74: Achilles FiveLink Decoupled MFSwift
veh_ind = veh_ind+1;

Vehicle = Vehicle_205;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L5SdecRupr_Achilles_f','SuspA1');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'dwdec','5ldec');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 75: Achilles FiveLink Decoupled MFMbody
veh_ind = veh_ind+1;

Vehicle = Vehicle_206;
vehcfg = Vehicle.config;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L5SdecRupr_Achilles_f','SuspA1');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'dwdec','5ldec');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 76: Hamba 15DOF, MFEval, Electric 4Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_139;
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_L1_R1_L2_R2_default');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_S1S2_1D_1D_HA');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'Liquid_Loop1');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF4MotC_MFEval_steady_f1Dr1D4sh';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 78: Hamba 15DOF, MFSwift, Electric 4Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_210; % 15 DOF MFEval
vehcfg = Vehicle.config;

% Swap in MF-Swift Tires
Vehicle.Chassis.TireA1 = VDatabase.Tire.MFSwift_213_40R21;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_213_40R21;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFSwift_213_40R21;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_213_40R21;

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFEval','MFSwift');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 79: Hamba 15DOF, MFMbody, Electric 4Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_210;  % 15 DOF MFEval
vehcfg = Vehicle.config;

% Swap in Magic Formula Tire Models from Simscape Multibody
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFEval','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 80: Achilles, DoubleWisbone, Electric 4Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_198;  
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAarm_FSAE_Achilles_f;
Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAarmNSC_FSAE_Achilles_r;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_Achilles_LA_f;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_Achilles_LA_r;
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.FSAE_Achilles_DW_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.FSAE_Achilles_DW_Linear_A2;
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.FSAE_Achilles_DW_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.FSAE_Achilles_DW_Linear_A2;
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_L1_R1_L2_R2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'Liquid_Loop1');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_S1S2_1D_1D_HA');
Vehicle = sm_car_vehcfg_setBodyGeometry(Vehicle,'CAD_FSAE_Achilles');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'WheelDrivenRack1UJoint_Ch2_Achilles','SuspA1');

% Assemble configuration description in string
vehcfg = strrep(vehcfg,'dwpull','DWishbone');
Vehicle.config = strrep(vehcfg,'steady','4MotorCool');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 81: Achilles, DWDecoupled, Electric 4Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_206;  % 15 DOF MFEval
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_L1_R1_L2_R2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'Liquid_Loop1');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_S1S2_1D_1D_HA');
Vehicle = sm_car_vehcfg_setBodyGeometry(Vehicle,'CAD_FSAE_Achilles');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'WheelDrivenRack1UJoint_Ch2_Achilles','SuspA1');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'steady','4MotorCool');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 82: Achilles, DWPushrod, Electric 4Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_198;  
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setPower(Vehicle,'Electric_L1_R1_L2_R2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'Liquid_Loop1');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_S1S2_1D_1D_HA');
Vehicle = sm_car_vehcfg_setBodyGeometry(Vehicle,'CAD_FSAE_Achilles');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'WheelDrivenRack1UJoint_Ch2_Achilles','SuspA1');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'steady','4MotorCool');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 83: HambaLG MFMbody
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;  
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFEval','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 84: Hamba MFMbody Bushings
veh_ind = veh_ind+1;
Vehicle = Vehicle_189;  
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_S1S2_1D_1D_HA');
Vehicle = sm_car_vehcfg_setPower(Vehicle,'Ideal_L1_R1_L2_R2_default');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'None');

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L3aSlinkfAlinkr_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSubframeConn(Vehicle,'A1','UA', 'BushArm_AxRad_Sef_DW_UA');
Vehicle = sm_car_vehcfg_setSubframeConn(Vehicle,'A1','LAF','BushLink_AxRad_Sef_S2LAF_LAF');
Vehicle = sm_car_vehcfg_setSubframeConn(Vehicle,'A1','LAR','BushLink_AxRad_Sef_S2LAF_LAR');

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L5SlinkrAlinkr_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setSubframeConn(Vehicle,'A2','UAF','BushLink_AxRad_Ser_5LS2R_UAF');
Vehicle = sm_car_vehcfg_setSubframeConn(Vehicle,'A2','LAF','BushLink_AxRad_Ser_5LS2R_LAF');
Vehicle = sm_car_vehcfg_setSubframeConn(Vehicle,'A2','UAR','BushLink_AxRad_Ser_5LS2R_UAR');
Vehicle = sm_car_vehcfg_setSubframeConn(Vehicle,'A2','LAR','BushLink_AxRad_Ser_5LS2R_LAR');

Vehicle.Chassis.SuspA1.Linkage.LowerArmF_to_Subframe.RadialSpring.Law.Value = 'Maxwell_SLS';
Vehicle.Chassis.SuspA1.Linkage.UpperArmF_to_Subframe.RadialSpring.Law.Value = 'Table';
Vehicle.Chassis.SuspA2.Linkage.UpperArmF_to_Subframe.RadialDamper.Law.Value = 'Table';

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'steady','bushings');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 88: HambaLG, MacPherson
veh_ind = veh_ind+1;
Vehicle = Vehicle_216;  
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.MacaAupr_Sedan_HambaLG_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_HambaLG_mc_f;
Vehicle.Chassis.SuspA1.AntiRollBar.SubframeConnection = VDatabase.Subframe_Conn.BushARB_Ax3_SLGf_MacP; 
Vehicle.Chassis.SuspA1.AntiRollBar.SubframeConnection.class.Value = 'Rigid_1Rev';
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Sedan_HambaLG_Mac_Linear_A1;
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.Sedan_HambaLG_Mac_Linear_A1;

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'dwb_','MacPh_');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 86: HambaLG, S2LAF ARB to Upper Arm, Rigid
veh_ind = veh_ind+1;
Vehicle = Vehicle_216;  
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.L3aSlinkfAupr_Sedan_HambaLG_f;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_Sedan_HambaLG_Upr_f;

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'dwb_','dwbAU_');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 87: HambaLG, S2LAF ARB to Upper Arm, Bushings
veh_ind = veh_ind+1;
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA1.Linkage.Upper_Arm_to_Subframe = VDatabase.Subframe_Conn.BushArm_Ax3_SLGf_S2LAF_UA;
Vehicle.Chassis.SuspA1.Linkage.LowerArmR_to_Subframe = VDatabase.Subframe_Conn.BushLink_Ax3_SLGf_S2LAF_LAR;
Vehicle.Chassis.SuspA1.Linkage.LowerArmF_to_Subframe = VDatabase.Subframe_Conn.BushLink_Ax3_SLGf_S2LAF_LAF;
Vehicle = sm_car_vehcfg_setSubframeConn(Vehicle,'A1','ARB','BushARB_Ax3_SLGf_S2LAF');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'steady','bushings');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 85: Achilles Pushrod, MFeval, Ideal 2 motor
veh_ind = veh_ind+1;
Vehicle = Vehicle_183;  
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAbcrRarml_FSAE_Achilles_f;
Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAbcrRarmlNS_FSAE_Achilles_r;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_AchillesPush_BC_f;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_AchillesPush_BC_r;
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.FSAE_Achilles_Push_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.FSAE_Achilles_Push_Linear_A2;
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.FSAE_Achilles_Push_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.FSAE_Achilles_Push_Linear_A2;

Vehicle.config = strrep(vehcfg,'dwpull','dwpush');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 85: Achilles Pushrod, MFSwift, Ideal 2 motor
veh_ind = veh_ind+1;
Vehicle = Vehicle_184;  
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAbcrRarml_FSAE_Achilles_f;
Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAbcrRarmlNS_FSAE_Achilles_r;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_AchillesPush_BC_f;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_AchillesPush_BC_r;
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.FSAE_Achilles_Push_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.FSAE_Achilles_Push_Linear_A2;
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.FSAE_Achilles_Push_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.FSAE_Achilles_Push_Linear_A2;

Vehicle.config = strrep(vehcfg,'dwpull','dwpush');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 85: Achilles Pushrod, MFbody, Ideal 2 motor
veh_ind = veh_ind+1;
Vehicle = Vehicle_198;  
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAbcrRarml_FSAE_Achilles_f;
Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAbcrRarmlNS_FSAE_Achilles_r;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_AchillesPush_BC_f;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_AchillesPush_BC_r;
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.FSAE_Achilles_Push_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.FSAE_Achilles_Push_Linear_A2;
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.FSAE_Achilles_Push_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.FSAE_Achilles_Push_Linear_A2;

Vehicle.config = strrep(vehcfg,'dwpull','dwpush');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 85: Achilles Pushrod, MFMBody, Electric 4Motor Cooling
veh_ind = veh_ind+1;
Vehicle = Vehicle_215;  
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.DwSarmAbcrRarml_FSAE_Achilles_f;
Vehicle.Chassis.SuspA2.Linkage = VDatabase.Linkage.DwSarmAbcrRarmlNS_FSAE_Achilles_r;
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_AchillesPush_BC_f;
Vehicle.Chassis.SuspA2.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_FSAE_AchillesPush_BC_r;
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.FSAE_Achilles_Push_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.FSAE_Achilles_Push_Linear_A2;
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.FSAE_Achilles_Push_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.FSAE_Achilles_Push_Linear_A2;

Vehicle.config = strrep(vehcfg,'dwpull','dwpush');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 89: Sedan Hamba MFeval Twist Beam
veh_ind = veh_ind+1;

Vehicle = Vehicle_139;
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA2 = VDatabase.Susp.TwistBeam_Sedan_Hamba_r;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_TwistBeam_Linear_A2;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.Sedan_Hamba_TwistBeam_A2;

% Assemble configuration description in string
Vehicle.config = strrep(Vehicle.config,'dwb','TwistBeam');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 89: Sedan Hamba, Swift, Twist Beam
veh_ind = veh_ind+1;

Vehicle = Vehicle_140;
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA2 = VDatabase.Susp.TwistBeam_Sedan_Hamba_r;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_TwistBeam_Linear_A2;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.Sedan_Hamba_TwistBeam_A2;

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFEval','MFSwift');
Vehicle.config = strrep(Vehicle.config,'dwb','TwistBeam');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 89: Sedan Hamba MFMbody Twist Beam
veh_ind = veh_ind+1;

Vehicle = Vehicle_139;
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA2 = VDatabase.Susp.TwistBeam_Sedan_Hamba_r;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_TwistBeam_Linear_A2;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.Sedan_Hamba_TwistBeam_A2;

Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_CAD_213_40R21','TireA2');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFEval','MFMbody');
Vehicle.config = strrep(Vehicle.config,'dwb','TwistBeam');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 90: SUV Landy, 15DOF, MFMBody
veh_ind = veh_ind+1;
Vehicle = Vehicle_002;
VDatabase = evalin('base','VDatabase');
Vehicle.Chassis.Body = VDatabase.Body.SUV_Landy;
Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.CAD_SUV_Landy;
Vehicle.Chassis.Body.BodyLoad = VDatabase.BodyLoad.None;
Vehicle.Chassis.Body.Passenger = VDatabase.Passenger.SUV_Landy_1011;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_SUV_Landy_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_SUV_Landy_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Landy_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'SUV_Landy','SuspA1');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFMbody_235_80R17;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_235_80R17;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFMbody_235_80R17;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_235_80R17;

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_SUV_Landy_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_SUV_Landy_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_SUV_Landy_f;

%{
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft.l.Value = 0.3;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft.l.Value = 0.3;
Vehicle.Powertrain.Driveline.DifferentialA1.ShaftOutL.sInboard.Value(3) = 0.1;
Vehicle.Powertrain.Driveline.DifferentialA1.ShaftOutR.sInboard.Value(3) = 0.1;
Vehicle.Powertrain.Driveline.DifferentialA1.ShaftOutL.l.Value = 0.35;
Vehicle.Powertrain.Driveline.DifferentialA1.ShaftOutR.l.Value = 0.35;
%}

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Sedan_Hamba;

% Assemble configuration description in string
Vehicle.config = 'Landy_15DOF_MFMbody_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 91: 15DOF, Swift
veh_ind = veh_ind+1;
Vehicle = Vehicle_228;
VDatabase = evalin('base','VDatabase');

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_SUV_Landy_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_SUV_Landy_r','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Landy_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'None_default','SuspA2');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'SUV_Landy','SuspA1');

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFSwift_235_80R17;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_235_80R17;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFSwift_235_80R17;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_235_80R17;

Vehicle.Powertrain.Driveline.DifferentialA1 = VDatabase.Differential.Gear1DShafts3D_SUV_Landy_f;
Vehicle.Powertrain.Driveline.DriveshaftL1.Shaft = VDatabase.Shaft.Rigid_SUV_Landy_f;
Vehicle.Powertrain.Driveline.DriveshaftR1.Shaft = VDatabase.Shaft.Rigid_SUV_Landy_f;

Vehicle.Brakes = VDatabase.Brakes.Axle2_PedalAbstract_DiscDisc_Sedan_Hamba;

% Assemble configuration description in string
Vehicle.config = 'Landy_15DOF_MFSwift_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 92: Rigid Axle, 2 Trailing Arm, Panhard Rod, MFMBody
veh_ind = veh_ind+1;
Vehicle = Vehicle_228;
Vehicle.Chassis.SuspA1 = VDatabase.Susp.AxleTA2PR_SUV_Landy_f;
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'DragCrossWheelDriven_SUV_Landy_f','SuspA1');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Interconnected','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.SUV_Landy_TA2PR_AsymmetricLinear_A1;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Interconnected','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.SUV_Landy_TA2PR_AsymmetricLinear_A1;
Vehicle.Chassis.SuspA2 = VDatabase.Susp.AxleTA3_SUV_Landy_r;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.SUV_Landy_TA3_Linear_A2;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.SUV_Landy_TA3_Linear_A2;
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'DragCrossActuator_SUV_Landy_r','SuspA2');

% Assemble configuration description in string
Vehicle.config = 'Landy_Ax2APanTrail_MFMBody_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 93: Rigid Axle, Double Wishbone, 4TA Watts, MFMBody
veh_ind = veh_ind+1;
Vehicle = Vehicle_228;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'DwSarmAarm_SUV_Landy_f','SuspA1');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Independent','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.SUV_Landy_DW_Linear_A1;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Independent','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.SUV_Landy_DW_Linear_A1;

Vehicle = sm_car_vehcfg_setSteer(Vehicle,'RackWheel_SUV_Landy_f','SuspA1');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'SUV_Landy','SuspA1');
Vehicle.Chassis.SuspA1.AntiRollBar = VDatabase.AntiRollBar.DroplinkRod_SUV_Landy_LA_f;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'AxleTA4Watts_SUV_Landy_r','SuspA2');
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.SUV_Landy_TA4Watts_Linear_A2;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.SUV_Landy_TA4Watts_Linear_A2;
Vehicle.Chassis.SuspA2.AxleTA4Watts.Bumpstop.class.Value = 'None';

% Assemble configuration description in string
Vehicle.config = 'Landy_Ax4Watts_MFMBody_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 93: Rigid Axle, 2TA Panhard, 4TA Watts, MFMBody, Variable Damping Force
veh_ind = veh_ind+1;
Vehicle = Vehicle_231;

Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.SUV_Landy_DW_ForceEndstopNL_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.SUV_Landy_TA4Watts_ForceEndstopNL_A2;

% Assemble configuration description in string
Vehicle.config = 'Landy_Ax4Watts_MFMBody_vDamperF_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 94: Hamba, Variable Steering Ratio
veh_ind = veh_ind+1;
Vehicle = Vehicle_189;
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'RackWheelVarRatio_Sedan_Hamba_f','SuspA1');

Vehicle.config = 'Hamba_dwb_MFMbody_steady_RackWheelVarRatio';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 95: Hamba, Variable Steering Ratio
veh_ind = veh_ind+1;
Vehicle = Vehicle_189;
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'RackWheelByWire_Sedan_Hamba_f','SuspA1');

Vehicle.config = 'Hamba_dwb_MFMbody_steady_RackWheelByWire';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 96: Sedan, MFMBody, four wheel steering
veh_ind = veh_ind+1;
Vehicle = Vehicle_189;
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'DwSarmAarm_Sedan_Hamba_f','SuspA2');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Rack_Sedan_Hamba_r','SuspA2');

% Since front suspension (with steering) has been placed on rear
% also put springs and dampers from front on rear
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.Sedan_Hamba_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.Sedan_Hamba_Linear_A1;

% Assemble configuration description in string
Vehicle.config = [vehcfg '_4whlstr'];

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 97: Sedan, MFMbody, 2 Motor no cooling, four wheel steering
veh_ind = veh_ind+1;

Vehicle = Vehicle_194;
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'Simple15DOF_Sedan_Hamba_f','SuspA2');
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_None','NoSpringA1_NoSpringA2_None');
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_None','None_None_None');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Ackermann_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setPowerCooling(Vehicle,'None');

% Assemble configuration description in string
Vehicle.config = 'Hamba_15DOF2Mot_MFMbody_steady_fCVpCVr1D_4whlstr';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 98: SedanLG, MFMbody, 2 Motor no cooling S2LAF ARB Damper, 5LinkNoSteer
veh_ind = veh_ind+1;

Vehicle = Vehicle_189;  
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L3aSlinkfAdam_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'DroplinkRod_Sedan_Hamba_Dam_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L5SlinkcAuprNS_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'DroplinkRod_Sedan_Hamba_5LUpr_r','SuspA2');
%Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
%Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_MFMbody_steady_S2LAFarbD_5Llac';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);



%% Custom Configuration 99: SedanLG, MFMbody, 2 Motor no cooling S2LAR ARB Damper, 5LinkNoSteer
veh_ind = veh_ind+1;

Vehicle = Vehicle_189;  
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L3aSlinkrAdam_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'DroplinkRod_Sedan_Hamba_Dam_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L5SlinkcAuprNS_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'DroplinkRod_Sedan_Hamba_5LUpr_r','SuspA2');
%Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
%Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_MFMbody_steady_S2LARarbD_5Llac';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 100: Sedan, MFMbody, LUT Susp F, 15DOF R
veh_ind = veh_ind+1;

Vehicle = Vehicle_193;  
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'LUT_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'DriverWheel_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setDriverHuman(Vehicle,'Sedan_Hamba','SuspA1');
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_1D_1D_HA');
Vehicle.Chassis.SuspA1.LUT.Compliance = VDatabase.Susp_Compliance.Compliance_Tr3Ro3_Sef_LUT_Whl;
Vehicle.Chassis.SuspA1.LUT.Compliance.class.Value = 'Rigid';

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'15DOF','LUTf');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);


%% Custom Configuration 101: SUV, MFMbody, DWish F, PanRod R
veh_ind = veh_ind+1;

Vehicle = Vehicle_231;  
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA2 = VDatabase.Susp.AxleTA2PRNoSteer_Sedan_HambaLG_r;
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Interconnected','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.SUV_Landy_DW_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.SUV_Landy_TA2PRNoSteer_AsymmetricLinear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Interconnected','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.SUV_Landy_DW_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.SUV_Landy_TA2PRNoSteer_AsymmetricLinear_A2;

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'Ax4Watts','DWBpanRodNoSteer');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 102: SUV Landy, Hydropneumatic Susp, 2 Trailing Arm, Panhard Rod, MFMBody
veh_ind = veh_ind+1;

Vehicle = Vehicle_230;  
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Interconnected','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.SUV_Landy_TA2PR_AsymmetricAirOilPiston_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.SUV_Landy_TA3_AirOilPiston_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Interconnected','None_None_None');

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'Ax2APanTrail','Ax2APanTrailHydroA1A2');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);


%% Custom Configuration 103: Sedan Hamba LG, MFMbody, DWish F, PanRod R

veh_ind = veh_ind+1;
Vehicle = Vehicle_227;  
vehcfg = Vehicle.config;

Vehicle.Chassis.Body.BodyGeometry = VDatabase.BodyGeometry.Sedan_Hamba;
Vehicle = sm_car_vehcfg_setDrv(Vehicle,'A2_D1D2_1D_1D_HL');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_213_40R21','TireA1');
Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_213_40R21','TireA2');
Vehicle = sm_car_vehcfg_setPeopleOnOff(Vehicle,[1 0 0 0 0],'SuspA1');
Vehicle.Chassis.SuspA1.Linkage                        = VDatabase.Linkage.MacaAupr_Sedan_Hamba_f;
Vehicle.Chassis.SuspA1.AntiRollBar                    = VDatabase.AntiRollBar.DroplinkRod_Sedan_Hamba_mc_f;
Vehicle.Chassis.SuspA2 = VDatabase.Susp.AxleTA2PRNoSteer_Sedan_HambaLG_r;
Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Interconnected','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.Sedan_Hamba_Mac_Linear_A1;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.SUV_Landy_TA2PRNoSteer_AsymmetricLinear_A2;
Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Interconnected','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.Sedan_Hamba_Mac_Linear_A1;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.SUV_Landy_TA2PRNoSteer_AsymmetricLinear_A2;

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'TwistBeam','MacPpanRodNoSteer');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 104: Sedan Hamba LG, MFMbody, MacPherson Split LA F, PanRod R

veh_ind = veh_ind+1;
Vehicle = Vehicle_242;  
vehcfg = Vehicle.config;

Vehicle.Chassis.SuspA1.Linkage = VDatabase.Linkage.Macl2Aupr_Sedan_Hamba_f;

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MacPpanRodNoSteer','MacPSpLApanRodNoSteer');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 105: Sedan Hamba , MFMbody, ABS

veh_ind = veh_ind+1;
Vehicle = Vehicle_156;  
vehcfg = Vehicle.config;

Vehicle.Chassis.TireA1 = VDatabase.Tire.MFMbody_213_40R21;
Vehicle.Chassis.TireA1.TireBody = VDatabase.TireBody.CAD_213_40R21;
Vehicle.Chassis.TireA2 = VDatabase.Tire.MFMbody_213_40R21;
Vehicle.Chassis.TireA2.TireBody = VDatabase.TireBody.CAD_213_40R21;

% Assemble configuration description in string
Vehicle.config = strrep(vehcfg,'MFEval','MFMbody');

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 106: Rigid Axle, 2 Trailing Arm, Panhard Rod, MFMBody
veh_ind = veh_ind+1;
Vehicle = Vehicle_228;

Vehicle.Chassis.SuspA1 = VDatabase.Susp.AxleTA2PR_SUV_Landy_f;
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'DragCrossWheelDriven_SUV_Landy_f','SuspA1');
Vehicle.Chassis.Spring.class.Value = 'Interconnected';
Vehicle.Chassis.Damper.class.Value = 'Interconnected';
%Vehicle = sm_car_vehcfg_setSpring(Vehicle,'Axle2_Interconnected','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Spring.Axle1 = VDatabase.Spring.SUV_Landy_TA2PR_AsymmetricNonlinear_A1;
%Vehicle = sm_car_vehcfg_setDamper(Vehicle,'Axle2_Interconnected','SHlinA1_SHlinA2_None');
Vehicle.Chassis.Damper.Axle1 = VDatabase.Damper.SUV_Landy_TA2PR_AsymmetricNonlinear_A1;

Vehicle.Chassis.SuspA2 = VDatabase.Susp.AxleTA3_SUV_Landy_r;
Vehicle.Chassis.Spring.Axle2 = VDatabase.Spring.SUV_Landy_TA3_Nonlinear_A2;
Vehicle.Chassis.Damper.Axle2 = VDatabase.Damper.SUV_Landy_TA3_Nonlinear_A2;

Vehicle = sm_car_vehcfg_setSteer(Vehicle,'DragCrossActuator_SUV_Landy_r','SuspA2');

% Assemble configuration description in string
Vehicle.config = 'Landy_Ax2APanTrailNL_MFMBody_steady_fCVpCVr1D';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);

%% Custom Configuration 107: SedanLG, MFMbody, 2 Motor no cooling S2LAR ARB Damper, 5LinkNoSteer
veh_ind = veh_ind+1;

Vehicle = Vehicle_189;  
vehcfg = Vehicle.config;

Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L3aSlinkrAdam_Sedan_Hamba_f','SuspA1');
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'DroplinkRod_Sedan_Hamba_Dam_f','SuspA1');
Vehicle = sm_car_vehcfg_setSusp(Vehicle,'L5SlinkrAupr_Sedan_Hamba_r','SuspA2');
Vehicle = sm_car_vehcfg_setAntiRollBar(Vehicle,'DroplinkRod_Sedan_Hamba_5LUpr_r','SuspA2');
Vehicle = sm_car_vehcfg_setSteer(Vehicle,'Rack_Sedan_Hamba_5LUpr_r','SuspA2');
%Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA1');
%Vehicle = sm_car_vehcfg_setTire(Vehicle,'MFMbody_Generic_235_50R24','TireA2');

% Assemble configuration description in string
Vehicle.config = 'Hamba_dwb_MFMbody_steady_S2LARarbD_5LlarAU';

% Save under Vehicle_###
veh_var_name = ['Vehicle_' pad(num2str(veh_ind),3,'left','0')]; 
eval([veh_var_name ' = Vehicle;']);
save(veh_var_name,veh_var_name);
disp([pad(veh_var_name,12) ': ' Vehicle.config]);


%% Return to main directory
curr_proj = simulinkproject;
cd(curr_proj.RootFolder)

