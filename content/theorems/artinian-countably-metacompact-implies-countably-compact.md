---
name: Countably metacompact Artinian spaces are countably compact
kind: implication
hypotheses: [artinian, countably-metacompact]
conclusion: countably-compact
status: lean
lean: TopologyByExample.ArtinianSpace.countablyCompact_of_countablyMetacompact
---
## Statement

Every [countably metacompact](../properties/countably-metacompact.md)
[Artinian](../properties/artinian.md) space is
[countably compact](../properties/countably-compact.md).

## Proof

Take a point-finite open refinement of a countable open cover that
still covers the space. There is a
[finite dense subset](artinian-subsets-have-finite-cofinal-sets.md).
Each of its points belongs to only finitely many members of the
refinement, and every nonempty member meets this subset. Hence only
finitely many members are nonempty. Choosing a member of the original
cover containing each of these gives a finite subcover. $\blacksquare$
