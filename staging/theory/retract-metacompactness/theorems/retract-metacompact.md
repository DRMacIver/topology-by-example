---
name: Retracts of metacompact spaces are metacompact
kind: general
status: lean
lean: TopologyByExample.metacompactSpace_of_retract
concerns:
  properties: [metacompact]
---
## Statement

Suppose $s:Y\to X$ and $r:X\to Y$ are continuous maps with
$r\circ s=\mathrm{id}_Y$. If $X$ is [metacompact](../properties/metacompact.md),
then $Y$ is metacompact.

## Proof

Given an open cover $\mathcal U$ of $Y$, the sets $r^{-1}(U)$ for
$U\in\mathcal U$ form an open cover of $X$. Let $\mathcal V$ be a point-finite
open refinement of this cover. The sets $s^{-1}(V)$ for $V\in\mathcal V$ are
open and cover $Y$. If $V\subseteq r^{-1}(U)$ then $s^{-1}(V)\subseteq U$,
since $r(s(y))=y$. For each $y\in Y$, only finitely many $V$ contain $s(y)$.
Hence only finitely many of the sets $s^{-1}(V)$ contain $y$. $\blacksquare$
