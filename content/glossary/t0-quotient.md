---
name: Kolmogorov quotient
aliases: ['$T_0$ quotient', '$T_0$-quotient', topological indistinguishability]
topics: [basics, separation]
summary: The quotient of a topological space obtained by identifying topologically indistinguishable points.
---
## Definition

Two points $x, y$ of a topological space $X$ are **topologically indistinguishable**, written $x \sim y$, if they belong to the exact same open sets (equivalently, $\overline{\{x\}} = \overline{\{y\}}$, or $x \le_\tau y$ and $y \le_\tau x$ in the [specialisation preorder](specialisation-preorder.md)).

The **Kolmogorov quotient** (or **$T_0$ quotient**) of $X$ is the [quotient space](quotient-topology.md) $X / {\sim}$.

## Basic properties

The quotient projection $q : X \to X / {\sim}$ is both an open map and a closed map, and $U \mapsto q^{-1}(U)$ is an order isomorphism between the open-set lattices of $X / {\sim}$ and $X$. The space $X / {\sim}$ is always [T₀](../properties/t0.md), and every continuous map from $X$ into a T₀ space factors uniquely through $q$. Because the open-set lattice is unchanged, topological properties defined purely in terms of open sets (such as compactness, connectedness, regularity, normality, and Lindelöfness) hold for $X$ if and only if they hold for $X / {\sim}$, whereas properties that distinguish indistinguishable points (such as T₀, T₁, Hausdorffness, or cardinality) do not.
