---
name: A countable power is an F-space iff its factor is strongly connected
kind: transfer
operator: countable-power
clauses:
  - [~result.f-space, arg1.strongly-connected]
status: lean
lean: TopologyByExample.stronglyConnected_of_fSpace_countablePower
---
## Statement

The [countable power](../operators/countable-power.md) $X^{\mathbb N}$ is an
[F-space](../properties/f-space.md) if and only if $X$ is
[strongly connected](../properties/strongly-connected.md).

## Proof

If $X$ is strongly connected, so is [its power](countable-power-strongly-connected.md),
which is therefore [an F-space](strongly-connected-implies-f-space.md).

Otherwise take a continuous $f:X\to\mathbb R$ with $f(a)\ne f(b)$.
Choose disjoint open neighbourhoods $U,V$ of these values respectively.
Form the two [open sets](countable-power-extremally-disconnected.md)
$A_U,A_V$ in $\mathbb R^{\mathbb N}$ by requiring the first visit to
$V$ to be preceded only by entries in $U$ and followed immediately by
an entry in $U$ or $V$, respectively.

Each is a cozero set, witnessed by distance to its complement in a
compatible metric. Pull them back along the continuous map
$(x_i)_i\mapsto(f(x_i))_i$. This gives disjoint cozero sets in
$X^{\mathbb N}$. The constant sequence at $a$ lies in both closures,
since changing one or two consecutive entries to $b$ arbitrarily far
out gives points of the respective sets. Thus the power is not an F-space. $\blacksquare$
