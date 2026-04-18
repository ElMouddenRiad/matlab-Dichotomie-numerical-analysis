# Project Structure & File Guide

## 📂 Directory Organization

```
RapportDichotomieRiad/
│
├── README.md                    # Main documentation (FR + EN)
├── QUICKSTART.md               # Quick start guide
├── CONTRIBUTING.md             # Contribution guidelines
├── LICENSE                     # MIT License
├── .gitignore                  # Git ignore rules
│
├── DichotomieMatlab/           # Main MATLAB implementation
│   ├── dichotomie.m            # ⭐ Core function (original)
│   ├── dichotomie_clean.m      # Core function with improved docs
│   ├── fonction.m              # Example 1 (legacy)
│   ├── fontion2.m              # Example 2 (legacy)
│   ├── exemple1.m              # Example 1 (improved version)
│   ├── exemple2.m              # Example 2 (improved version)
│   └── test_dichotomie.m       # (Optional) Unit tests
│
└── rapport/                    # Documentation & visualizations
    ├── RapportDichotomieRiad.pdf  # Original course report
    ├── dichodef.PNG            # Bisection method definition
    ├── fafb.PNG                # Function behavior illustrations
    ├── fonction.PNG            # Example function plots
    ├── iteration1.PNG          # Iteration step 1
    ├── Iteration2.PNG          # Iteration step 2
    ├── Iteration3.PNG          # Iteration step 3
    ├── iterationn.PNG          # Iteration step n
    ├── newton-raphson.PNG      # Comparison with Newton-Raphson
    └── RECURRENCE NEWTON RAPHSON.PNG  # Recurrence relations
```

## 📝 File Reference

### Core Implementation

| File | Purpose | Status |
|------|---------|--------|
| `dichotomie.m` | Main function (original version) | ✅ Original |
| `dichotomie_clean.m` | Main function (polished, full docs) | 🆕 Improved |

> **Recommendation:** Use `dichotomie_clean.m` for new projects. Both functions are identical in behavior.

### Examples

| File | Purpose | Input | Status |
|------|---------|-------|--------|
| `fonction.m` | Example 1: $f(x) = x^3 + 10x^2 + 11x - 70$ | Interactive | 📦 Legacy |
| `fontion2.m` | Example 2: $f(x) = x^3 - 3x^2 + 6x - 8$ | Fixed interval | 📦 Legacy |
| `exemple1.m` | Example 1: $f(x) = x^3 + 10x^2 + 11x - 70$ | Interactive | 🆕 Enhanced |
| `exemple2.m` | Example 2: $f(x) = x^3 - 3x^2 + 6x - 8$ | Fixed interval | 🆕 Enhanced |

> **Recommendation:** Use `exemple1.m` and `exemple2.m` for better documentation and formatting.

### Documentation

| File | Content | Audience |
|------|---------|----------|
| README.md | Full documentation (FR/EN) | Everyone |
| QUICKSTART.md | 5-minute guide to get started | New users |
| CONTRIBUTING.md | Guidelines for contributions | Contributors |
| LICENSE | MIT License terms | Legal |

### Report Materials

The `rapport/` folder contains auxiliary materials from academic submission:
- Visual demonstrations of the bisection algorithm
- Comparison with alternative methods (Newton-Raphson)
- Original PDF report with mathematical derivations

## 🚀 Getting Started

### Step 1: Choose Your Entry Point

- **Beginner?** → Start with [QUICKSTART.md](QUICKSTART.md)
- **Want background?** → Read [README.md](README.md)
- **Ready to code?** → Copy `dichotomie_clean.m` to your project
- **See examples?** → Run `exemple1.m` or `exemple2.m`

### Step 2: Copy Files to Your Project

```matlab
% Minimal setup
% Just copy dichotomie_clean.m to your working directory

% Full setup
% Copy dichotomie_clean.m and exemple1.m to explore
```

### Step 3: Use in Your Workflow

```matlab
% Define your function
f = @(x) x^3 - 5*x + 1;

% Find the root
[root, iterations] = dichotomie(f, 0, 2, 1e-6);

% Display results
fprintf('Root: %f (found in %d iterations)\n', root, iterations);
```

## 📊 Algorithm Reference

The bisection method divides an interval containing a root by half at each iteration:

$$\text{Iterations needed} = \left\lfloor \frac{\log\left(\frac{b-a}{\epsilon}\right)}{\log(2)} \right\rfloor + 1$$

For example:
- Interval: $[1, 3]$, Precision: $10^{-6}$
- Required iterations: ~21

## ⚙️ Compatibility

| Software | Status | Notes |
|----------|--------|-------|
| MATLAB 2015b+ | ✅ Fully supported | Tested |
| MATLAB 2020+  | ✅ Fully supported | Recommended |
| GNU Octave 5+ | ✅ Compatible | Some plotting nuances |

## 🔄 Version History

**2023** - Original implementation for academic course
- Core algorithm implementation
- Two example scripts
- Integration with course materials

**2024+** - GitHub-ready improvements
- Enhanced documentation
- English translation
- Professional structure
- Improved code comments
- Additional guides (QUICKSTART, CONTRIBUTING)

## 🎓 Educational Value

This project demonstrates:
- Root-finding numerical methods
- Iterative algorithm implementation
- Function handles in MATLAB
- Visualization with plotting
- Convergence analysis

---

For detailed information on any file, see [README.md](README.md) or [QUICKSTART.md](QUICKSTART.md).
