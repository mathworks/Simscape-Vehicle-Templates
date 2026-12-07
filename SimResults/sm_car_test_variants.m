% Script to test many configurations under many events
% Not a complete sweep of all combinations, but every variant is activated
% Copyright 2019-2024 The MathWorks, Inc.

maneuver_list = {...
    'Coastdown',              'COA';
    'CRG Mallory Park',       'CMP';
    'CRG Mallory Park F',     'CMF';
    'CRG Hockenheim',         'CHO';
    'CRG Hockenheim F',       'CHF';
    'CRG Kyalami',            'CKY';
    'CRG Kyalami F',          'CKF';
    'CRG Nurburgring N',      'CNN';
    'CRG Nurburgring N F',    'CNF';
    'CRG Suzuka',             'CSZ';
    'CRG Suzuka F',           'CSF';
    'CRG Pikes Peak',         'CPU';
    'CRG Pikes Peak Down',    'CPD';
    'CRG Plateau',            'CPL';
    'CRG Rough Road',         'CRR';
    'GS Uneven Road',         'GSU';
    'Mallory Park Obstacle',  'MPO';
    'Mallory Park',           'MPK';
    'Mallory Park CCW'        'MPC';
    'MCity',                  'MCI';
    'Double Lane Change',     'DLC';
    'Double Lane Change ISO3888',     'DLI';
    'Ice Patch',              'IPA';
    'CRG Slope',              'CSL';
    'WOT Braking',            'WOT';
    'Low Speed Steer',        'LSS';
    'Turn',                   'TUR';
    'Fishhook',               'FSH';
    'Ramp Steer',             'RST';
    'Sine With Dwell',        'SWD';
    'Slalom',                 'SLA';
    'Trailer Disturbance',    'TRD';
    'Testrig 4 Post Cycle 1'  'PS1';
    'Testrig 4 Post Data'     'PSD';
    'Skidpad',                'SKD';
    'Constant Radius Closed-Loop', 'RAD';
    'RDF Plateau',            'RDP';
    'RDF Rough Road',         'RDR';
    'Plateau Z Only',         'ZPL';
    'Rough Road Z Only',      'ZRR';
    'Drive Cycle FTP75',      'DCA';
    'Drive Cycle UrbanCycle1','DC1';
    };


% Script to test many configurations of vehicle model
prompt = {'Enter comment for test'};
dlgtitle = 'Comment for test sweep';
dims = [1 35];
definput = {''};
answer = inputdlg(prompt,dlgtitle,dims,definput);

% Generate and load all vehicle presets
sm_car_assemble_presets

cd(fileparts(which('Vehicle_000.mat')));
veh_data_sets = dir('Vehicle*.mat');
for vds_i=1:length(veh_data_sets)
    load(veh_data_sets(vds_i).name)
end
clear veh_data_sets vds_i

load Vehicle_000
Vehicle = Vehicle_000;

mdl = 'sm_car';
cd(fileparts(which(mdl)));
cd('SimResults')

% Open and configure model for fast simulations
open_system(mdl);
set_param([mdl '/Camera Frames'],'Commented','on');
set_param(mdl,'SimMechanicsOpenEditorOnUpdate','off');
sm_car_config_road(mdl,'Plane Grid')
sm_car_config_maneuver(mdl,'WOT Braking');
sm_car_load_trailer_data('sm_car','none');

% Disable warnings that come from Delft-Tyre
warning('off','Simulink:blocks:AssumingDefaultSimStateForSFcn');
warning('off','Simulink:blocks:AssumingDefaultSimStateForL2MSFcn');
warning('off','physmod:common:gl:sli:rtp:InvalidNonValueReferenceMask');

testnum = 0;
clear sm_car_res
now_string = datestr(now,'yymmdd_HHMM');

num_config = size(whos('-regexp','Vehicle_[0-9].*'),1);
results_foldername = [mdl '_' now_string];
%results_foldername = 'sm_car_201121_0028';
mkdir(results_foldername)

