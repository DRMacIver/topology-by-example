---
name: First Betti number for aspherical spaces with partial lifts and Euler characteristic zero
kind: general
concerns:
  properties: [path-connected, aspherical, euler-characteristic-zero]
status: lean
lean: TopologyByExample.LiftedGroups.betti_one
---
## Statement

Suppose $X$ is nonempty, [path connected](../properties/path-connected.md)
and [aspherical](../properties/aspherical.md), and that its fundamental
groups admit [partial lifts through free groups](order-two-partial-lifts.md).
If $X$ has [vanishing Euler characteristic](../properties/euler-characteristic-zero.md),
then $\dim_{\mathbb Q} H_1(X;\mathbb Q)=1$.

## Proof

The [higher homology theorem](partial-lifts-higher-homology.md) gives
$H_n(X;\mathbb Z)=0$ for $n\ge 2$. The same holds over $\mathbb Q$,
since every rational cycle has a positive integer multiple which is
integral. In degree zero the rational homology has dimension one by
nonemptiness and path connectedness. Thus
$$
0=\chi(X)=1-\dim_{\mathbb Q} H_1(X;\mathbb Q).
$$
$\blacksquare$
