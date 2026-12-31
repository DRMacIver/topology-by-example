---
name: 'Pseudometric coordinates for countably many group neighbourhoods'
kind: general
concerns:
  properties: [admits-topological-group-structure, pseudometrizable]
status: lean
lean: TopologyByExample.Alpha.Feathered.coordinates_map
---
## Statement

Let $G$ be a [topological group](../properties/admits-topological-group-structure.md)
and $(U_n)_{n\in\mathbb N}$ a sequence of neighbourhoods of its identity.
Give $\mathbb R^G$ the topology of uniform convergence. There is a
continuous map
$$f:G\longrightarrow (\mathbb R^G)^{\mathbb N}$$
such that for each $x\in G$ and each $n$, some neighbourhood of $f(x)$
has inverse image contained in $U_nx$. The target is
[pseudometrizable](../properties/pseudometrizable.md).

## Proof

Fix $n$. In the right uniformity of $G$ take the entourage
$$E=\{(x,y):yx^{-1}\in U_n\}.$$
Choose symmetric entourages $E_0\subseteq E$ and recursively
$E_{k+1}\circ E_{k+1}\subseteq E_k$. They form a countable base
for a coarser uniformity. By the pseudometrization theorem for
uniformities with countable base, choose a generating pseudometric
$d_n$. Rescale it and truncate at $1$ so that $d_n(x,y)<1$ implies
$(x,y)\in E_0$.

Use $f(x)_n=d_n(x,\cdot)$. This coordinate is continuous for uniform
convergence by the reverse triangle inequality, since the original
topology contains the topology of $d_n$. The open condition
$f(y)_n(x)<1$ holds at $y=x$ and implies $y\in U_nx$ by symmetry
of $d_n$. Finally, the uniform convergence topology is metrized by
the supremum of the pointwise distances truncated at $1$, and the
outer product is countable.
$\blacksquare$
