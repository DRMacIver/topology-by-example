---
name: A cofinite topology on a set of at least continuum cardinality is path connected
kind: general
status: lean
lean: TopologyByExample.CofiniteTopology.joined
concerns:
  properties: [path-connected]
---
## Statement

Let $X$ be a set with $|X| \ge \mathfrak{c}$, with the cofinite topology, whose
open sets are $\emptyset$ and the sets with finite complement. Then any two points
of $X$ are joined by a path, so $X$ is
[path connected](../properties/path-connected.md).

## Proof

Let $x, y \in X$. If $x = y$, the constant path joins them. Otherwise, the set $X$
is infinite, so removing the two points $x$ and $y$ does not change its
cardinality, and $|X \setminus \{x, y\}| \ge \mathfrak{c} = |[0, 1]|$. Choose an
injection $g : [0, 1] \to X \setminus \{x, y\}$, and let $\gamma(0) = x$,
$\gamma(1) = y$ and $\gamma(t) = g(t)$ for $0 < t < 1$. Then $\gamma$ is injective,
so it is continuous by the theorem that
[every injective map from a T₁ space to a cofinite topology is continuous](cofinite-injective-continuous.md),
and it is a path from $x$ to $y$. $\blacksquare$
