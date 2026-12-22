---
name: Indiscrete injectively path connected spaces are locally injectively path connected
kind: implication
hypotheses: [indiscrete, injectively-path-connected]
conclusion: locally-injectively-path-connected
status: lean
lean: TopologyByExample.ArcExampleCoverage.indiscrete_local_general
---
## Statement

Every [indiscrete](../properties/indiscrete.md)
[injectively path connected](../properties/injectively-path-connected.md) space is
[locally injectively path connected](../properties/locally-injectively-path-connected.md).

## Proof

Every nonempty open set is the whole space, which is injectively path connected.
Thus each point has the required open neighbourhood base. $\blacksquare$
