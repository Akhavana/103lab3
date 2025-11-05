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

%% Calibration
close all


% ------------------- MODIFY THIS PART -------------------- %
% Find a best-fit curve (hint: try using the polyfit function)

[pfit_sg,S_sg] = polyfit();     % FILL IN



% Determine the 95% confidence interval (2 standard deviations)
% (hint: try using the polyval function)

[~,delta] = polyval();          % FILL IN
unc_sg = ;                      % FILL IN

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
