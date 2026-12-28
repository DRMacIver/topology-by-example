---
name: Homology of pseudocircles in small two-point extensions
kind: general
concerns:
  properties: [t1, compact, metrizable]
  operators: [two-open-points]
  spaces: [pseudocircle]
status: lean
lean: TopologyByExample.TwoOpenPoints.corners_injective
---
## Statement

Let $X$ be a [$T_1$](../properties/t1.md) space of size less than the
[compact partition number](compact-partition-number.md).
Fix distinct points $x,y\in X$. Map the
[pseudocircle](../spaces/pseudocircle/index.md) $P$ into
the [extension by two isolated points](../operators/two-open-points.md)
$E_2(X)$ by sending its two lower points to $x,y$ and its two upper
points to the added pair. This map induces an injection on singular
homology in each degree over every commutative ring.

## Proof

Write $i$ for the map and let $i_*v=0$. Take a
[compact metrizable diagram](compact-metrizable-homology-diagram.md)
$u:A\to P$, $j:B\to E_2(X)$ and $r:A\to B$ with $jr=iu$ and
$v=u_*w$, $r_*w=0$.

The closed set $j^{-1}(X)$ is compact and Polish. Its partition into
the fibres over points of $X$ is closed and small enough that
[each component meets just one fibre](small-closed-partitions-of-compact-polish-spaces.md).
By the [clopen separation argument](two-open-points-compact-tests.md)
the fibres over $x,y$ lie on opposite sides of a clopen partition
of $j^{-1}(X)$. Assign the two lower values of $P$ accordingly and
keep the two upper values on the remaining fibres. As in that argument,
this gives a continuous $k:B\to P$ with $k(z)=p$ whenever $j(z)=i(p)$.
Thus $kr=u$ and $v=k_*r_*w=0$. $\blacksquare$
