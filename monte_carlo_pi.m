
clc;
clear;
close all;

N = 1000;

x = 2 * rand(N, 1) - 1;
y = 2 * rand(N, 1) - 1;


inside = (x.^2 + y.^2) <= 1;


inside_count = sum(inside);

pi_estimate = 4 * inside_count / N;

fprintf('Estimated Pi: %.6f\n', pi_estimate);
fprintf('Actual Pi: %.6f\n', pi);


figure;

theta = linspace(0, 2*pi, 500);

circle_x = cos(theta);
circle_y = sin(theta);

plot(circle_x, circle_y, 'k', 'LineWidth', 2);

hold on;

scatter(x(inside), y(inside), 8, 'b', 'filled');
scatter(x(~inside), y(~inside), 8, 'r', 'filled');

axis equal;
xlim([-1 1]);
ylim([-1 1]);

title('Monte Carlo Pi Estimation');
xlabel('X');
ylabel('Y');

legend('Circle', 'Inside Points', 'Outside Points');

grid on;
hold off;


point_numbers = [100, 1000, 10000, 100000, 1000000];

errors = zeros(size(point_numbers));
estimates = zeros(size(point_numbers));

for i = 1:length(point_numbers)

    N = point_numbers(i);

    x = 2 * rand(N, 1) - 1;
    y = 2 * rand(N, 1) - 1;

    inside = (x.^2 + y.^2) <= 1;

    inside_count = sum(inside);

    estimates(i) = 4 * inside_count / N;

    errors(i) = abs(pi - estimates(i));

end


disp('Point Number    Estimated Pi    Error');

for i = 1:length(point_numbers)

    fprintf('%d    %.6f    %.6f\n', ...
        point_numbers(i), estimates(i), errors(i));

end

figure;

loglog(point_numbers, errors, '-o', 'LineWidth', 2);

title('Monte Carlo Estimation Error');

xlabel('Number of Random Points');
ylabel('Absolute Error');

grid on;

experiment_count = 20;

average_errors = zeros(size(point_numbers));

for i = 1:length(point_numbers)

    N = point_numbers(i);

    total_error = 0;

    for j = 1:experiment_count

        x = 2 * rand(N, 1) - 1;
        y = 2 * rand(N, 1) - 1;

        inside = (x.^2 + y.^2) <= 1;

        pi_value = 4 * sum(inside) / N;

        total_error = total_error + abs(pi - pi_value);

    end

    average_errors(i) = total_error / experiment_count;

end


figure;

loglog(point_numbers, average_errors, '-o', ...
    'LineWidth', 2);

title('Average Monte Carlo Error');

xlabel('Number of Random Points');
ylabel('Average Absolute Error');

grid on;

disp('Point Number    Average Error');

for i = 1:length(point_numbers)

    fprintf('%d    %.6f\n', ...
        point_numbers(i), average_errors(i));

end


percentage_errors = (average_errors / pi) * 100;

results = table(point_numbers', average_errors', ...
    percentage_errors', ...
    'VariableNames', {'PointNumber', ...
    'AverageError', 'PercentageError'});

writetable(results, 'monte_carlo_results.csv');

disp('Results successfully exported');
