clc;
clear;
% Demander à l'utilisateur les valeurs de a, b et epsilon
a = input('Entrer la valeur de a : ');
b = input('Entrer la valeur de b : ');
epsilon = input('Entrer la valeur de epsilon : ');
f = @(x) x.^3 + 10*x.^2 + 11*x - 70;
[alpha, iter] = dichotomie(f, a, b, epsilon);
fprintf('La racine de la fonction est : %f\n', alpha);
fprintf('Le nombre d''iterations nécessaires est : %d\n', iter);
% Dessiner la courbe de la fonction
% Dessiner la courbe de la fonction et afficher la racine
x = linspace(a,b,100);
y = f(x);
plot(x,y);
hold on;
plot(alpha,0,'ro');
hold off;
grid on;
xlabel('x');
ylabel('y');
title('Courbe de la fonction f(x)');
