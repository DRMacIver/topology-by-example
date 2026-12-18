---
name: Locally injectively path connected scattered spaces are discrete
kind: implication
hypotheses: [locally-injectively-path-connected, scattered]
conclusion: discrete
status: lean
lean: TopologyByExample.discreteTopology_of_locallyInjectivelyPathConnectedSpace_of_scatteredSpace
---
## Statement

Every [locally injectively path connected](../properties/locally-injectively-path-connected.md)
[scattered](../properties/scattered.md) space is discrete.

## Proof

Let $x \in X$. Local injective path connectedness supplies an open injectively path connected
neighbourhood $V$ of $x$. Since
[subspaces of scattered spaces are scattered](injective-continuous-scattered.md),
$V$ is scattered and injectively path connected, so
[$V$ has at most one point](injectively-path-connected-scattered-implies-subsingleton.md).
Thus $V = \{x\}$, and every singleton is open. $\blacksquare$
