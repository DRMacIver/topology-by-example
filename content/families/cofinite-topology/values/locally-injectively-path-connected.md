---
property: locally-injectively-path-connected
value: true
when: [continuum]
status: lean
lean: TopologyByExample.ArcExampleCoverage.cofinite_local
---
Every nonempty open set $U \subseteq X$ has finite complement, so $|U| = |X| \ge \mathfrak{c}$. For any distinct $x, y \in U$, we still have $|U \setminus \{x, y\}| \ge \mathfrak{c} = |(0, 1)|$, so an injection $(0, 1) \to U \setminus \{x, y\}$ extends via $0 \mapsto x$ and $1 \mapsto y$ to an injection $\gamma : I \to U$ with endpoints $x$ and $y$. Because $I$ is T₁, [every injective map from a T₁ space into a cofinite space is continuous](../results/injective-maps-continuous.md), so $\gamma$ is continuous into $X$ and hence into the subspace $U$. Thus every nonempty open set is injectively path connected, and the open neighbourhoods of each point already form a neighbourhood base of open injectively path connected sets. $\blacksquare$
