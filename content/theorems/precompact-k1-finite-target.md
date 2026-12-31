---
name: Compact families of homomorphisms from precompact groups to finite groups
kind: general
concerns:
  properties: [admits-topological-group-structure, k1-space, finite, discrete, anticompact]
status: lean
lean: TopologyByExample.Alpha.CompactDual.anti
---
## Statement

Let $G$ be a [topological group](../glossary/topological-group.md)
which is a [$k_1$-space](../properties/k1-space.md).
Assume $G$ is *precompact*, meaning that finitely many right
translates of each identity neighbourhood cover $G$.
For every finite discrete group $F$, the space of continuous
homomorphisms $G\to F$ with the
[compact-open topology](../glossary/compact-open-topology.md)
is [anticompact](../properties/anticompact.md).

## Proof

Let $A$ be a compact family of such homomorphisms.
Write $N=\bigcap_{f\in A}\ker f$.
For every compact $K\subseteq G$ only finitely many restrictions
$f|_K$ occur among $f\in A$. Indeed, the
[open sets of agreement on $K$](compact-open-finite-agreement.md)
cover $A$ and finitely many suffice.

Thus $K\cap N$ is the trace on $K$ of the intersection of finitely
many open kernels. It is open in $K$. Since $G$ is a $k_1$-space,
$N$ is open in $G$.

Choose finitely many right translates $Ng$ covering $G$.
Each $f\in A$ is constant on each translate, with value $f(g)$.
The target is finite, so only finitely many such maps are possible.
$\blacksquare$
