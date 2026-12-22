---
name: The first homology group has rank one
status: lean
lean: TopologyByExample.Pseudocircle.h1
order: 2
---
## Statement

For each commutative ring $R$ the first singular homology of the
[pseudocircle](../index.md) with coefficients in $R$ is isomorphic
to $R$ as an $R$-module.

## Proof

The open sets $U=\{a_0,b_0,b_1\}$ and $V=\{a_1,b_0,b_1\}$ cover the
space $X$. Each is [contractible](../../../theorems/has-focal-point-implies-contractible.md)
since its lower point has no proper neighbourhood there. Their
intersection is the discrete two-point set $\{b_0,b_1\}$. Thus the
Mayer–Vietoris sequence identifies $H_1(X;R)$ with the kernel of
$$
H_0(U\cap V;R)\longrightarrow H_0(U;R)\oplus H_0(V;R).
$$
Both points of the intersection map into the same path component
in either open set. With the usual choice of signs the map is
$(r,s)\mapsto(r+s,-r-s)$, whose kernel consists of the pairs
$(r,-r)$ for $r\in R$. $\blacksquare$
