---
name: Integral homology one degree below the top
kind: general
concerns: {properties: [cw-complex, compact, topological-manifold, trivial-first-homology, torsion-free-homology]}
status: lean
lean: TopologyByExample.LocalModels.Fundamental.below_top_torsionFree
---
## Statement

Let $X$ be a nonempty path-connected [compact](../properties/compact.md)
Hausdorff space with a [CW structure](../properties/cw-complex.md),
locally homeomorphic to $\mathbb R^d$ for $d\ge2$. Suppose
[$H_1(X;\mathbb Z)=0$](../properties/trivial-first-homology.md).
Then $H_{d-1}(X;\mathbb Z)$ is torsion-free.

## Proof

Write $H_j=H_j(X;\mathbb Z)$. Over every field $F$, the top
homology $H_d(X;F)$ is [nonzero](compact-manifold-trivial-first-homology-top-homology.md)
and [embeds in a line](manifold-top-line-injection.md), so it has
dimension one.

For each prime $p$ and every $j\ge1$ use the coefficient sequence
$$
0\longrightarrow H_j/pH_j
\longrightarrow H_j(X;\mathbb F_p)
\longrightarrow H_{j-1}[p]\longrightarrow 0,
$$
where $G[p]$ consists of the elements killed by $p$. This is the
exact sequence in homology for multiplication by $p$ on the
integral singular chains followed by reduction modulo $p$.
The last arrow lifts a cycle to an integral chain, takes its
boundary and divides by $p$.

In degree $d+1$ the middle term [vanishes](manifold-homology-dimension.md),
so $H_d[p]=0$ for every prime $p$. Thus $H_d$ is torsion-free.
It is [finitely generated](cw-compact-implies-finitely-generated-homology.md)
and has rank one by the calculation over $\mathbb Q$. Hence
$H_d\cong\mathbb Z$.

Now take $j=d$. The term $H_d/pH_d$ already has $p$ elements,
as many as $H_d(X;\mathbb F_p)$. This leaves $H_{d-1}[p]=0$
for every prime $p$. Any nonzero element of finite order would
have a multiple of prime order. $\blacksquare$
