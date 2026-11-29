---
name: Not normal
status: lean
lean: TopologyByExample.RationalSequence.not_normalSpace
order: 6
---
## Statement

The rational sequence topology is not normal: there are two disjoint closed sets
that do not have disjoint open neighbourhoods.

## Proof

The space is [separable](../separable.md) and the irrationals form a
[closed discrete set of cardinality $\mathfrak{c}$](irrationals-closed-discrete.md),
so it is not normal, by the theorem that
[a separable space with a closed discrete set of cardinality at least the continuum is not normal](../../../theorems/jones-lemma.md).
$\blacksquare$
