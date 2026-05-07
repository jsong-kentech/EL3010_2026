%% Reference Solution: Part 3
clear; clc; close all;

N = 10000;
t_end = 10000;
t_snaps = [100, 1000, 5000];

% Initialize radial distance arrays (saving memory by not storing all X/Y)
R_avg = zeros(3, t_end); 
R_snaps = cell(3, 3); % {Model, Snapshot_Index}

% Model States
x = zeros(3, N); 
y = zeros(3, N);

for t = 1:t_end
    % Model I: Discrete Binary
    dx1 = (2*unidrnd(2,N,1)-3);
    dy1 = (2*unidrnd(2,N,1)-3);
    
    % Model II: Cont. Angle / Fixed Length
    theta2 = 2*pi*rand(N,1);
    dx2 = sqrt(2) * cos(theta2);
    dy2 = sqrt(2) * sin(theta2);
    
    % Model III: Cont. Angle / Variable Length
    theta3 = 2*pi*rand(N,1);
    L3 = abs(sqrt(2) * randn(N,1));
    dx3 = L3 .* cos(theta3);
    dy3 = L3 .* sin(theta3);
    
    % Update positions
    x(1,:) = x(1,:) + dx1'; y(1,:) = y(1,:) + dy1';
    x(2,:) = x(2,:) + dx2'; y(2,:) = y(2,:) + dy2';
    x(3,:) = x(3,:) + dx3'; y(3,:) = y(3,:) + dy3';
    
    % Calculate average radial distance
    for m = 1:3
        radii = sqrt(x(m,:).^2 + y(m,:).^2);
        R_avg(m, t) = mean(radii);
        
        % Save snapshots
        if t == t_snaps(1), R_snaps{m,1} = radii; end
        if t == t_snaps(2), R_snaps{m,2} = radii; end
        if t == t_snaps(3), R_snaps{m,3} = radii; end
    end
end

%% Plot 3a: Average Distance vs Time
figure; hold on; grid on;
plot(1:t_end, R_avg(1,:), 'LineWidth', 2);
plot(1:t_end, R_avg(2,:), '--', 'LineWidth', 2);
plot(1:t_end, R_avg(3,:), ':', 'LineWidth', 2);
legend('I: Binary', 'II: Fixed Length', 'III: Variable Length', 'Location', 'northwest');
xlabel('Time step (t)'); ylabel('Average Radial Distance (R)');
title('Average Distance vs. Time');

%% Plot 3b: Radial Distributions
figure;
titles = {'t = 100', 't = 1000', 't = 5000'};
for i = 1:3
    subplot(1,3,i); hold on;
    [f1, xi1] = ksdensity(R_snaps{1,i}); plot(xi1, f1, 'LineWidth', 1.5);
    [f2, xi2] = ksdensity(R_snaps{2,i}); plot(xi2, f2, '--', 'LineWidth', 1.5);
    [f3, xi3] = ksdensity(R_snaps{3,i}); plot(xi3, f3, ':', 'LineWidth', 1.5);
    title(titles{i});
    xlabel('Radial Distance (r)'); ylabel('Probability Density');
    if i==1, legend('Model I', 'Model II', 'Model III'); end
end
sgtitle('Radial Distribution at Specific Time Snapshots');