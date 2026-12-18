---
name: "Small circles force infinitely generated first homology"
kind: general
concerns: {properties: [dim-at-most-one, finitely-generated-homology, normal, t2], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.infinite_first_homology_of_small_circles
---
## Statement

Suppose $X$ is a nonempty normal Hausdorff space of
[dimension at most one](../properties/dim-at-most-one.md) in which every
nonempty open subset contains a circle. For every nonzero commutative ring
$R$ the $R$-module $H_1(X;R)$ is not finitely generated.

## Proof

Choose pairwise disjoint nonempty open sets $U_i$ for $i\in\mathbb N$.
Each nonempty open set contains two distinct points with disjoint open
neighbourhoods inside it. Use one neighbourhood as $U_i$ and continue
inside the other. Take an embedding $e_i:S^1\to X$ with image in $U_i$.
On its image
use the inverse parametrisation, and on $X\setminus U_i$ take the constant
map with value $1$. These two closed sets are disjoint, so the maps
combine continuously. By [circle extension](circle-extension-dimension-one.md)
we obtain $r_i:X\to S^1$ with $r_i e_i$ the identity and $r_i e_j$
constant for $i\ne j$.

Let $v_j$ be the image of $1\in R\cong H_1(S^1;R)$ under $(e_j)_*$.
The map $(r_i)_*$ sends $v_i$ to $1$ and all other $v_j$ to zero.
Consequently for each $k$ the first $k$ classes span a direct summand
isomorphic to $R^k$. A fixed finite generating set cannot generate
quotients of these arbitrarily large ranks, as is seen by reducing modulo
a maximal ideal of $R$. $\blacksquare$
