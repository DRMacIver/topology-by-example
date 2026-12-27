---
name: Homology of a connected sum away from the attachment dimension
kind: general
concerns: {properties: [compact, topological-manifold, rationally-acyclic]}
status: lean
lean: TopologyByExample.CWConnectedSum.homology_of_ne
---
## Statement

Let $X,Y$ be compact Hausdorff spaces obtained from closed
subspaces $A,B$ respectively by attaching a $d$-cell, $d\ge2$.
Assume $B$ is path connected and $Y$ is connected and locally
homeomorphic to $\mathbb R^d$. Let $F$ be a field with
$H_d(Y;F)\ne0$. The [cylinder construction](cw-connected-sum-decomposition.md)
$C=X\mathbin{\#}Y$ using these characteristic disks satisfies
$$
H_j(C;F)\cong H_j(Y;F)\oplus H_j(X;F)
\qquad(j>0,\ j\ne d).
$$

## Proof

The inclusion of $B$ in $Y$ induces an
[injection in positive degrees](manifold-cell-homology-injective.md).
Over a field, these linear maps have left inverses. Thus the
[homology splitting](connected-sum-split-homology.md) gives
$H_j(B;F)\oplus H_j(X;F)$ for every $j>0$. When $j\ne d$,
the map from the first summand to $H_j(Y;F)$ is also
[surjective](deleting-cell-homology-onto.md). $\blacksquare$
