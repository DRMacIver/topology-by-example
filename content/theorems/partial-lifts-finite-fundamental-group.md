---
name: Finite fundamental groups from partial lifts, finite generation and trivial first homology
kind: implication
hypotheses: [partial-lifts, finitely-generated-fundamental-group, trivial-first-homology]
conclusion: finite-fundamental-group
status: lean
lean: TopologyByExample.LiftedGroups.finite
---
## Statement

If a space has [finitely generated fundamental groups](../properties/finitely-generated-fundamental-group.md)
admitting [partial lifts](../properties/partial-lifts.md) and has
[trivial first homology](../properties/trivial-first-homology.md),
then its [fundamental groups are finite](../properties/finite-fundamental-group.md).

## Proof

Under these hypotheses [every fundamental group is trivial](partial-lifts-perfect-fundamental-group.md),
hence finite. $\blacksquare$
