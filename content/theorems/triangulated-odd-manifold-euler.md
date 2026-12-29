---
name: Euler characteristic of a closed triangulated manifold in odd dimension
kind: general
concerns: {properties: [locally-n-euclidean, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.PL.FinitelyTriangulable.eulerCharacteristicZero_of_odd
---
## Statement

A space $X$ with a [finite triangulation](../glossary/simplicial-complex.md)
and [Euclidean charts](../properties/locally-n-euclidean.md) of
a fixed odd dimension $d$ has
[Euler characteristic zero](../properties/euler-characteristic-zero.md).

## Proof

Write $K$ for the triangulation. For each face $p$ let $L_p$ be the
sum of $(-1)^{|C|}$ over all chains $C$ of proper nonempty subfaces
of $p$. Let $U_p$ be the corresponding sum over chains of strict
cofaces. Include the empty chain in both sums.

Consider the link $D_p$ of the vertex $p$ in the barycentric subdivision.
Its faces are exactly the nonempty chains obtained by concatenating a
chain below $p$ with one above it. Thus
$$
L_p U_p=1-\chi(|D_p|),
$$
since a chain with $k>0$ elements gives a simplex of dimension $k-1$.
The alternating simplex count computes the Euler characteristic by the
[relative homology calculation](simplicial-three-manifold-links.md)
for successive attachments of simplices.

The link has the homotopy type of a $(d-1)$-sphere. As in the
[vertex link criterion](simplicial-three-manifold-links.md), choose
truncated open stars $C_i$ of $p$ and concentric chart balls $B_i$
at $p$ with $C_1\subset B_1\subset C_2\subset B_2$. Puncture all four
at $p$. Radial contraction makes the inclusions between the two stars
and between the two balls [homotopy equivalences](../glossary/homotopy-and-retract.md).
Hence the middle inclusion has both a left and a right inverse up to
homotopy. The punctured $C_2$ retracts by deformation onto a copy of
$|D_p|$ at fixed positive radius, and the punctured $B_1$ onto a
$(d-1)$-sphere.

The sphere has one cell in dimension zero and one in the even
dimension $d-1$, giving two vertices when $d=1$. Thus its Euler
characteristic is two.
The integers $L_p,U_p$ therefore have product $-1$, and $L_p=-U_p$.
Grouping the nonempty chains of faces of $K$ first by their greatest
face and then by their least gives
$$
\chi(X)=\sum_p L_p=\sum_p U_p.
$$
These sums are negatives of each other, so both vanish. $\blacksquare$
