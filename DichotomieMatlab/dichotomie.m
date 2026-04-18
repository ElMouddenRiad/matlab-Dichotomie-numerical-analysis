function [alpha, iter] = dichotomie(f, a, b, epsilon)
%DICHOTOMIE Find the root of a function using the bisection method.
%
%   [ALPHA, ITER] = DICHOTOMIE(F, A, B, EPSILON) finds the root of
%   function F in the interval [A, B] using the bisection method.
%
%   Inputs:
%       F       - Function handle: the function to find the root of
%       A       - Scalar: lower bound of the search interval
%       B       - Scalar: upper bound of the search interval
%       EPSILON - Scalar: desired precision (stopping criterion)
%
%   Outputs:
%       ALPHA   - Scalar: approximate root found
%       ITER    - Scalar: number of iterations performed
%
%   Requires: F(A) * F(B) < 0 (function must change sign on [A, B])
%
%   Example:
%       f = @(x) x^3 - 2;  % Find the cube root of 2
%       [root, iter] = dichotomie(f, 1, 2, 1e-6);

% Verify that the function changes sign at the interval bounds
if f(a)*f(b) > 0
    error(['DICHOTOMIE: The function does not appear to change sign on ' ...
           'the interval [a, b]. Ensure f(a)*f(b) < 0.']);
end

% Calculer le nombre d'it�rations n�cessaires
n = floor(log((b-a)/epsilon)/log(2)) + 1;

% Initialiser les variables
an = a;
bn = b;

% Chercher la racine par la m�thode de dichotomie
for i = 1:n
    cn = (an + bn)/2;
    if f(an)*f(cn) <= 0
        bn = cn;
    else
        an = cn;
    end
    if abs(bn-an) < epsilon
        break;
    end
end

alpha = an;
iter = i;

end

