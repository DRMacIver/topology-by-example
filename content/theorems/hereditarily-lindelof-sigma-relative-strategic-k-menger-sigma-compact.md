---
name: σ-compactness from σ-relative compactness in hereditarily Lindelöf spaces with a $k$-Menger strategy
kind: implication
hypotheses: [hereditarily-lindelof, sigma-relatively-compact, strategically-k-menger]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.CoverGames.StrategicBounds.sigma_of_hereditarilyLindelof
lean_proof: "@TopologyByExample.CoverGames.StrategicBounds.sigma_of_hereditarilyLindelof X t h1 h2 h3"
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
[σ-relatively compact](../properties/sigma-relatively-compact.md) space
that is [strategically $k$-Menger](../properties/strategically-k-menger.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Take a countable cover by sets $B_n$ such that each open cover of $X$
has a finite subfamily covering $B_n$ for each $n$. Enlarge each $B_n$
to a [compact set](compact-bounds-strategic-hereditarily-lindelof.md).
These sets give a countable compact cover. $\blacksquare$
