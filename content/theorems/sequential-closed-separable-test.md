---
name: 'Countably tight spaces with sequential closed separable subspaces are sequential'
kind: general
concerns:
  properties: [sequential, countable-tightness, separable]
status: lean
lean: TopologyByExample.SequentialTraces.of_closed_separable
---
## Statement

A space of [countable tightness](../properties/countable-tightness.md)
is [sequential](../properties/sequential.md) if all its closed
[separable](../properties/separable.md) subspaces are sequential.

## Proof

Let $A$ be sequentially closed and $x\in\overline A$. Take a countable
$B\subseteq A$ with $x\in\overline B$. Then $C=\overline B$ is
closed and separable. The set $A\cap C$ is sequentially closed in $C$,
hence closed there. It contains $B$, so it contains $x$. $\blacksquare$
