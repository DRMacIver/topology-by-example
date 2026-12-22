---
name: Free fundamental groups at first Betti number one
kind: general
concerns:
  properties: [path-connected, abelian-fundamental-group]
status: lean
lean: TopologyByExample.cyclic_of_free_of_betti_one
---
## Statement

Let $X$ be [path connected](../properties/path-connected.md), and let
$x\in X$. If $\pi_1(X,x)$ is free and $\dim_{\mathbb Q} H_1(X;\mathbb Q)=1$,
then $\pi_1(X,x)$ is cyclic.

## Proof

Choose a free basis $S$ of $\pi_1(X,x)$. By the degree-one Hurewicz
theorem the group $H_1(X;\mathbb Z)$ is the free abelian group on $S$.
The classes of the basis elements remain linearly independent in
$H_1(X;\mathbb Q)$. Indeed, any rational relation is witnessed by a
rational chain whose boundary is the corresponding linear combination
of integral cycles. Clearing the denominators of both the coefficients
and the chain gives an integral relation.

Since the rational vector space has dimension one, $S$ has at most one
element. Thus the group is cyclic. $\blacksquare$
