---
name: Compact neighbourhoods in core-compact pseudoradial spaces with a $k$-Menger strategy
kind: implication
hypotheses: [core-compact, pseudoradial, strategically-k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.core_of_pseudoradial
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.core_of_pseudoradial X t h1 h2 h3"
---
## Statement

Every [core-compact](../properties/core-compact.md)
[pseudoradial](../properties/pseudoradial.md) space
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Fix $x\in X$. Core-compactness gives an open neighbourhood $V$ of
$x$ such that every open cover of $X$ has a finite subfamily covering
$V$. A [compact bound](compact-bounds-strategic-pseudoradial.md) for $V$ is a
compact neighbourhood of $x$. $\blacksquare$
