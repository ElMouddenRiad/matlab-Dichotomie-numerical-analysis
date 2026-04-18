# Méthode de Dichotomie - Analyse Numérique

[🇬🇧 **English version below**](#bisection-method--numerical-analysis)

## 📋 Description

Ce projet implémente la **méthode de dichotomie** (ou méthode de bisection), un algorithme fondamental en analyse numérique pour trouver les racines d'une fonction continue.

### Principe de la méthode

La dichotomie est une méthode itérative qui divise récursivement un intervalle `[a, b]` contenant une racine en deux sous-intervals, en gardant celui où la fonction change de signe. Cette approche garantit une convergence vers la racine avec une précision spécifiée.

**Avantages :**
- ✅ Algorithme simple et robuste
- ✅ Convergence garantie si la condition initiale est satisfaite
- ✅ Nombre d'itérations prévisible
- ✅ Pas de dérivée requise

**Limitations :**
- ❌ Convergence plus lente que les méthodes de Newton ou de la sécante
- ❌ Nécessite une première approximation valide (f(a)·f(b) < 0)

## 📁 Structure du projet

```
DichotomieMatlab/
├── dichotomie.m          # Fonction principale implémentant l'algorithme
├── fonction.m            # Exemple 1 : f(x) = x³ + 10x² + 11x - 70
├── fontion2.m            # Exemple 2 : f(x) = x³ - 3x² + 6x - 8
└── rapport/              # Documentation avec graphiques
    ├── dichodef.PNG      # Définition de la dichotomie
    ├── newton-raphson.PNG# Comparaison avec Newton-Raphson
    └── ...
```

## 🚀 Installation & Utilisation

### Prérequis

- MATLAB R2015b ou ultérieur (compatible Octave)
- Aucune toolbox supplémentaire requise

### Exécution

#### 1️⃣ Méthode interactive avec `fonction.m`

```matlab
>> fonction
Entrer la valeur de a : 1
Entrer la valeur de b : 3  
Entrer la valeur de epsilon : 0.0001
```

**Résultat :**
```
La racine de la fonction est : 2.000000
Le nombre d'itérations nécessaires est : 14
```

Affiche automatiquement un graphique avec la courbe et la racine trouvée.

#### 2️⃣ Appel direct de la fonction

```matlab
f = @(x) x^3 + 10*x^2 + 11*x - 70;  % Définir la fonction
[root, iterations] = dichotomie(f, 1, 3, 1e-4);  % Appel de la fonction

fprintf('Racine : %f\n', root);
fprintf('Itérations : %d\n', iterations);
```

## 📊 Fonction principale : `dichotomie.m`

```matlab
[alpha, iter] = dichotomie(f, a, b, epsilon)
```

### Paramètres d'entrée

| Paramètre | Type | Description |
|-----------|------|-------------|
| `f` | function handle | Fonction dont chercher la racine |
| `a` | float | Borne inférieure de l'intervalle |
| `b` | float | Borne supérieure de l'intervalle |
| `epsilon` | float | Précision souhaitée |

### Paramètres de sortie

| Paramètre | Type | Description |
|-----------|------|-------------|
| `alpha` | float | La racine approximée trouvée |
| `iter` | int | Nombre d'itérations effectuées |

### Conditions préalables

⚠️ **Important :** `f(a) × f(b) < 0` (la fonction doit changer de signe)

## 📈 Exemples

### Exemple 1 : Polynomial cubique
**Fonction :** $f(x) = x^3 + 10x^2 + 11x - 70$  
**Intervalle :** $[1, 3]$  
**Racine :** $\alpha \approx 2.0$

### Exemple 2 : Autre polynôme
**Fonction :** $f(x) = x^3 - 3x^2 + 6x - 8$  
**Intervalle :** $[0, 3]$  
**Racine :** $\alpha \approx 2.0$

## 🔬 Algorithme détaillé

```
Entrée : f, a, b, epsilon
n ← ⌊log₂((b-a)/epsilon)⌋ + 1

Pour i = 1 à n :
    c ← (a + b) / 2
    Si f(a) × f(c) ≤ 0 :
        b ← c
    Sinon :
        a ← c
    Si |b - a| < epsilon :
        Arrêter

Retourner : α = a, iter = i
```

## 🎓 Contexte académique

- **Module :** Analyse Numérique (2023)
- **Objectifs pédagogiques :** 
  - Comprendre les méthodes itératives de résolution d'équations
  - Implémenter et valider un algorithme classique
  - Comparer différentes approches numériques

## 📝 Améliorations possibles

- [ ] Ajouter des tests unitaires
- [ ] Implémenter d'autres méthodes (Newton, Sécante)
- [ ] Comparaison de performance
- [ ] Gestion des cas dégénérés
- [ ] Visualisation interactive
- [ ] Portage vers Python/NumPy

## 📄 Licence

Ce projet est fourni à titre éducatif. Libre d'utilisation et de modification.

---

<br>

# Bisection Method – Numerical Analysis

## 📋 Description

This project implements the **bisection method** (or dichotomy method), a fundamental algorithm in numerical analysis for finding roots of continuous functions.

### Method Overview

Bisection is an iterative method that recursively divides an interval `[a, b]` containing a root into two sub-intervals, keeping the one where the function changes sign. This approach guarantees convergence to the root with specified precision.

**Advantages:**
- ✅ Simple and robust algorithm
- ✅ Guaranteed convergence if initial conditions are met
- ✅ Predictable number of iterations
- ✅ No derivative required

**Limitations:**
- ❌ Slower convergence than Newton or secant methods
- ❌ Requires valid initial approximation (f(a)·f(b) < 0)

## 📁 Project Structure

```
DichotomieMatlab/
├── dichotomie.m          # Main function implementing the algorithm
├── fonction.m            # Example 1: f(x) = x³ + 10x² + 11x - 70
├── fontion2.m            # Example 2: f(x) = x³ - 3x² + 6x - 8
└── rapport/              # Documentation with graphics
    ├── dichodef.PNG      # Definition of bisection
    ├── newton-raphson.PNG# Comparison with Newton-Raphson
    └── ...
```

## 🚀 Installation & Usage

### Requirements

- MATLAB R2015b or later (Octave compatible)
- No additional toolboxes required

### Execution

#### 1️⃣ Interactive method with `fonction.m`

```matlab
>> fonction
Enter the value of a: 1
Enter the value of b: 3  
Enter the value of epsilon: 0.0001
```

**Output:**
```
The root of the function is: 2.000000
The number of necessary iterations is: 14
```

Automatically displays a graph with the curve and found root.

#### 2️⃣ Direct function call

```matlab
f = @(x) x^3 + 10*x^2 + 11*x - 70;  % Define function
[root, iterations] = dichotomie(f, 1, 3, 1e-4);  % Call function

fprintf('Root: %f\n', root);
fprintf('Iterations: %d\n', iterations);
```

## 📊 Core Function: `dichotomie.m`

```matlab
[alpha, iter] = dichotomie(f, a, b, epsilon)
```

### Input Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `f` | function handle | Function to find the root of |
| `a` | float | Lower bound of interval |
| `b` | float | Upper bound of interval |
| `epsilon` | float | Desired precision |

### Output Parameters

| Parameter | Type | Description |
|-----------|------|-------------|
| `alpha` | float | Approximate root found |
| `iter` | int | Number of iterations performed |

### Precondition

⚠️ **Important:** `f(a) × f(b) < 0` (function must change sign)

## 📈 Examples

### Example 1: Cubic polynomial
**Function:** $f(x) = x^3 + 10x^2 + 11x - 70$  
**Interval:** $[1, 3]$  
**Root:** $\alpha \approx 2.0$

### Example 2: Another polynomial
**Function:** $f(x) = x^3 - 3x^2 + 6x - 8$  
**Interval:** $[0, 3]$  
**Root:** $\alpha \approx 2.0$

## 🔬 Detailed Algorithm

```
Input: f, a, b, epsilon
n ← ⌊log₂((b-a)/epsilon)⌋ + 1

For i = 1 to n:
    c ← (a + b) / 2
    If f(a) × f(c) ≤ 0:
        b ← c
    Else:
        a ← c
    If |b - a| < epsilon:
        Stop

Return: α = a, iter = i
```

## 🎓 Academic Context

- **Course:** Numerical Analysis (2023)
- **Learning Objectives:**
  - Understand iterative methods for equation solving
  - Implement and validate a classical algorithm
  - Compare different numerical approaches

## 📝 Possible Improvements

- [ ] Add unit tests
- [ ] Implement other methods (Newton, Secant)
- [ ] Performance comparison
- [ ] Handle degenerate cases
- [ ] Interactive visualization
- [ ] Port to Python/NumPy

## 📄 License

This project is provided for educational purposes. Free to use and modify.

---

**Author:** Riad  
**Year:** 2023  
**Module:** Numerical Analysis
