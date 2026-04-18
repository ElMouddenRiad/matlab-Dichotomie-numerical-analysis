# Quick Start Guide

## 🎯 Minimal Example (< 1 minute)

```matlab
% Define a simple function
f = @(x) x^2 - 2;  % Finds sqrt(2)

% Call bisection method
[root, iterations] = dichotomie(f, 1, 2, 1e-6);

% Display result
disp(['Root: ' num2str(root)]);
disp(['Iterations: ' num2str(iterations)]);
```

**Expected Output:**
```
Root: 1.41421
Iterations: 20
```

---

## 📚 Run Complete Examples

### Example 1 (Interactive)
```matlab
>> exemple1
Enter the value of a (lower bound): 1
Enter the value of b (upper bound): 3
Enter the value of epsilon (precision): 0.0001
```

### Example 2 (Fixed bounds)
```matlab
>> exemple2
Enter the value of epsilon (precision): 0.0001
```

Both examples automatically generate visualization plots.

---

## 🔧 Troubleshooting

### "Error: The function does not appear to change sign"
**Solution:** Ensure your interval `[a, b]` satisfies `f(a) * f(b) < 0`

```matlab
% Check if condition is met
f = @(x) x^2 - 4;
fprintf('f(1) = %f, f(3) = %f\n', f(1), f(3));
fprintf('f(1)*f(3) = %f\n', f(1)*f(3));  % Should be negative
```

### "Error: Undefined function or variable 'dichotomie'"
**Solution:** Make sure you're in the `DichotomieMatlab/` directory or adjust MATLAB path

```matlab
addpath('path/to/DichotomieMatlab')  % Add to MATLAB path
```

---

## ✅ Verify Installation

Run this to test everything works:

```matlab
% Test script
clear; clc;
f = @(x) sin(x) - 0.5;
[root, iter] = dichotomie(f, 0, pi/2, 1e-8);
assert(abs(sin(root) - 0.5) < 1e-7, 'Test failed');
disp('✓ Installation verified successfully');
```

---

## 📖 Next Steps

1. Read [README.md](README.md) for detailed documentation
2. Explore [DichotomieMatlab/](DichotomieMatlab/) folder structure
3. Check [rapport/](rapport/) for visual explanations with diagrams
4. Try implementing your own function to find roots
