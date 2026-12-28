---
name: 'Discrete sets of closed nonisolated points in nodec spaces'
kind: general
concerns:
  properties: [nodec]
status: lean
lean: TopologyByExample.NodecSpace.closed_discrete
---
## Statement

A discrete subset of a [nodec](../properties/nodec.md) space is
closed if all its points are closed and nonisolated in the ambient
space.

## Proof

Let $D$ be such a set. If $D$ were not nowhere dense, its closure would
contain a nonempty open set. That set would meet $D$
at some $x$. Intersecting with an open neighbourhood isolating $x$ in
$D$ would give a neighbourhood of $x$ contained in
$\overline{\{x\}}=\{x\}$, a contradiction. Thus $D$ is nowhere dense
and hence closed. $\blacksquare$
