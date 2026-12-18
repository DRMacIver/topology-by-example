---
name: Finite generation of fundamental groups under local orderability and unique sequential limits
kind: implication
hypotheses: [locally-orderable, unique-sequential-limits]
conclusion: finitely-generated-fundamental-group
status: lean
lean: TopologyByExample.OrderedRecognition.finitelyGenerated
---
## Statement

Every [locally orderable](../properties/locally-orderable.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
has [finitely generated fundamental group](../properties/finitely-generated-fundamental-group.md).

## Proof

At each basepoint the
[fundamental group is trivial or infinite cyclic](locally-orderable-unique-sequential-limits-implies-abelian-fundamental-group.md),
so one generator suffices. $\blacksquare$
