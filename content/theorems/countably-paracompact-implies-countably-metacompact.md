---
name: Countably paracompact implies countably metacompact
kind: implication
hypotheses: [countably-paracompact]
conclusion: countably-metacompact
status: lean
lean: instance
---
## Statement

Every space that is [countably paracompact](../properties/countably-paracompact.md) is [countably metacompact](../properties/countably-metacompact.md).

## Proof

Every locally finite family of subsets is point-finite: if a point has a neighbourhood meeting only finitely many members of the family, then in particular only finitely many members contain that point. Thus any locally finite open refinement of a countable open cover is also point-finite. $\blacksquare$
