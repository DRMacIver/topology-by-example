---
name: A σ-compact subspace mapping onto $\beta\mathbb N$ from a nonclosed cozero set
kind: general
concerns:
  properties: [f-space, k1-space, core-compact, locally-sigma-compact, sigma-compact]
status: lean
lean: TopologyByExample.FSpace.sigmaCompact_surjection_of_not_closed
---
## Statement

Let $X$ be an [F-space](../properties/f-space.md) with a nonclosed
cozero set $C$. Suppose that either

* $X$ is a [$k_1$-space](../properties/k1-space.md), or
* $X$ is [core-compact](../properties/core-compact.md) and
  [locally σ-compact](../properties/locally-sigma-compact.md).

Then a [σ-compact](../properties/sigma-compact.md) subspace of $X$
maps continuously onto
[$\beta\mathbb N$](../spaces/stone-cech-naturals/index.md).

## Proof

In the first case there is a compact subspace $K$ in which $K\cap C$
is not closed. Applying the
[compact test](f-space-cozero-compact-surjection.md) to the inclusion
of $K$ gives a compact subspace mapping onto $\beta\mathbb N$.

In the second case take $x\in\overline C\setminus C$ and a σ-compact
neighbourhood $V$ of $x$. Choose a
[closed subspace $S$ and a continuous map](core-compact-f-space-cozero-neighbourhood-surjection.md)
from $S$ to $\beta\mathbb N$ attaining every value on $S\cap V$.
Restrict the map to $S\cap V$, which is σ-compact because intersecting
each compact piece of $V$ with $S$ leaves it compact. $\blacksquare$
