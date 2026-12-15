---
name: Locally arc-connected scattered spaces are discrete
kind: implication
hypotheses: [locally-arc-connected, scattered]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace
---
## Statement

Every [locally arc-connected](../properties/locally-arc-connected.md)
[scattered](../properties/scattered.md) space is discrete.

## Proof

Let $x \in X$. Local arc connectedness supplies an open arc-connected
neighbourhood $V$ of $x$. Since
[subspaces of scattered spaces are scattered](injective-continuous-scattered.md),
$V$ is scattered and arc connected, so
[$V$ has at most one point](arc-connected-scattered-implies-subsingleton.md).
Thus $V = \{x\}$, and every singleton is open. $\blacksquare$
