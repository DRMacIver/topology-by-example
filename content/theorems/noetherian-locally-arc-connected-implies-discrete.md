---
name: Noetherian locally arc-connected spaces are discrete
kind: implication
hypotheses: [noetherian, locally-arc-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_noetherian_of_locallyArcConnected
---
## Statement

Every [Noetherian](../properties/noetherian.md) [locally arc-connected](../properties/locally-arc-connected.md) space is [discrete](../properties/discrete.md).

## Proof

Let $x \in X$. Local arc-connectedness provides an open arc-connected neighbourhood $V$ of $x$. As a subspace of a Noetherian space, $V$ is itself Noetherian, so it cannot contain an embedded copy of the unit interval and therefore has at most one point. Thus $V = \{x\}$ is open. $\blacksquare$
