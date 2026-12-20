---
name: Homotopy and retract
aliases: [homotopy, homotopy equivalence, retract, retraction, deformation retract, weak homotopy equivalence]
topics: [algebraic-and-finite]
summary: Continuous deformations between maps (homotopies), homotopy equivalences, retracts, deformation retracts, and weak homotopy equivalences.
---
## Homotopy and homotopy equivalence

Let $f, g : X \to Y$ be continuous maps between topological spaces. A **homotopy** from $f$ to $g$ is a continuous map $H : X \times [0, 1] \to Y$ such that $H(x, 0) = f(x)$ and $H(x, 1) = g(x)$ for all $x \in X$. When such an $H$ exists, $f$ and $g$ are *homotopic* ($f \simeq g$).

A continuous map $f : X \to Y$ is a **homotopy equivalence** if there is a continuous map $g : Y \to X$ with $g \circ f \simeq \mathrm{id}_X$ and $f \circ g \simeq \mathrm{id}_Y$. A space homotopy equivalent to a one-point space is [contractible](../properties/contractible.md). A continuous map $f : X \to Y$ is a **weak homotopy equivalence** if it induces bijections on path components and isomorphisms on all homotopy groups $\pi_n(X, x_0) \to \pi_n(Y, f(x_0))$ for every $n \ge 1$ and $x_0 \in X$; a space weakly homotopy equivalent to a point is [weakly contractible](../properties/weakly-contractible.md).

## Retracts and deformation retracts

Let $A \subseteq X$ be a subspace with inclusion $i : A \hookrightarrow X$.

- A **retraction** of $X$ onto $A$ is a continuous map $r : X \to A$ with $r \circ i = \mathrm{id}_A$ (that is, $r(a) = a$ for all $a \in A$). The subspace $A$ is then a **retract** of $X$. Every retract of a Hausdorff space is closed (and more generally, see [closed retracts](../properties/closed-retracts.md)).
- A **deformation retraction** of $X$ onto $A$ is a homotopy $H : X \times [0, 1] \to X$ with $H(x, 0) = x$, $H(x, 1) \in A$ for all $x \in X$, and $H(a, 1) = a$ for all $a \in A$ (a *strong deformation retraction* requires $H(a, t) = a$ for all $a \in A$ and $t \in [0, 1]$). If $A$ is a deformation retract of $X$, the inclusion $A \hookrightarrow X$ is a homotopy equivalence.
