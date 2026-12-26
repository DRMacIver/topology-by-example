---
name: A disjoint sum is locally simply connected iff both summands are
kind: transfer
operator: sum
rule: iff-all
property: locally-simply-connected
status: lean
lean: TopologyByExample.LocalHomotopy.sum_localSimple_iff
---
## Statement

The [disjoint sum](../operators/sum.md) $X \sqcup Y$ is
[locally simply connected](../properties/locally-simply-connected.md)
if and only if both summands are locally simply connected.

## Proof

*Suppose both summands are locally simply connected.* Given an open
neighbourhood of a point in the sum, intersect it with the summand
containing the point. This intersection contains a
[simply connected](../properties/simply-connected.md) open neighbourhood
in that summand. It is open in the sum and has the same subspace topology.

*Suppose the sum is locally simply connected.* Each summand is open.
Consequently, the members of a simply connected open basis of the sum
that lie in a given summand form a simply connected open basis for that
summand. $\blacksquare$
