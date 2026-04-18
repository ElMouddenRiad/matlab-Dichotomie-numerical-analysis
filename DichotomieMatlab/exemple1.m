%% Example 1: Finding the root of f(x) = x^3 + 10x^2 + 11x - 70
%
% This script demonstrates the bisection method on a cubic polynomial.
% The method finds the root in the interval [1, 3].

clear; clc; close all;

% Get user input for parameters
a = input('Enter the value of a (lower bound): ');
b = input('Enter the value of b (upper bound): ');
epsilon = input('Enter the value of epsilon (precision): ');

% Define the polynomial function
f = @(x) x.^3 + 10*x.^2 + 11*x - 70;

% Call the bisection method
[alpha, iter] = dichotomie(f, a, b, epsilon);

% Display results
fprintf('\n--- Bisection Method Results ---\n');
fprintf('Root found: %f\n', alpha);
fprintf('Number of iterations: %d\n', iter);
fprintf('Function value at root: %f\n', f(alpha));
fprintf('Interval length after convergence: %f\n', epsilon);

% Plot the function and highlight the root
x = linspace(a, b, 200);
y = f(x);

figure('NumberTitle', 'off', 'Name', 'Bisection Method - Example 1');
plot(x, y, 'b-', 'LineWidth', 2);
hold on;
plot(alpha, 0, 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r');
axline(0, 'y', '--', 'Color', [0.7 0.7 0.7]);
axline(0, 'x', '--', 'Color', [0.7 0.7 0.7]);
hold off;

grid on;
xlabel('x', 'FontSize', 12);
ylabel('f(x)', 'FontSize', 12);
title('f(x) = x^3 + 10x^2 + 11x - 70', 'FontSize', 14, 'FontWeight', 'bold');
legend('f(x)', sprintf('Root: x = %.6f', alpha), 'Location', 'best');
