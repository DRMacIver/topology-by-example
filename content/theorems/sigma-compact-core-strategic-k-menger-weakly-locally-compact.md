---
name: Compact neighbourhoods in σ-compact core-compact spaces with a $k$-Menger strategy
kind: implication
hypotheses: [sigma-compact, core-compact, strategically-k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.core_of_sigmaCompact
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.core_of_sigmaCompact X t h1 h2 h3"
---
## Statement

Every [σ-compact](../properties/sigma-compact.md)
[core-compact](../properties/core-compact.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

Given $x\in X$, core-compactness supplies an open neighbourhood
$V\ll X$ of $x$. Thus every open cover of $X$ has a finite subfamily
covering $V$. A [compact bound](compact-bounds-strategic-sigma-compact.md)
for $V$ is a compact neighbourhood of $x$. $\blacksquare$
