---
name: A countably compact normal Hausdorff F-space cannot have cardinality $\aleph_1$
kind: implication
hypotheses: [t2, normal, countably-compact, f-space]
conclusion: ~cardinality-aleph-one
status: lean
lean: TopologyByExample.ExtremalTree.ne_aleph_one
---
## Statement

No [countably compact](../properties/countably-compact.md)
[normal](../properties/normal.md) Hausdorff [F-space](../properties/f-space.md)
has [cardinality $\aleph_1$](../properties/cardinality-aleph-one.md).

## Proof

Such a space would be infinite, hence have cardinality
[at least $2^{\aleph_1}$](countably-compact-normal-f-space-power-aleph-one.md).
This exceeds $\aleph_1$ by Cantor's theorem. $\blacksquare$
