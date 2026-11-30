---
name: A space in which every point but one is isolated is scattered
kind: general
status: lean
lean: TopologyByExample.scatteredSpace_of_forall_ne_isOpen_singleton
concerns:
  properties: [scattered]
---
## Statement

Let $X$ be a space and $p \in X$ a point such that $\{x\}$ is open for every
$x \ne p$. Then $X$ is [scattered](../properties/scattered.md).

## Proof

Let $S \subseteq X$ be nonempty. If $S$ contains a point $x \ne p$, the open set
$\{x\}$ meets $S$ in $\{x\}$ alone, so $x$ is isolated in $S$. Otherwise
$S = \{p\}$, and the open set $X$ meets $S$ in $\{p\}$ alone, so $p$ is isolated in
$S$. $\blacksquare$
