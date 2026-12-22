---
property: injectively-path-connected
value: true
when: [continuum]
status: lean
lean: TopologyByExample.ArcExampleCoverage.cofinite_arc
---
Let $x, y \in X$ be distinct. Since $|X| \ge \mathfrak{c}$, removing two points leaves $|X \setminus \{x, y\}| = |X| \ge \mathfrak{c} = |(0, 1)|$, so there is an injection $(0, 1) \to X \setminus \{x, y\}$. Extending it by $0 \mapsto x$ and $1 \mapsto y$ produces an injection $\gamma : I \to X$ with $\gamma(0) = x$ and $\gamma(1) = y$. Because $I$ is T₁, [every injective map from a T₁ space into a cofinite space is continuous](../results/injective-maps-continuous.md), so $\gamma$ is an injective path from $x$ to $y$. $\blacksquare$
