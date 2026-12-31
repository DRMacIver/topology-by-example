---
name: Perfectness of the permuted power of the triangle fibre product
kind: general
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.perfect
---
## Statement

Let $\rho\colon\Gamma\to A_{17}$ be the common permutation of
an element of the [triangle fibre product](triangle-fibre-product-perfect.md).
Write $L=\{0,\ldots,16\}$ and $N=\Gamma^L$. Let $\Gamma$ act on $N$
by permuting the coordinates,
$$
(g\cdot n)_i=n_{\rho(g)^{-1}i}.
$$
Then the semidirect product $G=N\rtimes\Gamma$ is perfect.

## Proof

Consider a homomorphism from $G$ to an abelian group.
It vanishes on the copy of $\Gamma$ acting on $N$ and on
each coordinate subgroup of $N$, since $\Gamma$ is
[perfect](triangle-fibre-product-perfect.md). These subgroups
generate $G$, so the homomorphism is trivial. $\blacksquare$
