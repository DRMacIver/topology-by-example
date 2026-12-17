---
name: Every anticompact locally injectively path connected space is discrete
kind: implication
hypotheses: [anticompact, locally-injectively-path-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.SizeThreeGapResolutions.discreteTopology_of_anticompact_locallyInjectivelyPathConnected
---
## Statement

Every [anticompact](../properties/anticompact.md), [locally injectively path connected](../properties/locally-injectively-path-connected.md) space is [discrete](../properties/discrete.md).

## Proof

Let $x$ be a point of an anticompact, locally injectively path connected space $X$. Choose an open injectively path connected neighbourhood $V$ of $x$. As a subspace of $X$, $V$ is also anticompact: any compact subset of $V$ is compact in $X$ and hence finite. Since $V$ is both anticompact and injectively path connected, it has at most one point, so $V = \{x\}$. Thus every singleton is open and $X$ is discrete. $\blacksquare$
