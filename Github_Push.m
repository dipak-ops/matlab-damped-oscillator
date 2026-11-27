% Damped Harmonic Oscillator Simulation in MATLAB

clear; clc; close all;

% 1. Physical parameters
m = 1.0;        % Mass (kg)
c = 0.4;        % Damping coefficient (N*s/m)
k = 4.0;        % Spring stiffness (N/m)

% Initial conditions: [position (m), velocity (m/s)]
x0 = [2.0; 0.0];

% Time span (seconds)
tspan = [0, 15];

% 2. Define the system of first-order ODEs:
% dx1/dt = x2
% dx2/dt = -(c/m)*x2 - (k/m)*x1
dxdt = @(t, x) [x(2); -(c/m)*x(2) - (k/m)*x(1)];

% 3. Solve the ODE numerically
[t, x] = ode45(dxdt, tspan, x0);

% 4. Plot displacement & velocity over time
figure('Name', 'Damped Harmonic Oscillator', 'Color', 'w');

subplot(2, 1, 1);
plot(t, x(:, 1), 'b-', 'LineWidth', 1.8); hold on;
plot(t, x(:, 2), 'r--', 'LineWidth', 1.4);
grid on;
title('Time Response');
xlabel('Time (s)');
ylabel('Amplitude');
legend('Position x(t) [m]', 'Velocity v(t) [m/s]', 'Location', 'northeast');

% 5. Plot phase portrait (velocity vs. position)
subplot(2, 1, 2);
plot(x(:, 1), x(:, 2), 'k-', 'LineWidth', 1.8); hold on;
plot(x(1, 1), x(1, 2), 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g');
grid on;
title('Phase Portrait');
xlabel('Position x (m)');
ylabel('Velocity v (m/s)');
legend('Trajectory', 'Start', 'Location', 'best');