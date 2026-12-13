---
name: Paracompact hyperconnected spaces are compact
kind: implication
hypotheses: [paracompact, hyperconnected]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_paracompact_hyperconnected
---
## Statement

Every [paracompact](../properties/paracompact.md)
[hyperconnected](../properties/hyperconnected.md) space is
[compact](../properties/compact.md).

## Proof

Take a locally finite open refinement of an open cover. If the space
is nonempty, choose a nonempty open set meeting only finitely many
members of the refinement. By hyperconnectedness it meets every
nonempty member. Thus finitely many members suffice, and the
corresponding members of the original cover also suffice. The empty
space is compact as well. $\blacksquare$
