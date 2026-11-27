
clc;
clear;
close all;

%% ELECTRIC VEHICLE SIMULATOR
% Battery + Motor + Speed + Range Dashboard

% Vehicle parameters
batteryCapacity = 60;       % kWh
SOC = 100;                  % Battery percentage
maxSpeed = 160;             % km/h
motorPower = 150;           % kW
mass = 1800;                % kg
wheelRadius = 0.32;         % metres
gearRatio = 9;

% Simulation
dt = 0.1;
T = 120;
time = 0:dt:T;

speed = zeros(size(time));
rpm = zeros(size(time));
power = zeros(size(time));
socLog = zeros(size(time));
rangeLog = zeros(size(time));

figure('Name','EV Digital Dashboard',...
    'Color',[0.04 0.06 0.10],...
    'Position',[100 100 1100 650]);

for k = 1:length(time)

    % Driving cycle
    targetSpeed = 80 + 35*sin(time(k)/12);

    % Acceleration model
    acceleration = (targetSpeed-speed(max(k-1,1)))/3;
    
    if k == 1
        speed(k) = 0;
    else
        speed(k) = speed(k-1) + acceleration*dt;
    end

    speed(k) = max(0,min(maxSpeed,speed(k)));

    % Motor RPM
    wheelRPM = speed(k)*1000/3600/(2*pi*wheelRadius)*60;
    rpm(k) = wheelRPM*gearRatio;

    % Power consumption model
    aeroPower = 0.00002*speed(k)^3;
    rollingPower = 0.012*mass*9.81*speed(k)/3600;
    power(k) = min(motorPower,max(0,aeroPower+rollingPower));

    % Battery discharge
    energyUsed = power(k)*dt/3600;
    SOC = max(0,SOC-energyUsed/batteryCapacity*100);
    socLog(k) = SOC;

    % Estimated range (simplified)
    if SOC > 0
        rangeLog(k) = SOC/100*batteryCapacity/0.18;
    else
        rangeLog(k) = 0;
    end

    % Dashboard
    clf;

    subplot(2,2,1);
    plot(time(1:k),speed(1:k),'c','LineWidth',2);
    title('Vehicle Speed','Color','w');
    xlabel('Time (s)');
    ylabel('Speed (km/h)');
    grid on;
    set(gca,'Color',[0.08 0.10 0.15],...
        'XColor','w','YColor','w');

    subplot(2,2,2);
    plot(time(1:k),socLog(1:k),'g','LineWidth',2);
    title('Battery SOC','Color','w');
    xlabel('Time (s)');
    ylabel('Battery (%)');
    ylim([0 100]);
    grid on;
    set(gca,'Color',[0.08 0.10 0.15],...
        'XColor','w','YColor','w');

    subplot(2,2,3);
    plot(time(1:k),rpm(1:k),'m','LineWidth',2);
    title('Motor RPM','Color','w');
    xlabel('Time (s)');
    ylabel('RPM');
    grid on;
    set(gca,'Color',[0.08 0.10 0.15],...
        'XColor','w','YColor','w');

    subplot(2,2,4);
    plot(time(1:k),power(1:k),'y','LineWidth',2);
    title('Motor Power','Color','w');
    xlabel('Time (s)');
    ylabel('Power (kW)');
    grid on;
    set(gca,'Color',[0.08 0.10 0.15],...
        'XColor','w','YColor','w');

    sgtitle(sprintf(['ELECTRIC VEHICLE DASHBOARD | ' ...
        'SOC: %.1f%% | Range: %.1f km'],...
        SOC,rangeLog(k)),...
        'Color','w','FontSize',15,'FontWeight','bold');

    drawnow;
end

disp('EV Simulation Completed!');
fprintf('Final Battery SOC: %.2f%%\n',SOC);
fprintf('Final Vehicle Speed: %.2f km/h\n',speed(end));
fprintf('Final Motor RPM: %.0f RPM\n',rpm(end));
