---
name: Self-maps up to homotopy
order: 8
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.selfMap
---
## Statement

For every $m\in M$ and every continuous $f\colon E\to E$, either
$f$ is homotopic to the identity or
$$
f\simeq f s_m p,
$$
where $p$ and $s_m$ are the [projection and section](../index.md).

## Proof

Let $P\colon V\to E$ be the [universal covering](covering.md),
with $V=U\times U^L$. Lift $fP$ to $A\colon V\to V$. For every
$g\in G$, the maps $A g$ and $A$ lift the same map to $E$.
Transitivity on each fibre and uniqueness of lifts give
$A(gv)=\psi(g)A(v)$ for a unique $\psi(g)\in G$. Applying this
twice shows that $\psi$ is an endomorphism. The
[endomorphism theorem](../../../theorems/permuted-power-endomorphisms.md)
gives two cases.

*Inner endomorphism.* If $\psi(g)=hgh^{-1}$, then $h^{-1}A$
is equivariant for the identity homomorphism, as is the identity
on $V$. By [comparison of lifts](../../../theorems/equivariant-lifts-homotopic.md),
$f$ is homotopic to the identity on $E$. The comparison applies
since $E$ is [compact](../compact.md) and
[Hausdorff](../topological-manifold.md) and $V$ is contractible.

*Factorisation through the base group.* Suppose $\psi(a,g)$
depends only on $g$. Choose $u_0\in U$ with $q(u_0)=m$.
A lift of $s_m p$ is
$$
S(u,v)=(u,(u_0)_{i\in L}).
$$
It satisfies $S((a,g)z)=(1,g)S(z)$. Thus $A S$ and $A$ are
equivariant for the same $\psi$, since $\psi(1,g)=\psi(a,g)$.
Comparing these lifts gives $f s_m p\simeq f$. $\blacksquare$