control_chg = 'none';

%% Test Set 1 - Main tests in Fast Restart, no MF-Swift
manv_set = {'WOT Braking','Low Speed Steer'};
solver_typ = {'variable step'};

% PARTIAL TEST
%veh_set1 = [0:1:15 16:16:112 113:1:127 128:1:147 161 163];
%veh_set1 = [0:1:7];

% FULL TEST
veh_set1 = [0:1:7 16:16:112 113:1:119 128:1:139 141 143 144 147 215 218 219 220 223 227 237 238];

trailer_set = {'none'};
driver_set  = {'Stanley'};

for veh_i = 1:length(veh_set1)
    for trl_i = 1:length(trailer_set)
        veh_suffix = pad(num2str(veh_set1(veh_i)),3,'left','0');

        % Load data without triggering variant selection
        sm_car_load_vehicle_data('none',veh_suffix);
        sm_car_load_trailer_data('none',trailer_set{trl_i});
        %sm_car_config_vehicle(mdl,false);

        % Loop over all solver types to be tested
        for slv_i = 1:length(solver_typ)
            sm_car_config_solver(mdl,solver_typ{slv_i});
            sm_car_config_vehicle(mdl,false); % config_solver can modify Vehicle
            set_param(mdl,'FastRestart','on')

            %  Simulation for 1e-3 to eliminate initialization time'
            temp_init_run = sim(mdl,'StopTime','1e-3'); % Eliminate init time

            %  Loop over set of maneuvers
            for m_i = 1:length(manv_set)
                sm_car_config_maneuver(mdl,manv_set{m_i});
                for d_i = 1:length(driver_set)
                    testnum = testnum+1;
                    if(isfield(Driver.Lateral,'class'))
                        Driver.Lateral.class.Value = driver_set{d_i};
                    end

                    % Assemble suffix for results image
                    trailer_type = sm_car_vehcfg_getTrailerType(bdroot);
                    Maneuver_suffix = char(maneuver_list(strcmp(maneuver_list(:,1),manv_set{m_i}),2));
                    driver_suffix   = driver_set{1}(1:2);
                    suffix_str  = ['Ca' veh_suffix 'Tr' trailer_type(1) '_Ma' Maneuver_suffix '_Dr' driver_suffix '_' get_param(bdroot,'Solver')];
                    test_suffix = pad(num2str(testnum),3,'left','0');
                    filenamefig = [mdl '_' now_string '_' test_suffix '_' suffix_str '.png'];
                    disp_str = suffix_str;

                    disp(['Run ' num2str(testnum) ' ' disp_str '****']);

                    % Save portion of test configuration to results variable
                    sm_car_res(testnum).Mane = manv_set{m_i};
                    sm_car_res(testnum).Driv = driver_set{d_i};
                    sm_car_res(testnum).Cars = Vehicle.config;
                    sm_car_res(testnum).Solv = get_param(bdroot,'Solver');

                    out = [];
                    try
                        out = sim(mdl);
                        test_success = 'Pass';
                    catch ME
                        disp(['Error: ' ME.message ', ' ME.identifier]);
                        Elapsed_Sim_Time = toc;
                        test_success = 'Fail';
                    end

                    if(~isempty(out))
                        % Simulation succeeded
                        logsout_sm_car = out.logsout_sm_car;
                        logsout_VehBus = logsout_sm_car.get('VehBus');
                        logsout_xCar = logsout_VehBus.Values.World.x;
                        logsout_yCar = logsout_VehBus.Values.World.y;
                        px0 = logsout_xCar.Data(1);
                        py0 = logsout_yCar.Data(1);
                        nStp = length(logsout_xCar.Time);
                        xFin = logsout_xCar.Data(end)-px0;
                        yFin = logsout_yCar.Data(end)-py0;

                        sm_car_plot1speed

                        saveas(gcf,['.\' results_foldername '\' filenamefig]);

                        figname = filenamefig;

                    else
                        % Simulation failed
                        nStp = -1;
                        xFin = 0;
                        yFin = 0;
                        figname = 'failed';
                    end

                    sm_car_res(testnum).Elap = Elapsed_Sim_Time;
                    sm_car_res(testnum).nStp = nStp;
                    sm_car_res(testnum).xFin = xFin;
                    sm_car_res(testnum).yFin = yFin;
                    sm_car_res(testnum).figname = figname;
                    sm_car_res(testnum).result = test_success;
                    sm_car_res(testnum).preset = veh_suffix;
                    sm_car_res(testnum).trailer_type = sm_car_vehcfg_getTrailerType('sm_car');
                end
            end
            set_param(mdl,'FastRestart','off') % Change test config
        end
    end
end

set_param(mdl,'FastRestart','off') % Change test config

sm_car_load_trailer_data('sm_car','none');

%% Test Set 1a - Main tests NO Fast Restart
manv_set = {'WOT Braking','Low Speed Steer'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
%veh_set = [8:1:15 120:1:127 140 142 145 146 146 161 163 184 217];
veh_set = [8 13 120 126 127 145 184 217];
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop


%% Test Set 2: Short Maneuvers
manv_set = {'Double Lane Change','Ice Patch'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [12 142 145 184 204];
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 3 -- Long Maneuvers
manv_set = {'Mallory Park','Mallory Park CCW'};
driver_set  = {'Stanley','Pure_Pursuit'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [12 142 116 143 166 169 184];
if(~verLessThan('MATLAB','9.11'))
    veh_set = [veh_set 195 198]; % Add Mbody tests
end
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 4 -- Steering
manv_set = {'Low Speed Steer'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [151:155];
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 5 -- Fixed Step Simple Suspension
manv_set = {'WOT Braking','Low Speed Steer','Turn'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'fixed step'};
veh_set = [4 116 124 141 145];
if(~verLessThan('MATLAB','9.11'))
    veh_set = [veh_set 199]; % Add Mbody tests
end
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 6 -- Trailers
manv_set = {'Double Lane Change'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [139 002 145];
trailer_set = {'none','03','02'};

if(~verLessThan('MATLAB','9.11'))
    veh_set = [veh_set 199]; % Add Mbody tests
    trailer_set = [trailer_set(:)' {'07'}];
end

plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 7 -- Trailer Disturbance
manv_set = {'Trailer Disturbance'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [189];
trailer_set = {'01','09'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 8 -- Testrig
manv_set = {'Testrig 4 Post Cycle 1','Testrig 4 Post Data'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [149];
trailer_set = {'none'};
plotstr = {'sm_car_plot5bodymeas'};
sm_car_test_variants_testloop

%% Test Set 9 -- Skidpad
manv_set = {'Skidpad', 'Constant Radius Closed-Loop'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [139 184 228 230 231 233 234];
if(~verLessThan('MATLAB','9.11'))
    veh_set = [veh_set 198]; % Add Mbody tests
end
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 9a -- Fishhook and more
manv_set = {'Fishhook','Sine With Dwell','Ramp Steer','Slalom', 'Coastdown'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [189 218 239];
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 9b -- Variable Damper
manv_set = {'Fishhook'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [232];
set_param('sm_car/Controller/Default','popup_damper_control_A1','Force');
set_param('sm_car/Controller/Default','popup_damper_control_A2','Force');
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

set_param('sm_car/Controller/Default','popup_damper_control_A1','None');
set_param('sm_car/Controller/Default','popup_damper_control_A2','None');

%% Test Set 9c -- Hydropneumatic
manv_set = {'Steering'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [241];
set_param('sm_car/Controller/Default','popup_spring_control_A1','Hydropneumatic');
set_param('sm_car/Controller/Default','popup_spring_control_A2','Hydropneumatic');
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

set_param('sm_car/Controller/Default','popup_spring_control_A1','None');
set_param('sm_car/Controller/Default','popup_spring_control_A2','None');


%% Test Set 10 -- ABS Test
% TEST SETUP IS UNIQUE
manv_set = {'Ice Patch'};            % Save portion of test configuration to results variable
driver_set  = {'Stanley'};
solver_typ = {'variable step'};

veh_set9 = {'hamba' 'hambalg'};
veh_suffix_set = [156 130];
trailer_set = {'none'};

for veh_i = 1:length(veh_set9)
    for m_i = 1:length(manv_set)
        for slv_i = 1:length(solver_typ)
            sm_car_config_solver(mdl,solver_typ{slv_i});
            for d_i = 1:length(driver_set)

                testnum = testnum+1;
                if(isfield(Driver,'Lateral'))
                    if(isfield(Driver.Lateral,'class'))
                        Driver.Lateral.class.Value = driver_set{d_i};
                    end
                end

                veh_suffix = pad(num2str(veh_suffix_set(veh_i)),3,'left','0');


                sm_car_load_vehicle_data('sm_car',veh_suffix); % Configure vehicle, then maneuver
                sm_car_config_maneuver(mdl,manv_set{m_i});

                % Assemble suffix for results image
                trailer_type = sm_car_vehcfg_getTrailerType(bdroot);
                Maneuver_suffix = char(maneuver_list(strcmp(maneuver_list(:,1),manv_set{m_i}),2));
                driver_suffix   = driver_set{1}(1:2);
                suffix_str = ['Ca' veh_suffix 'Tr' trailer_type(1) '_Ma' Maneuver_suffix '_Dr' driver_suffix '_' get_param(bdroot,'Solver')];
                test_suffix     = pad(num2str(testnum),3,'left','0');
                filenamefig = [mdl '_' now_string '_' test_suffix '_' suffix_str '.png'];
                disp_str = suffix_str;

                % disp(' ')
                disp(['Run ' num2str(testnum) ' ' disp_str '****']);

                % Save portion of test configuration to results variable
                sm_car_res(testnum).Mane = manv_set{m_i};
                sm_car_res(testnum).Driv = driver_set{d_i};
                sm_car_res(testnum).Cars = Vehicle.config;
                sm_car_res(testnum).Solv = get_param(bdroot,'Solver');

                out = [];
                try
                    out = sm_car_test_abs_function(veh_set9{veh_i});
                    test_success = 'Pass';
                catch
                    Elapsed_Sim_Time = toc;
                    test_success = 'Fail';
                end

                %set_param(mdl,'FastRestart','off') % Change test config


                if(~isempty(out))
                    % Simulation succeeded
                    logsout_sm_car = out.logsout_sm_car;
                    logsout_VehBus = logsout_sm_car.get('VehBus');
                    logsout_xCar = logsout_VehBus.Values.World.x;
                    logsout_yCar = logsout_VehBus.Values.World.y;
                    px0 = logsout_xCar.Data(1);
                    py0 = logsout_yCar.Data(1);
                    nStp = length(logsout_xCar.Time);
                    xFin = logsout_xCar.Data(end)-px0;
                    yFin = logsout_yCar.Data(end)-py0;

                    sm_car_plot2whlspeed
                    %subplot(2,2,3);

                    saveas(gcf,['.\' results_foldername '\' filenamefig]);

                    figname = filenamefig;

                else
                    % Simulation failed
                    nStp = -1;
                    xFin = 0;
                    yFin = 0;
                    figname = 'failed';
                end

                sm_car_res(testnum).Elap = Elapsed_Sim_Time;
                sm_car_res(testnum).nStp = nStp;
                sm_car_res(testnum).xFin = xFin;
                sm_car_res(testnum).yFin = yFin;
                sm_car_res(testnum).figname = figname;
                sm_car_res(testnum).result = test_success;
                sm_car_res(testnum).preset = veh_suffix;
                sm_car_res(testnum).trailer_type = sm_car_vehcfg_getTrailerType('sm_car');
            end
        end
    end
end

sm_car_load_trailer_data('sm_car','none');

%% Test Set 11 -- RDF Plateau, Delft Tyre only
manv_set = {'RDF Plateau'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [171 172];
trailer_set = {'none'};
plotstr = {'sm_car_plot2whlspeed'};
sm_car_test_variants_testloop

%% Test Set 11a -- Plateau Z Only, MFeval, MF-Swift, Delft
manv_set = {'Plateau Z Only'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [139 165 171];
trailer_set = {'none'};
plotstr = {'sm_car_plot2whlspeed'};
sm_car_test_variants_testloop

%% Test Set 11b -- CRG Plateau, MF-Swift
manv_set = {'CRG Plateau'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [165 170];
trailer_set = {'none'};
plotstr = {'sm_car_plot2whlspeed'};
sm_car_test_variants_testloop

%% Test Set 12 -- RDF Rough Road, Delft Tyre only
manv_set = {'RDF Rough Road'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [171 172];
trailer_set = {'none'};
plotstr = {'sm_car_plot5bodymeas'};
sm_car_test_variants_testloop

%% Test Set 12a -- Rough Road Z Only, MFeval tires only
manv_set = {'Rough Road Z Only'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [139 165 171];
trailer_set = {'none'};
plotstr = {'sm_car_plot5bodymeas'};
sm_car_test_variants_testloop

%% Test Set 12b -- CRG Tests
manv_set = {'CRG Mallory Park','CRG Mallory Park F', 'Mallory Park Obstacle', 'MCity', 'CRG Hockenheim','CRG Hockenheim F', 'CRG Kyalami','CRG Kyalami F','CRG Nurburgring N','CRG Nurburgring N F','CRG Suzuka','CRG Suzuka F','CRG Pikes Peak','CRG Pikes Peak Down'};
stoptime_set = [-1 -1   -1   -1    -1   -1    150 150  30 400 30 -1 30 30];
solver_typ = {'variable step'};
veh_set = [170];
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 12c -- CRG Tests Mbody (FLAT)
if(~verLessThan('MATLAB','9.11'))
    manv_set = {'CRG Mallory Park F', 'Mallory Park Obstacle', 'MCity','CRG Kyalami F','CRG Nurburgring N F','CRG Suzuka F'};
    driver_set  = {'Stanley'};
    stoptime_set = -1*ones(size(manv_set));
    solver_typ = {'variable step'};
    veh_set = [202];
    trailer_set = {'none'};
    plotstr = {'sm_car_plot1speed'};
    sm_car_test_variants_testloop
end

%% Test Set 12d -- CRG Tests Mbody
if(~verLessThan('MATLAB','9.12'))
    manv_set = {'CRG Mallory Park', 'CRG Kyalami','CRG Plateau'};
    driver_set  = {'Stanley'};
    stoptime_set = -1*ones(size(manv_set));
    solver_typ = {'variable step'};
    veh_set = [202];
    trailer_set = {'none'};
    plotstr = {'sm_car_plot1speed'};
    sm_car_test_variants_testloop
end

%% Test Set 12e -- CRG Rough Road MF-Swift
manv_set = {'CRG Rough Road'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [140];
trailer_set = {'none'};
plotstr = {'sm_car_plot5bodymeas'};
sm_car_test_variants_testloop

%% Test Set 12f -- CRG Rough Road Mbody
if(~verLessThan('MATLAB','9.12'))
    manv_set = {'CRG Rough Road'};
    driver_set  = {'Stanley'};
    stoptime_set = -1*ones(size(manv_set));
    solver_typ = {'variable step'};
    veh_set = [189];
    trailer_set = {'none'};
    plotstr = {'sm_car_plot5bodymeas'};
    sm_car_test_variants_testloop
end

%% Test Set 12g -- GS Uneven Road Mbody
if(~verLessThan('MATLAB','24.2'))
    manv_set = {'GS Uneven Road'};
    driver_set  = {'Stanley'};
    stoptime_set = -1*ones(size(manv_set));
    solver_typ = {'variable step'};
    veh_set = [189];
    trailer_set = {'none'};
    plotstr = {'sm_car_plot1speed'};
    sm_car_test_variants_testloop
end

%% Test Set 13 -- Drive Cycle FTP75
manv_set = {'Drive Cycle FTP75' 'Drive Cycle UrbanCycle1'};
driver_set  = {'Stanley'};
stoptime_set = [30 -1];
solver_typ = {'variable step'};
veh_set = [173 165];
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 14 -- DCU Fuel Cell
manv_set = {'Drive Cycle UrbanCycle1'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [196];
trailer_set = {'none'};
plotstr = {'sm_car_plot2whlspeed'};
sm_car_test_variants_testloop

%% Test Set 15 -- Battery 2 Motor Regen
manv_set = {'WOT Braking'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [179 180];
if(~verLessThan('MATLAB','9.11'))
    veh_set = [veh_set 197];
end
trailer_set = {'none'};
plotstr = {'sm_car_plot8regen(logsout_sm_car)'};
control_chg = 'Battery 2 Motor';  % Change controller within testloop, after config_vehicle
sm_car_test_variants_testloop
control_chg = 'none';             % Reset control_chg for remaining maneuvers

%% Test Set 16 -- Torque Vectoring
manv_set = {'Turn'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [182];
if(~verLessThan('MATLAB','9.11'))
    veh_set = [veh_set 203];
end
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
control_chg = 'Torque Vector 4 Motor';  % Change controller within testloop, after config_vehicle
sm_car_test_variants_testloop
control_chg = 'none';                   % Reset control_chg for remaining maneuvers

%% Test Set 17 -- Four Wheel Steer
manv_set = {'Turn'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = [185 188];
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 18 -- 3 Axle Bus Makhulu 6x2, Amandla 6x2, Bus 6x4
set_param([mdl '/Camera Frames'],'Commented','off');
set_param(mdl,'SimMechanicsOpenEditorOnUpdate','on');
bdclose(mdl)

mdl = 'sm_car_Axle3';
open_system(mdl);
set_param([mdl '/Camera Frames'],'Commented','on');
set_param(mdl,'SimMechanicsOpenEditorOnUpdate','off');
sm_car_config_road(mdl,'Plane Grid')
sm_car_config_maneuver(mdl,'WOT Braking');
sm_car_load_trailer_data(mdl,'none');

manv_set = {'WOT Braking'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = {'Axle3_000', 'Axle3_008', 'Axle3_003'};
if(~verLessThan('MATLAB','9.11'))
    veh_set = [veh_set(:)' {'Axle3_017'}];
end
trailer_set = {'none'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 19 -- 3 Axle Truck Amandla trailer MFSwift
manv_set = {'WOT Braking'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = {'Axle3_010'};
trailer_set = {'Axle2_001','Axle2_021'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Test Set 19 -- 3 Axle Truck Amandla trailer Mbody
if(~verLessThan('MATLAB','9.11'))
    manv_set = {'WOT Braking'};
    driver_set  = {'Stanley'};
    stoptime_set = -1*ones(size(manv_set));
    solver_typ = {'variable step'};
    veh_set = {'Axle3_019'};
    trailer_set = {'Axle2_022','Axle2_032'};
    plotstr = {'sm_car_plot1speed'};
    sm_car_test_variants_testloop
end

%% Test Set 20 -- 3 Axle Truck Amandla MBody
manv_set = {'Double Lane Change'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = {'Axle3_019'};
trailer_set = {'Axle2_023', 'Axle2_024', 'Axle2_025', 'Axle2_026'};
plotstr = {'sm_car_plot3maneuver(Maneuver,logsout_sm_car)'};
sm_car_test_variants_testloop

%% Test Set 21 -- 3 Axle Truck Rhuqa trailer Mbody
manv_set = {'WOT Braking'};
driver_set  = {'Stanley'};
stoptime_set = -1*ones(size(manv_set));
solver_typ = {'variable step'};
veh_set = {'Axle3_023'};
trailer_set = {'Axle2_033'};
plotstr = {'sm_car_plot1speed'};
sm_car_test_variants_testloop

%% Process results
res_out_titles = {'Run' 'Preset' 'Body' 'SuspF' 'Tire' 'TirDyn' 'Drv' 'Trail' 'Mane' 'Drv' 'Solv' '# Steps' 'Time' 'xFinal' 'yFinal' 'Figure'  'Pass'};

clear res_out
for testnum=1:length(sm_car_res)
    if(~isempty(sm_car_res(testnum).Cars))
        car_config_set = strsplit(sm_car_res(testnum).Cars,'_');
    else
        car_config_set = {'fail' 'fail' 'fail' 'fail' 'fail' };
    end
    if (strcmpi(sm_car_res(testnum).figname,'failed'))
        fig_hyperlink =  ' ';
    else
        fig_hyperlink =  ['=HYPERLINK(".\' results_foldername '\'  sm_car_res(testnum).figname '";"figure")'];
    end
    res_out(testnum,1:17) = {...
        num2str(testnum), ...
        sm_car_res(testnum).preset, ...
        car_config_set{1}, ...
        car_config_set{2}, ...
        car_config_set{3}, ...
        car_config_set{4}, ...
        car_config_set{5}, ...
        sm_car_res(testnum).trailer_type, ...
        sm_car_res(testnum).Mane, ...
        sm_car_res(testnum).Driv, ...
        sm_car_res(testnum).Solv, ...
        sm_car_res(testnum).nStp, ...
        sm_car_res(testnum).Elap, ...
        sm_car_res(testnum).xFin, ...
        sm_car_res(testnum).yFin, ...
        fig_hyperlink,...
        sm_car_res(testnum).result};
end

set_param([mdl '/Camera Frames'],'Commented','off');
set_param(mdl,'SimMechanicsOpenEditorOnUpdate','on');

sheetname = [version('-release') '_' now_string];
computername = getenv('COMPUTERNAME');
filename = which('sm_car_results.xlsx');
%xlswrite(filename,res_out_titles,sheetname,'A1');
writecell(res_out_titles, filename, 'Sheet', sheetname);
%xlswrite(filename,res_out,sheetname,'A2');
writecell(res_out, filename, 'Sheet', sheetname, 'Range', 'A2');
%xlswrite(filename,res_out,sheetname,'A2');
%xlswrite(filename,{['''' char(datetime('now'))]},sheetname,'S1');
writecell({['''' char(datetime('now'))]}, filename, 'Sheet', sheetname, 'Range', 'S1');
%xlswrite(filename,{['''' computername]},sheetname,'S2');
writecell({['''' computername]}, filename, 'Sheet', sheetname, 'Range', 'S2');
%xlswrite(filename,{['''' version]},sheetname,'S3');
writecell({['''' version]}, filename, 'Sheet', sheetname, 'Range', 'S3');
%xlswrite(filename,{['''' 'MF-Swift Version: ' sm_car_check_mfswiftversion]},sheetname,'S4');
writecell({['''' 'MF-Swift Version: ' sm_car_check_mfswiftversion]}, filename, 'Sheet', sheetname, 'Range', 'S4');
%xlswrite(filename,answer,sheetname,'S5');
writecell(answer, filename, 'Sheet', sheetname, 'Range', 'S5');

delvars = who('-regexp','Vehicle_\d\d\d');
clear(delvars{:},'delvars');
load('Vehicle_000');
Vehicle = Vehicle_000;
clear Vehicle_000

bdclose(mdl)
