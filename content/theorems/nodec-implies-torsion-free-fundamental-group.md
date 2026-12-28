---
name: Nodec spaces have torsion-free fundamental groups
kind: implication
hypotheses: [nodec]
conclusion: torsion-free-fundamental-group
status: lean
lean: TopologyByExample.NodecSpace.torsionFree_fundamentalGroup
---
## Statement

Every [nodec](../properties/nodec.md) space has
[torsion-free fundamental groups](../properties/torsion-free-fundamental-group.md).

## Proof

The fundamental groups are [free](nodec-free-fundamental-groups.md).
A nonidentity element of a free group is conjugate to a nonempty
cyclically reduced word. No cancellation occurs between successive
copies of this word, so no positive power is the identity. $\blacksquare$
