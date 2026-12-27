---
name: 'Compact-boundedness of a disjoint sum'
kind: transfer
operator: sum
rule: iff-all
property: compact-bounded
status: lean
lean: TopologyByExample.CompactBoundedSpace.sum_iff
---
## Statement

The disjoint sum $X\sqcup Y$ is [compact-bounded](../properties/compact-bounded.md)
if and only if both summands are.

## Proof

*From the summands to the sum.* In each summand take the nonempty
traces there of the given open sets. Choose a compact set meeting all
these traces, using the empty set for an empty family of traces and
repeating terms for a nonempty finite family. The union of the two
compact sets is compact and meets every given open set.

*From the sum to the summands.* The empty space satisfies the condition
vacuously. Each nonempty summand is a [continuous image](compact-bounded-dense-images.md)
of the sum by collapsing the other to one point. $\blacksquare$
