---
name: Hereditary Lindelöfness and cofinite refinement
kind: transfer
operator: cofinite-refinement
rule: iff-all
property: hereditarily-lindelof
status: lean
lean: TopologyByExample.CofiniteRefinement.hereditarilyLindelofSpace_iff
---
## Statement

The [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [hereditarily
Lindelöf](../properties/hereditarily-lindelof.md) if and only if $X$ is hereditarily
Lindelöf.

## Proof

The two topologies have the same [Lindelöf subsets](cofinite-refinement-lindelof.md).
Apply this to all subsets. $\blacksquare$
