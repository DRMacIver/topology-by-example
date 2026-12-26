---
name: 'Shrinking quasi-H-closed spaces are compact'
kind: implication
hypotheses: [shrinking, quasi-h-closed]
conclusion: compact
status: lean
lean: TopologyByExample.QuasiHClosedSpace.compact_of_shrinking
---
## Statement

Every [shrinking](../properties/shrinking.md)
[quasi-H-closed](../properties/quasi-h-closed.md) space is
[compact](../properties/compact.md).

## Proof

For an open cover $\mathcal U$ choose an open cover $(W_U)_{U\in\mathcal U}$
with $\overline{W_U}\subseteq U$ for each $U$. By quasi-H-closedness,
finitely many of the $\overline{W_U}$ cover the space. The corresponding
members of $\mathcal U$ give a finite subcover. $\blacksquare$
