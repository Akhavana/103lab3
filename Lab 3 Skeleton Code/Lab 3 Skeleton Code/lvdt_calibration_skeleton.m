%% Load Data
clear;
close all;

load('lab3_calibration_data.mat')

enc = alldata(:,2);
idx=find(~isnan(enc));

t = alldata(idx,1);
enc = alldata(idx,2);
sg = alldata(idx,3);
accel = alldata(idx,4);
lvdt_in = alldata(idx,5);
lvdt_out = alldata(idx,6);

%% LVDT Data Processing

% Recall that the LVDT attenuates the input signal depending on the
% position of the coils relative to each other. What function or
% transformation would be appropriate to extract the 4 kHz frequency
% content of the input and output signals and determine its amplitude? Use
% that function here.

% In this code, we will break the LVDT data into small chunks (each chunk
% contains exactly one wave of the 4 kHz signal). We will then determine
% the amplitude of the output signals for each chunk, as well as the 
% relative phase shift between the input and output signals. Based on the 
% amplitude and phase shift, we can find the (signed) voltage over time.


% -------------------------- FILL IN THIS PART -------------------------- %
% Number of data samples in each chunk (how many data points correspond to
% exactly one wave? Remember you have 40,000 samples per second and your
% signal frequency is 4 kHz)
chunk_size = ; 
% ----------------------------------------------------------------------- %

% Counter variable
n = 1;

% Initialize array of chunk times (each chunk has chunk_size data points,
% so we will treat the "time" of each chunk as the average time of all
% these data points)
chunk_time = zeros(Ntrials*N/chunk_size,1);

% Initialize array of LVDT output signal
V_out = zeros(Ntrials*N/chunk_size,1);

% Initialize array of encoder values (we will find the average encoder
% reading for each chunk of times)
enc_chunk = zeros(Ntrials*N/chunk_size,1);


% -------------------------- FILL IN THIS PART -------------------------- %
% For every chunk:
for i = 1:Ntrials*N/chunk_size

    % Take the wave corresponding to that chunk
    lvdt_in_i = lvdt_in(n:n+chunk_size-1);
    lvdt_out_i = lvdt_out(n:n+chunk_size-1);

    % Write code here to extract amplitude and phase of the input and
    % output signals (What function or transformation is appropriate to
    % extract amplitude and phase information at a particular frequency?)
    


    % Fill this in to determine the output signal amplitude and store it in
    % mag_out
    mag_out = ;

    % Write code here to determine whether the input and output signals are
    % in phase or out of phase. If in phase, VRMS_sign should be set to 1
    % and if out of phase, VRMS_sign should be set to -1.
    phase_in = ;
    phase_out = ;
    if 
        V_sign = 1;
    else
        V_sign = -1;
    end

    chunk_time(i) = t((n + (n+chunk_size))/2);
    V_out(i) = 2*mag_out*V_sign; % This multiplication gives the signed 
                                 % voltage of the output signal (by 
                                 % multiplying by V_sign)
    enc_chunk(i) = enc((n + (n+chunk_size))/2);

    n = n + chunk_size;

end
% ----------------------------------------------------------------------- %


%% Calibrate

close all;

% ------------------- MODIFY THIS PART -------------------- %
% Find best linear fit (hint: try using the polyfit function)

[pfit_LVDT,S_LVDT] = polyfit();         % FILL IN



% Determine the 95% confidence interval (2 standard deviations)
% (hint: try using the polyval function)

[LVDT_expect,delta] = polyval();        % FILL IN
unc_LVDT = ;                            % FILL IN

%% Plotting

figure
hold on
scatter(); % Use a scatter plot for your raw data
plot();    % Plot your best-fit curve
plot();    % Plot the 95% confidence interval

xlabel(); % Label your axes, ...
ylabel();
legend(); % create a legend, ...
title();  % and title your plot.
% --------------------------------------------------------- %


