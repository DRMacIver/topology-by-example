---
name: Anti-Urysohn almost P-spaces are σ-connected
kind: implication
hypotheses: [anti-urysohn, almost-p-space]
conclusion: sigma-connected
status: lean
lean: TopologyByExample.AntiUrysohnSpace.sigmaConnected_of_almostP
---
## Statement

Every [anti-Urysohn](../properties/anti-urysohn.md)
[almost P-space](../properties/almost-p-space.md)
is [σ-connected](../properties/sigma-connected.md).

## Proof

In a countable closed partition each cell is the intersection of the
open complements of the other cells. It is a $G_\delta$, so every
nonempty cell has nonempty interior. The closures of any two nonempty
interiors must meet, yet each is contained in its own cell.
Thus at most one cell is nonempty. $\blacksquare$
