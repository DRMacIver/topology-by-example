---
name: An injectively path connected space with an isolated point is a singleton
kind: implication
hypotheses: [injectively-path-connected, has-isolated-point]
conclusion: subsingleton
status: lean
lean: TopologyByExample.subsingleton_of_injectivelyPathConnected_isolated
---
## Statement

An [injectively path connected](../properties/injectively-path-connected.md)
space with an [isolated point](../properties/has-isolated-point.md) has
[at most one point](../properties/subsingleton.md).

## Proof

Let $x$ be isolated. If there were another point $y$, an injective path
from $x$ to $y$ would pull the open set $\{x\}$ back to $\{0\}$,
which is not open in $[0,1]$. $\blacksquare$
