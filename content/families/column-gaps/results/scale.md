---
name: Pseudocompactness for a scale partition with empty initial layers
order: 15
when: [partitions, empty-bottom]
status: lean
lean: TopologyByExample.ColumnGap.Data.pseudocompactSpace_iff_boundingNumber_eq
---
## Statement

Suppose $A_0=B_0=\varnothing$ and $A_\alpha\cup B_\alpha=R_\alpha$
for all $\alpha>0$. Then $Y$ is
[pseudocompact](../../../properties/pseudocompact.md) if and only if
[the bounding number is $\aleph_1$](../../../axioms/bounding-number-aleph-one.md).

## Proof

*From $\mathfrak b=\aleph_1$ to pseudocompactness.* An infinite subset
of the array either meets some column in infinitely many points or has
finite sections. In the latter case it
[meets some positive region infinitely often](hitting.md). One of the
two layers partitioning that region therefore meets it infinitely often,
and that layer equals its increment. Apply the
[pseudocompactness test](coverage.md).

*From pseudocompactness to $\mathfrak b=\aleph_1$.* The
[pseudocompactness test](coverage.md) excludes a
[common cutoff](obstruction.md), so the [cutoff criterion for a scale
partition](scale-cutoff.md) excludes $\mathfrak b>\aleph_1$. $\blacksquare$
