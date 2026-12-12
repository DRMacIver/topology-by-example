---
name: Hereditary Lindelöfness of a cofinite-point extension
kind: transfer
operator: cofinite-point
rule: iff-all
property: hereditarily-lindelof
status: lean
lean: TopologyByExample.CofinitePoint.hereditarilyLindelof_iff
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is [hereditarily Lindelöf](../properties/hereditarily-lindelof.md) if and only if $X$ is.

## Proof

Every subspace of $X$ remains a subspace of the extension. In the other direction, for any subspace of the extension and any open cover, take a countable subcover of its trace on $X$ and at most one more member for the new point. $\blacksquare$
