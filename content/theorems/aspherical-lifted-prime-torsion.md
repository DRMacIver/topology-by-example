---
name: Odd-degree torsion from a lifted prime-order subgroup
kind: general
concerns:
  properties: [aspherical, torsion-free-fundamental-group, finite-fundamental-group, torsion-free-homology]
status: lean
lean: TopologyByExample.AveragedCones.torsion_of_lifted_prime
---
## Statement

Let $X$ be [aspherical](../properties/aspherical.md), $x\in X$,
and $\varphi:\pi_1(X,x)\to Q$ a surjection onto a finite group.
Suppose $H\le Q$ has prime order $p$ and admits a homomorphism
$i:H\to\pi_1(X,x)$ with $\varphi(i(t))=t$ for every $t\in H$.
Let $k$ count the left cosets in $Q/H$ fixed under left
multiplication by every element of $H$.

For each positive integer $m$ the group $H_{2km-1}(X;\mathbb Z)$
contains an element of order $p$.

## Proof

Take a product of polygons with $p$ edges each, indexed by
$I=(Q/H)\times\{1,\ldots,m\}$. Choose a representative $s_j$
of the coset at each index $j$. Let $q\in Q$ move factor $j$
to $qj$ by left multiplication on the coset, rotating its polygon
by $s_{qj}^{-1}qs_j\in H$. Here $H$ is cyclic since its order is
prime. The rotations compose by cancellation of the intermediate
representative. Pull the action back by $\varphi$.

The set $J$ of indices fixed by $H$ has size $km$ and is nonempty
by the identity coset. On these factors the rotation is given by
conjugation, hence is faithful. Every other orbit is free since
$p$ is prime. Choose one vertex at one index in each free orbit
and take its translates at the remaining indices of that orbit.
The [polygon criterion](aspherical-polygon-torsion.md) gives a
nonzero class killed by $p$, which therefore has order $p$. $\blacksquare$
