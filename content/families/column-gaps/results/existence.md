---
name: Existence of a pseudocompact example
order: 16
status: lean
lean: TopologyByExample.ColumnGap.exists_pseudocompactSpace_iff
---
## Statement

A two-sided gap space with column limits can be
[pseudocompact](../../../properties/pseudocompact.md) if and only if
[the bounding number is $\aleph_1$](../../../axioms/bounding-number-aleph-one.md).

## Proof

*From $\mathfrak b=\aleph_1$ to existence.* Take a
[partition of the regions below a scale](partition.md) and
[empty its initial layers](cleared.md). Then
[the resulting space is pseudocompact](scale.md).

*From existence to $\mathfrak b=\aleph_1$.* If $\mathfrak b>\aleph_1$,
every such gap has a [common cutoff](large-b.md). Its
[graph](obstruction.md) contradicts the [pseudocompactness test](coverage.md).
$\blacksquare$
