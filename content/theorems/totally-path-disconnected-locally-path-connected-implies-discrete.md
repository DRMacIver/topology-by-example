---
name: 'Totally path disconnected, locally path connected spaces are discrete'
kind: implication
hypotheses: [totally-path-disconnected, locally-path-connected]
conclusion: discrete
status: lean
lean: TopologyByExample.TotallyPathDisconnectedSpace.discreteTopology
cross_ids:
  pi-base: [T000089, T000861]
---
## Statement

Every [totally path disconnected](../properties/totally-path-disconnected.md),
[locally path connected](../properties/locally-path-connected.md) space is
[discrete](../properties/discrete.md).

## Proof

Let $X$ be such a space and $x \in X$. Since $X$ is locally path connected, $x$
has a [path connected](../properties/path-connected.md) neighbourhood $M$ (take the
neighbourhood $X$ itself in the definition). Every $z \in M$ is joined to $x$ by a
path in $M$, so $z = x$, because $X$ is totally path disconnected. So
$M = \{x\}$, and $\{x\}$ is a neighbourhood of its only point, that is, open. Every
singleton being open, $X$ is discrete. $\blacksquare$
