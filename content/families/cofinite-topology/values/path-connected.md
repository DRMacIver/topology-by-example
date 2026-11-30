---
property: path-connected
value: true
when: [continuum]
status: lean
lean: TopologyByExample.CofiniteTopology.joined
lean_proof: "⟨TopologyByExample.CofiniteTopology.joined h_continuum⟩"
---
Let $x, y \in X$. If $x = y$, the constant path joins them. Otherwise, the set $X$
is infinite, so removing the two points $x$ and $y$ does not change its
cardinality, and $|X \setminus \{x, y\}| \ge \mathfrak{c} = |[0, 1]|$. Choose an
injection $g : [0, 1] \to X \setminus \{x, y\}$, and let $\gamma(0) = x$,
$\gamma(1) = y$ and $\gamma(t) = g(t)$ for $0 < t < 1$. Then $\gamma$ is injective,
so it is continuous by the result that
[every injective map from a T₁ space is continuous](../results/injective-maps-continuous.md),
and it is a path from $x$ to $y$. $\blacksquare$
