---
name: Dimension at most one and duplicates with uncountable fibres
kind: transfer
operator: uncountable-duplicate
rule: iff-all
property: dim-at-most-one
status: lean
lean: TopologyByExample.UncountableDuplicate.dimOne_iff
---
## Statement

The [duplicate with uncountable fibres](../operators/uncountable-duplicate.md)
of $X$ has [dimension at most one](../properties/dim-at-most-one.md)
if and only if $X$ does.

## Proof

Take $n=1$ in the [covering dimension criterion](covering-dimension-isolated-complement.md).
The projection is a retraction onto the original copy and all the
remaining points are isolated. $\blacksquare$
