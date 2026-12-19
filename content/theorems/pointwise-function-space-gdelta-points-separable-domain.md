---
name: $G_\delta$ points force a separable domain
kind: transfer
operator: pointwise-function-space
clauses:
  - [~arg1.completely-regular, ~result.gdelta-points, arg1.separable, arg2.totally-path-disconnected]
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.separable_or_totallyPathDisconnected
---
## Statement

Let $X$ be [completely regular](../properties/completely-regular.md)
and suppose $Y$ has a [nonconstant path](../properties/totally-path-disconnected.md).
If $C_p(X,Y)$ has [$G_\delta$ points](../properties/gdelta-points.md),
then $X$ is [separable](../properties/separable.md).

## Proof

Choose distinct points $a,b\in Y$ and a path $p$ from $b$ to $a$.
It suffices that the constant map with value $a$ be a $G_\delta$ point.
Write its singleton as a countable intersection of open sets and shrink
each to a basic neighbourhood of that map. The union $D$ of the finite
sets of coordinates used by these neighbourhoods is countable.

Suppose $x\notin\overline D$. By complete regularity there is a continuous
$f:X\to[0,1]$ equal to zero at $x$ and one on $\overline D$. Then
$p\circ f$ takes the value $a$ on $D$, so belongs to every chosen
neighbourhood. This is impossible since it takes the value $b$ at $x$.
Thus $D$ is dense. $\blacksquare$
