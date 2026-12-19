---
name: Strategically $k$-Menger $k_1$-spaces are σ-compact
kind: implication
hypotheses: [k1-space, strategically-k-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.sigma_of_kOne
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.sigma_of_kOne X t h1 h2"
---
## Statement

Every [strategically $k$-Menger](../properties/strategically-k-menger.md)
[$k_1$-space](../properties/k1-space.md) is
[σ-compact](../properties/sigma-compact.md).

## Proof

The strategy gives a
[countable cover](k1-strategic-k-menger-sigma-relative.md) of $X$
by sets $A_n$ such that each open cover of $X$ has a finite
subfamily covering $A_n$ for each $n$. Enlarge each $A_n$ to a
[compact set](compact-bounds-strategic-k1.md). These compact sets
still cover $X$. $\blacksquare$
