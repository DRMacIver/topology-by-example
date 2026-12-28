---
name: Noetherian Alexandrov spaces have finitely generated total homology
kind: implication
hypotheses: [alexandrov, noetherian]
conclusion: finitely-generated-homology
status: lean
lean: TopologyByExample.AlexandrovHomology.fg
---
## Statement

Every [Noetherian](../properties/noetherian.md)
[Alexandrov](../properties/alexandrov.md) space has
[finitely generated total homology](../properties/finitely-generated-homology.md).

## Proof

The topology whose open sets are the original closed sets is
[Artinian](../properties/artinian.md), since descending chains of
closed sets stabilise. In that topology the total homology is
[finitely generated](artinian-implies-finitely-generated-homology.md).
The original topology has [the same homology](alexandrov-dual-homology.md). $\blacksquare$
