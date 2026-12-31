---
name: Hausdorff-valued functions on a factor of a strongly locally homogeneous product are locally constant when the other factor fails R₁
kind: general
concerns:
  operators: [product]
  properties: [strongly-locally-homogeneous, r1, t2]
status: lean
lean: TopologyByExample.StrongLocalProducts.locallyConstant
---
## Statement

Suppose $X\times Y$ is [strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
and $X$ fails [$R_1$](../properties/r1.md). Then every continuous map
from $Y$ to a [Hausdorff](../properties/t2.md) space is locally constant.

## Proof

Choose points $a,b$ in $X$ with no disjoint neighbourhoods and an open
set $U$ containing $b$ and missing $a$. Fix $y\in Y$. There is an open
neighbourhood $V$ of $(b,y)$ inside $U\times Y$ on which homeomorphisms
fixing the complement act transitively.

Every continuous map $F$ from $X\times Y$ to a Hausdorff space agrees
at $(a,y)$ and $(b,y)$, since these two points have no disjoint
neighbourhoods. Apply this also to $F\circ h$ for a homeomorphism $h$
fixing the complement of $V$. It fixes $(a,y)$, so $F$ is constant on
$V$. In particular, take $F(x,t)=f(t)$ and restrict to $\{b\}\times Y$
to see that $f$ is constant near $y$. $\blacksquare$
