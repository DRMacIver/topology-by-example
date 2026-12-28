---
name: Scatteredness of duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: scattered
status: lean
lean: TopologyByExample.UncountableDuplicate.scattered_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ is [scattered](../properties/scattered.md) if and only if $X$ is.

## Proof

Every subset meeting the leaves has an isolated point. The remaining
subsets lie in the embedded copy of $X$, where the existence of an
isolated point in each nonempty subset is precisely scatteredness
of $X$. $\blacksquare$
