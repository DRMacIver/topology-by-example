---
name: Lefschetz numbers for a twist in one of two triangle group factors
kind: general
concerns:
  properties: [cw-complex, compact, aspherical]
status: lean
lean: TopologyByExample.TriangleGroups.Dual.surface_lefschetz
---
## Statement

Take the two infinite triangle groups and their
[augmented complexes of triangles, edges and vertices](triangle-product-homology.md).
Let $K,J$ be finite-index subgroups of their respective even subgroups.
In each subgroup assume the only element conjugate in the full triangle
group to a power of a vertex rotation is the identity.

For an endomorphism $F$ of the first augmented complex inducing the
identity on $\mathbb Z$, suppose
$F(gc)=\alpha(g)F(c)$ for $g\in K$, with $\alpha$ an automorphism
of $K$. Let $s_K(F)$ be the alternating sum, starting in degree zero,
of the traces on integral chains of $K$-orbits. Define $s_J(1)$
likewise for the identity of the second complex.

Suppose $p:U\to X$ covers a compact CW complex by a contractible
space, with $K\times J$ acting by deck transformations freely and
transitively on each fibre. If $f:X\to X$ has a lift $L$ satisfying
$$
L((g,h)u)=(\alpha(g),h)L(u),
$$
then $L(f)=s_K(F)s_J(1)$.

## Proof

Neither subgroup has a nonidentity element fixing a vertex.
An element fixing an edge fixes its endpoints since it preserves
their distinct types, and the action on chambers is free.
All three sets have finitely many orbits by finite index.

Use the total complex of the tensor product of the two chain
complexes, augmented by the product augmentation. Each factor
has an integral contraction to a vertex by exactness and freeness
over $\mathbb Z$. Contracting the factors in succession gives a
contraction of the product. Its cells in bidegree $(i,j)$ are
pairs of cells, with independent actions, so their orbits are
pairs of orbits.

Apply the [free resolution formula](orbit-lefschetz.md) with
$F\otimes 1$. On a pair of orbit representatives the diagonal
coefficient is the coefficient of the first orbit in the image
of its representative. The second orbit is unchanged. Summing
repeats the trace in degree $i$ once per orbit in degree $j$.
The sign $(-1)^{i+j}$ splits into the two individual signs,
giving the product. $\blacksquare$
