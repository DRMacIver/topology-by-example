---
name: Nonempty open sets are path connected
status: lean
lean: TopologyByExample.CofiniteReal.isPathConnected_of_isOpen
order: 3
---
## Statement

Every nonempty open set $U \subseteq \mathbb{R}$ is path connected: any two points
of $U$ are joined by a path with values in $U$.

## Proof

Let $x, y \in U$. If $x = y$, the constant path joins them. Otherwise the set
$U \setminus \{x, y\}$ has finite complement in $\mathbb{R}$, so it has
cardinality $\mathfrak{c} = |[0, 1]|$; choose an injection
$g : [0, 1] \to U \setminus \{x, y\}$. Let $\gamma(0) = x$, $\gamma(1) = y$ and
$\gamma(t) = g(t)$ for $0 < t < 1$. Then $\gamma$ is injective, so it is continuous,
since [injective maps from T₁ spaces are continuous](injective-maps-continuous.md),
and it is a path from $x$ to $y$ with values in $U$. $\blacksquare$
