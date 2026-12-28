---
name: Baire anti-Urysohn spaces are σ-connected
kind: implication
hypotheses: [anti-urysohn, baire]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.AntiUrysohnSpace.sigmaConnected_of_baire
---
## Statement

Every [Baire](../properties/baire.md)
[anti-Urysohn space](../properties/anti-urysohn.md)
is [σ-connected](../properties/sigma-connected.md).

## Proof

In a countable closed partition at most one cell can have nonempty
interior. Otherwise the closures of two such interiors would meet,
even though each closure lies in its own cell.

The interiors have dense union, since their complement is contained
in the countable union of the nowhere dense boundaries of the cells.
If the space is nonempty, some cell therefore contains a dense open
set. Being closed, that cell is the whole space. $\blacksquare$
