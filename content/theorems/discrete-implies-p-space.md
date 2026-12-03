---
name: Discrete spaces are P-spaces
kind: implication
status: lean
lean: TopologyByExample.DiscreteTopology.pSpace
hypotheses:
- discrete
conclusion: p-space
---
## Statement

Every discrete space is a [P-space](../properties/p-space.md).

## Proof

Every subset of a discrete space is open, including every countable intersection of open sets. $\blacksquare$
