---
name: Local behaviour of maps to an interval fan
kind: general
concerns:
  operators: [interval-fan]
  properties: [locally-path-connected, totally-path-disconnected]
status: lean
lean: TopologyByExample.IntervalFan.local_edge
---
## Statement

Let $X$ be [totally path disconnected](../properties/totally-path-disconnected.md)
and $Y$ [locally path connected](../properties/locally-path-connected.md).
Suppose $f$ maps $Y$ continuously to the
[interval fan](../operators/interval-fan.md) $F(X)$. If
$f(y)=(x,t)$ with $t<1$, then $f$ maps some neighbourhood of $y$
into the interval $e_x$.

## Proof

The apex is closed, since it has empty trace on the base and trace
$\{1\}$ on every interval. Off the apex the label map $(z,s)\mapsto z$
is continuous. Indeed, the inverse image of an open $U\subseteq X$
has trace $U$ on the base and trace $[0,1)$ or $\varnothing$ on every
interval.

Take a path connected open neighbourhood of $y$ whose image misses
the apex. Its image under $f$ followed by the label map is path
connected in $X$, hence reduces to $\{x\}$. $\blacksquare$
