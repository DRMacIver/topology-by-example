---
value: true
status: lean
lean: TopologyByExample.TwinCone.finiteDim
---
## Proof

For each finite open cover $(U_i)$ of $F$, refine by basic open sets
restricting the position and finitely many directions. Take a finite
subcover by [compactness](compact.md) and collect the directions used
into a finite set $P\subseteq L$. The continuous map
$$
r(z,u)=\left(z,\sum_{p\in P}u(p)\right)\in\mathbb C^2
$$
records all these directions, since at most one term of the sum
is undetermined by $z$. Thus every fibre lies in some $U_i$.

The sets $\mathbb C^2\setminus r(F\setminus U_i)$ form an open
cover by compactness. Pulling back a shrinking of bounded multiplicity
gives a shrinking of $(U_i)$ with the same bound. The [finite dimension](../../theorems/embeddable-in-euclidean-space-implies-finite-dimensional.md)
of $\mathbb C^2$ therefore gives a uniform bound for $F$.

The [compact product bound](../../theorems/product-compact-finite-dimensional.md)
applies to the cylinder. To shrink an open cover of $K$, shrink its
pullback to the cylinder and use the same complement-of-image construction
with $q$. This covers every point except possibly the tip, since the
other fibres are singletons. Restore one original member containing
the tip, increasing the multiplicity bound by at most one. Finally
$X$ is a [closed subspace](../../theorems/closed-subspace-finite-dimensional.md) of the finite-dimensional compact Hausdorff
product $K\times K$. $\blacksquare$
