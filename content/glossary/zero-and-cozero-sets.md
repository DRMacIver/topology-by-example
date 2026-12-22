---
name: Zero and cozero sets
aliases: [zero set, zero-set, cozero set, cozero-set, completely separated]
topics: [basics, separation]
summary: 'Subsets of the form $f^{-1}(0)$ (zero sets) and $f^{-1}(\mathbb{R} \setminus \{0\})$ (cozero sets) for continuous real-valued functions $f : X \to \mathbb{R}$.'
---
## Definition

In a topological space $X$:

- A **zero set** is a subset of the form $Z(f) = \{x \in X : f(x) = 0\}$ for some continuous function $f : X \to \mathbb{R}$.
- A **cozero set** is the complement of a zero set, equivalently a subset of the form $\operatorname{coz}(f) = \{x \in X : f(x) \ne 0\}$ for some continuous function $f : X \to \mathbb{R}$.

Every zero set is a closed [$G_\delta$ set](g-delta-and-f-sigma-sets.md) (since $Z(f) = \bigcap_{n=1}^\infty \{x : |f(x)| < 1/n\}$), and every cozero set is an open $F_\sigma$ set. In a [normal](../properties/normal.md) space, Urysohn's lemma implies that the zero sets are precisely the closed $G_\delta$ sets. Zero sets are closed under finite unions and countable intersections; cozero sets are closed under finite intersections and countable unions.

## Complete separation and related properties

Two subsets $A, B \subseteq X$ are **completely separated** (or *functionally separated*) if there is a continuous function $f : X \to [0, 1]$ with $f(A) \subseteq \{0\}$ and $f(B) \subseteq \{1\}$; equivalently, $A$ and $B$ are contained in disjoint zero sets.

Several separation and covering properties can be expressed in terms of these sets.

- A space is [completely regular](../properties/completely-regular.md) if and only if its cozero sets form a base.
- In an [$F$-space](../properties/f-space.md), disjoint cozero sets have disjoint closures. The [$F$-space property in the zero-set sense](../properties/zero-set-f-space.md) requires them to be completely separated.
- A space is [basically disconnected](../properties/basically-disconnected.md) if the closure of every cozero set is open.
- In a [$P$-space](../properties/p-space.md) every zero set is open, since every countable intersection of open sets is open.
- A space is [cozero complemented](../properties/cozero-complemented.md) if every cozero set has a disjoint cozero set whose union with it is dense.
