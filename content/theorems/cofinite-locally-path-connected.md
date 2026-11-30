---
name: A cofinite topology on a set of at least continuum cardinality is locally path connected
kind: general
status: lean
lean: TopologyByExample.CofiniteTopology.locallyPathConnectedSpace
concerns:
  properties: [locally-path-connected]
---
## Statement

Let $X$ be a set with $|X| \ge \mathfrak{c}$, with the cofinite topology, whose
open sets are $\emptyset$ and the sets with finite complement. Then $X$ is
[locally path connected](../properties/locally-path-connected.md).

## Proof

Let $N$ be a neighbourhood of a point of $X$, and let $U$ be its interior, a
nonempty open set, so $X \setminus U$ is finite. We show that any two points
$y, z \in U$ are joined by a path with values in $U$; then $U$ is a path connected
neighbourhood of the point inside $N$. If $y = z$, the constant path does it.
Otherwise the set $G = (X \setminus U) \cup \{y, z\}$ is finite and $X$ is infinite,
so $|X \setminus G| = |X| \ge \mathfrak{c}$. Choose an injection
$g : [0, 1] \to X \setminus G$, and let $\gamma(0) = y$, $\gamma(1) = z$ and
$\gamma(t) = g(t)$ for $0 < t < 1$. Then $\gamma$ is injective, so it is continuous
by the theorem that
[every injective map from a T₁ space to a cofinite topology is continuous](cofinite-injective-continuous.md),
and its values lie in $U$. $\blacksquare$
