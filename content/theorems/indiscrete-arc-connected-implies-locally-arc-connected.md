---
name: Indiscrete arc-connected spaces are locally arc connected
kind: implication
hypotheses: [indiscrete, arc-connected]
conclusion: locally-arc-connected
status: lean
lean: TopologyByExample.ArcExampleCoverage.indiscrete_local_general
---
## Statement

Every [indiscrete](../properties/indiscrete.md)
[arc-connected](../properties/arc-connected.md) space is
[locally arc connected](../properties/locally-arc-connected.md).

## Proof

Every nonempty open set is the whole space, which is arc connected.
Thus each point has the required open neighbourhood basis. $\blacksquare$
