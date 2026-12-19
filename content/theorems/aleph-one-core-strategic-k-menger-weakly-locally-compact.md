---
name: Compact neighbourhoods in core-compact spaces of size $\aleph_1$ with a $k$-Menger strategy
kind: implication
hypotheses: [core-compact, cardinality-aleph-one, strategically-k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.core_of_alephOne
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.core_of_alephOne X t h1 h2 h3"
---
## Statement

Every [core-compact](../properties/core-compact.md)
space of [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md)
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Fix $x\in X$. Core-compactness gives an open neighbourhood $V$ of
$x$ such that every open cover of $X$ has a finite subfamily covering
$V$. A [compact bound](compact-bounds-strategic-aleph-one.md) for $V$ is a
compact neighbourhood of $x$. $\blacksquare$
