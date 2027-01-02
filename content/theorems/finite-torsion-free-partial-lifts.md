---
name: 'Partial lifts for finite torsion-free fundamental groups'
kind: implication
hypotheses: [finite-fundamental-group, torsion-free-fundamental-group]
conclusion: partial-lifts
status: lean
lean: TopologyByExample.LiftedGroups.of_finite_torsionFree
---
## Statement

If the fundamental groups of a space are
[finite](../properties/finite-fundamental-group.md) and
[torsion-free](../properties/torsion-free-fundamental-group.md), then
they admit [partial lifts](../properties/partial-lifts.md).

## Proof

In each group all elements have finite order and therefore equal
the identity. The constant map to the identity of the free group
lifts every finite multiplication table. $\blacksquare$
