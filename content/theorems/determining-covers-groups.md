---
name: 'Metrizability of topological groups with a determining cover'
kind: general
concerns: {properties: [admits-topological-group-structure, t2, metrizable, first-countable]}
status: lean
lean: TopologyByExample.DeterminingCover.Cover.iff_metrizable
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [point-countable determining cover](determining-covers-points.md)
by [first countable](../properties/first-countable.md) subspaces.
Then $G$ is [metrizable](../properties/metrizable.md) if and only if
it is an [$A$-space](determining-covers-finite.md).

## Proof

*The $A$-space condition gives metrizability.* A Hausdorff topological
group is regular. Thus the
[first countability criterion](determining-covers-first-countable.md)
applies, and the [Birkhoff–Kakutani theorem](first-countable-t0-admits-group-implies-metrizable.md)
gives metrizability.

*Metrizability gives the $A$-space condition.* A metric gives a
countable local base at every point. Apply the converse direction
of the same first countability criterion. $\blacksquare$
