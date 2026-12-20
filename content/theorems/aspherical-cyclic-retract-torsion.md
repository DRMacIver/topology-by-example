---
name: Torsion in every positive odd degree from a finite cyclic retract
kind: general
concerns:
  properties: [aspherical, torsion-free-fundamental-group, torsion-free-homology]
status: lean
lean: TopologyByExample.AveragedCones.torsion_of_cyclic_retract
---
## Statement

Let $X$ be [aspherical](../properties/aspherical.md) and let
$G=\pi_1(X,x)$ for $x\in X$. Suppose a cyclic group $H$ of
order $b>1$ is a retract of $G$, so there are homomorphisms
$i:H\to G$ and $r:G\to H$ with $r(i(t))=t$ for every $t\in H$.
Then for each $n\ge 0$ the group $H_{2n+1}(X;\mathbb Z)$
contains a nonzero element killed by $b$.

## Proof

Let $G$ act through $r$ on a product of $n+1$ polygons with
$b$ edges each by rotating every factor and fixing its index.
The action of $H$ through $i$ on each polygon is the faithful
rotation action since $ri$ is the identity. Take all $n+1$
factors in the [polygon criterion](aspherical-polygon-torsion.md).
The resulting degree is $2(n+1)-1=2n+1$. $\blacksquare$
