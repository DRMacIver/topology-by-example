---
name: 'Hereditary Hurewicz selection through compactified branches'
kind: general
concerns:
  properties: [alpha-1, alpha-2, hurewicz]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.hereditary_hurewicz_iff
---
## Statement

For $T\subseteq 2^{\mathbb N}$ let $K(T)$ be the compactified
[Ψ-space](../families/psi-spaces/index.md) of its branches. The
following are equivalent.

1. Every subspace of $T$ is [Hurewicz](../properties/hurewicz.md).
2. For every $D\subseteq T$ and every continuous
   $g:D\to 2^{\mathbb N}$ the space $K(g[D])$ has
   [$\alpha_2$](../properties/alpha-2.md).

## Proof

*From subspaces to images.* If all subspaces of $T$ are Hurewicz,
then so are all subspaces of $g[D]$, by applying [preservation under continuous images](hurewicz-continuous-images.md)
to their preimages. Any hereditarily Hurewicz set of paths $Y$
is a [$\lambda'$-set](alpha-branch-lambda.md). Indeed, for any
countable $C$ the set $Y\setminus C$ is Hurewicz, so it lies in
a [$\sigma$-compact set](hurewicz-g-delta-hulls.md) missing $C$.
The [$\lambda'$ criterion](alpha-branch-lambda.md) now gives
condition 2.

*From images to subspaces.* It suffices to test homeomorphisms
onto the image in condition 2. Indeed the
[homeomorphic relabelling test](alpha-branch-relabelling.md)
applied to each $D$ gives condition 1. $\blacksquare$

*The corresponding test for [$\alpha_1$](../properties/alpha-1.md).*
This reduces to $\alpha_1$ on $K(T)$ itself, even allowing Borel
maps on arbitrary subspaces. Necessity follows by taking the
identity. For sufficiency, every Borel map $f:D\to\mathbb N^{\mathbb N}$
extends to a Borel map on $T$. Write the fibres of each coordinate
as traces of Borel sets in $T$. This is possible because such
traces form a $\sigma$-algebra containing all the relative open
sets. Put the complement of their union
into the zeroth set and at each point choose the least index covering
it. Each resulting coordinate is Borel and extends the original one.
Thus [eventual bounds on Borel images](alpha-branch-borel.md) pass
to subspaces, and they pass to Borel images by composition.
