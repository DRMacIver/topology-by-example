---
value: true
status: lean
lean: TopologyByExample.TriangleGroups.Marked.homeomorphism_fixed
---
Let $f$ be a homeomorphism of $X$. Lift it to the
[universal cover](results/covering.md). Conjugating the deck
transformations by this lift gives an automorphism of $\Pi$.
Write $K=\ker(\lambda|_H)$ and $J=\ker\lambda'$.
By [normalising the automorphism](results/automorphisms.md)
we can compose the lift with a deck transformation so that
the new lift $L$ satisfies
$$
L((k,j)y)=(\alpha(k),j)L(y)
\qquad(k\in K,\ j\in J)
$$
for an automorphism $\alpha$ of $H$ preserving $\lambda$.

The map $L$ descends to a map $g$ of
$Y=(P\times P')/(K\times J)$ covering $f$. This is a finite
cover of $X$, since $K\times J$ is the kernel of the common
label map $\Pi\to A_{17}$. Thus $Y$ too is a compact CW complex.
Both $K$ and $J$ act freely on their planes since vertex
rotations retain their full orders under the label maps.

Apply the [product formula for Lefschetz numbers](../../theorems/triangle-surface-lefschetz.md)
with the [twisted chain map in the first factor](results/first-trace.md)
and the [identity in the second](results/second-trace.md).
It gives $L(g)=s_K(F)s_J(1)\ne0$. By the Lefschetz fixed-point
theorem $g$ fixes a point of $Y$. Its image in $X$ is fixed
by $f$. $\blacksquare$
