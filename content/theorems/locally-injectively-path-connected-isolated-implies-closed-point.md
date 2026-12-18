---
name: An isolated point in a locally injectively path connected space is closed
kind: implication
hypotheses: [locally-injectively-path-connected, has-isolated-point]
conclusion: has-closed-point
status: lean
lean: TopologyByExample.hasClosedPoint_of_locallyInjectivelyPathConnected_isolated
---
## Statement

A [locally injectively path connected](../properties/locally-injectively-path-connected.md)
space with an [isolated point](../properties/has-isolated-point.md)
[has a closed point](../properties/has-closed-point.md). In fact every isolated point is closed.

## Proof

Let $p$ be isolated and $x \ne p$. Choose an open injectively path connected
neighbourhood $V$ of $x$. If $p$ belonged to $V$, it would still be isolated
there, forcing [$V$ to be a singleton](injectively-path-connected-isolated-implies-subsingleton.md).
Thus $V$ misses $p$, so the complement of $\{p\}$ is open. $\blacksquare$
