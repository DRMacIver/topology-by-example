---
name: A class of order two in degree five over the letter cover
kind: general
concerns: {properties: [torsion-free-homology, trivial-first-homology]}
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.productClass
---
## Statement

Let $X$ be a [path connected space](../properties/path-connected.md)
with fundamental group isomorphic to the
[letter stabiliser](permuted-power-character.md) $K$.
Write $M$ for the [triangle fibre product four-manifold](../spaces/triangle-fibre-product-manifold/index.md).
The kernel of the first projection
$$
H_5(X\times M;\mathbb Z)\longrightarrow H_5(X;\mathbb Z)
$$
contains an element of order two.

## Proof

The element $t$ detected by the
[sign character](permuted-power-character.md) has nonzero image
in the abelianization of $K$. As it is conjugate to its inverse,
this image has order two. By [degree-one Hurewicz](degree-one-hurewicz.md)
we obtain a class $a\in H_1(X;\mathbb Z)$ of order two.

The [integral homology of $M$](../spaces/triangle-fibre-product-manifold/results/integral-homology.md)
is torsion-free. It is finitely generated in each degree since
$M$ is a compact CW complex, hence free over $\mathbb Z$.
Choose a generator $b$ of the infinite cyclic group
$H_4(M;\mathbb Z)$. The isomorphism taking $b$ to $1$ gives
a [left inverse to crossing with $b$](cross-product-split.md).
Thus $a\times b$ still has order two. Its image under the first
projection [vanishes](cross-product-first-projection.md) since
$b$ has positive degree. $\blacksquare$
