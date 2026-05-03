clc
clear

%% Cell Constant Parameters
T_amb = 293.15;                             % Ambient Temperature in K
Capacity = 31.000;                          % Cell initial capacity in Ah
cell_length = 0.227;                        % cell length in meters
cell_width = 0.226;                         % cell width in meters
cell_thickness = 0.0078;                    % cell thickness in meters
Area_cell = cell_length*cell_width;         % cell surface area in m^2
cell_volume = Area_cell*cell_thickness;     % cell volume in m^3
m_cell = 0.72;                              % mass of cell in kg
Cp_cell = 810.5328;                         % cell specific heat capacity in J/(KgK)
h_cell = 5;                                 % convective heat transfer coefficient in W/m^2/K

%% Look-Up Table Data

SOC_LUT = [0; 0.1; 0.25; 0.5; 0.75; 0.9; 1.0];                          % SOC look up table data
Temperature_LUT = [278.15, 293.15,313.15];                              % Temperature look up table data
Capacity_LUT = [28.01, 27.63, 27.64];                                   % Capacity look up table data

OCV_LUT = [3.49, 3.51, 3.52;                                            % Open circuit voltage look up table data
           3.55, 3.56, 3.56; 
           3.62, 3.64, 3.64;
           3.71, 3.71, 3.72; 
           3.91, 3.93, 3.94;
           4.07, 4.08, 4.08;
           4.19, 4.19, 4.19];  

R0_LUT = [0.0117,0.0085, 0.009;
             0.0110,0.0085, 0.009;
             0.0114,0.0087,0.0092;
             0.0107,0.0082,0.0088;
             0.0107,0.0083,0.0091;
             0.0113,0.0085,0.0089;
             0.0116,0.0085,0.0089];

R1_LUT =  [0.0109, 0.0029, 0.0013;
            0.0069, 0.0024, 0.0012;
            0.0047, 0.0026, 0.0013;
            0.0034, 0.0016, 0.0010;
            0.0033, 0.0023, 0.0014;
            0.0033, 0.0018, 0.0011;
            0.0028, 0.0017, 0.0011];

C1_LUT = [1913.6, 12447, 30609;
            4625.7, 18872, 32995;
            23306, 40764, 47535;
            10736, 18721, 26325;
            18036, 33630, 48274;
            12251, 18360, 26839;
            9022.9, 23394, 30606];

%% Setting the model runtime

set_param('RC_Model','StopTime','3600')

%% Model Simulation

sim 'RC_Model'

%% Results 

figure(1)
plot(ans.soc1(:,1), ans.soc1(:,2))
xlabel('time (s)')
ylabel('State of charge (%)')
grid on

figure(2)
plot(ans.ocv1(:,1), ans.ocv1(:,2))
xlabel('time (s)')
ylabel('Open circuit voltage (V)')
grid on

figure(3)
plot(ans.temp1(:,1), ans.temp1(:,2))
xlabel('time (s)')
ylabel('Temperature (K)')
grid on

figure(4)
plot(ans.ploss1(:,1), ans.ploss1(:,2))
xlabel('time (s)')
ylabel('Power loss (W)')
grid on

figure(5)
plot(ans.R0_1(:,1), ans.R0_1(:,2))
xlabel('time (s)')
ylabel('Internal resistance (Ohms)')
grid on

figure(6)
plot(ans.R1(:,1), ans.R1(:,2))
xlabel('time (s)')
ylabel('Polarization resistance (Ohms)')
grid on

figure(7)
plot(ans.C1(:,1), ans.C1(:,2))
xlabel('time (s)')
ylabel('Capacitance (Farads)')
grid on

figure(8)
plot(ans.vt1(:,1), ans.vt1(:,2))
xlabel('time (s)')
ylabel('Terminal voltage (V)')
grid on
