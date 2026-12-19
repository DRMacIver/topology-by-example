---
name: A connected locally injectively path connected space with an isolated point is a singleton
kind: implication
hypotheses: [connected, locally-injectively-path-connected, has-isolated-point]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_connected_locallyInjectivelyPathConnected_isolated
---
## Statement

A [connected](../properties/connected.md),
[locally injectively path connected](../properties/locally-injectively-path-connected.md)
space with an [isolated point](../properties/has-isolated-point.md) has
[at most one point](../properties/subsingleton.md).

## Proof

Let $x$ be isolated. Each $y \ne x$ has an injectively path connected
open neighbourhood $V$. If $x$ belonged to $V$, it would be isolated in $V$,
so [$V$ would be a singleton](injectively-path-connected-isolated-implies-subsingleton.md).
Thus $V$ misses $x$. Hence $\{x\}$ is closed as well as open, so
connectedness gives $X = \{x\}$. $\blacksquare$
