%% Example 2: Finding the root of f(x) = x^3 - 3x^2 + 6x - 8
%
% This script demonstrates the bisection method on another cubic polynomial.
% The method finds the root in the fixed interval [0, 3].

clear; clc; close all;

% Set fixed bounds
a = 0;
b = 3;

% Get user input for precision
epsilon = input('Enter the value of epsilon (precision): ');

% Define the polynomial function
f = @(x) x.^3 - 3*x.^2 + 6*x - 8;

% Call the bisection method
[alpha, iter] = dichotomie(f, a, b, epsilon);

% Display results
fprintf('\n--- Bisection Method Results ---\n');
fprintf('Interval: [%f, %f]\n', a, b);
fprintf('Root found: %f\n', alpha);
fprintf('Number of iterations: %d\n', iter);
fprintf('Function value at root: %f\n', f(alpha));
fprintf('Precision achieved: %f\n', epsilon);

% Plot the function and highlight the root
x = linspace(a, b, 200);
y = f(x);

figure('NumberTitle', 'off', 'Name', 'Bisection Method - Example 2');
plot(x, y, 'b-', 'LineWidth', 2);
hold on;
plot(alpha, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
axline(0, 'y', '--', 'Color', [0.7 0.7 0.7]);
axline(0, 'x', '--', 'Color', [0.7 0.7 0.7]);
hold off;

grid on;
xlabel('x', 'FontSize', 12);
ylabel('f(x)', 'FontSize', 12);
title('f(x) = x^3 - 3x^2 + 6x - 8', 'FontSize', 14, 'FontWeight', 'bold');
legend('f(x)', sprintf('Root: x = %.6f', alpha), 'Location', 'best');
