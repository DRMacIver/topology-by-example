---
name: From σ-relative compactness to σ-compactness in spaces of size $\aleph_1$ with a $k$-Menger strategy
kind: implication
hypotheses: [sigma-relatively-compact, cardinality-aleph-one, strategically-k-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.sigma_of_alephOne
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.sigma_of_alephOne X t h1 h2 h3"
---
## Statement

Every [σ-relatively compact](../properties/sigma-relatively-compact.md)
space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Take a countable cover of $X$ by sets $A_n$ such that each open
cover of $X$ has a finite subfamily covering $A_n$ for each $n$.
Choose a [compact bound](compact-bounds-strategic-aleph-one.md) $K_n$ for
each $A_n$. The sets $K_n$ form a countable compact cover of $X$. $\blacksquare$
