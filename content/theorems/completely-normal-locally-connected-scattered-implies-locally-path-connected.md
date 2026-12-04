---
name: Completely normal locally connected scattered spaces are locally path connected
kind: implication
hypotheses: [completely-normal, locally-connected, scattered]
conclusion: locally-path-connected
status: lean
lean: TopologyByExample.locallyPathConnectedSpace_of_completelyNormal_locallyConnected_scattered
---
## Statement

Every [completely normal](../properties/completely-normal.md), [locally connected](../properties/locally-connected.md), [scattered](../properties/scattered.md) space is [locally path connected](../properties/locally-path-connected.md).

## Proof

Let $X$ be a completely normal, locally connected, scattered space, and let $V$ be an open neighbourhood of a point $x \in X$. Because $X$ is locally connected, $V$ contains a connected open neighbourhood $U$ of $x$.

As an open subspace of $X$, the set $U$ is connected, locally connected, and scattered, so it is [strongly connected](connected-locally-connected-scattered-implies-strongly-connected.md). Because $X$ is completely normal, its subspace $U$ is normal; being both normal and strongly connected, $U$ is [ultraconnected](normal-strongly-connected-implies-ultraconnected.md), and hence [path connected](ultraconnected-implies-path-connected.md). Thus every neighbourhood of $x$ contains a path-connected open neighbourhood of $x$, so $X$ is locally path connected. $\blacksquare$
