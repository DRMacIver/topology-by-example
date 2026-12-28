---
name: A compact-bounded nodec space cannot consist of cut points
kind: implication
hypotheses: [nodec, compact-bounded]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.NodecSpace.not_cutPointSpace_of_compactBounded
---
## Statement

No [compact-bounded](../properties/compact-bounded.md)
[nodec](../properties/nodec.md) space is a
[cut-point space](../properties/cut-point-space.md).

## Proof

A compact-bounded cut-point space has
[disjoint closed sets](compact-bounded-cut-point-space-disjoint-closed-sets.md)
$F_n$ each containing an infinite sequence of pairwise disjoint
nonempty open sets of the ambient space. This is
[impossible](nodec-compact-bounded-disjoint-closed-sets.md)
in a compact-bounded nodec space. $\blacksquare$
