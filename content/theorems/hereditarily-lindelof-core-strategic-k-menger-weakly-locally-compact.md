---
name: Compact neighbourhoods in hereditarily Lindelöf core-compact spaces with a $k$-Menger strategy
kind: implication
hypotheses: [hereditarily-lindelof, core-compact, strategically-k-menger]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.core_of_hereditarilyLindelof
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.core_of_hereditarilyLindelof X t h1 h2 h3"
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[core-compact](../properties/core-compact.md) space that is
[strategically $k$-Menger](../properties/strategically-k-menger.md)
is [weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

For each point $x$ choose an open neighbourhood $U$ such that every
open cover of $X$ has a finite subfamily covering $U$, using
core-compactness. Enlarge $U$ to a
[compact set](compact-bounds-strategic-hereditarily-lindelof.md).
This gives a compact neighbourhood of $x$. $\blacksquare$
