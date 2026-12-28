---
name: Local additivity of Lefschetz numbers
kind: general
concerns: {properties: [cw-complex, compact, fixed-point-property]}
status: lean
lean: TopologyByExample.Lefschetz.LocalSum.number_eq_add
---
## Statement

Let $a,b,c$ be continuous self-maps of a nonempty
[compact](../properties/compact.md) [CW-complex](../properties/cw-complex.md) $X$.
Suppose that at each point $x$ at least one of the following holds.

- All three maps move $x$.
- The maps $a$ and $b$ agree on a neighbourhood of $x$, and $c$ moves $x$.
- The maps $a$ and $c$ agree on a neighbourhood of $x$, and $b$ moves $x$.

Then $L(a)=L(b)+L(c)$, where the *Lefschetz number* of $f$ is the alternating
trace on rational [singular homology](../glossary/singular-homology.md),
$$
L(f)=\sum_{j\ge 0}(-1)^j\operatorname{tr}
\bigl(f_*\colon H_j(X;\mathbb Q)\to H_j(X;\mathbb Q)\bigr).
$$

## Proof

*Local cancellation.* On rational singular chains set
$D=a_\#-b_\#-c_\#$, where $f_\#$ composes each simplex with $f$.
Each point has an open neighbourhood $U$ such that for a simplex in $U$
every term of its image under $D$ misses $U$. Indeed, a map moving the
point takes some neighbourhood off itself. Where two maps agree their
terms cancel before the supports are considered.

*Finite approximation.* Give $X$ a [compatible metric](cw-complex-compact-implies-metrizable.md).
Its [covering dimension is finite](cw-complex-compact-implies-finite-dimensional.md)
and its [total homology is finitely generated](cw-compact-implies-finitely-generated-homology.md).
Hence its [rational homology is finite-dimensional and vanishes in high degrees](finite-total-rational-homology.md).
Choose $d$ bounding both the covering dimension and the degrees of
nonzero homology. We construct a chain map $P$ from sufficiently small
singular chains into all singular chains, with finite-dimensional image,
inducing the inclusion on homology. Each input simplex and all terms
of its image will lie in a common $U$.

By [local contractibility](cw-complex-implies-locally-contractible.md)
and compactness, for every $\varepsilon>0$ there is a $\delta>0$ such
that each $B(x,\delta)$ contracts in $B(x,\varepsilon)$. Indeed, cover
$X$ by open sets that contract in balls of radius $\varepsilon/2$ and
take a Lebesgue number. Thus reduced cycles in the smaller balls bound
in the larger ones.

Choose a finite open cover of multiplicity at most $d+1$ and sufficiently
small mesh. Its *nerve* has one vertex for each member and a simplex
for each subfamily with nonempty intersection. Label each point by
a member containing a ball of uniform radius $r>0$ about that point.
For singular simplices of diameter less than $r$ the vertex labels
have a common point. Send each simplex to the oriented simplex of
its labels in the nerve, taking repeated labels to zero. This commutes
with boundary, since the two potentially nonzero faces of a tuple with
one repeated label cancel.

Send the nerve back to singular chains by choosing a point of each
member for its vertex and filling the already defined boundary of each
higher simplex. The fillings can be kept arbitrarily close to every
point of the common intersection. For a prescribed output radius
$\varepsilon$, require the faces to lie within the input radius for
a contraction into a ball of radius $\varepsilon/2$ about one such
point. Keep the mesh below $\varepsilon/2$ so that the result is
within $\varepsilon$ of every other such point. Choosing the radii
backwards through $d$ steps leaves a positive mesh bound for the
vertices. This gives $P$ by composition.

The same argument gives a chain homotopy to inclusion through degree $d$.
On a simplex $\sigma$, fill
$\sigma-P\sigma-H\partial\sigma$ to define $H\sigma$. It is a cycle
by the preceding steps, of augmentation zero in degree zero.
Choose the radii backwards for these $d+1$ fillings first, then take
the control radius for $P$ and the diameter bound on input simplices
below all the resulting requirements and a Lebesgue number for the
neighbourhoods $U$. This ensures the claimed support control.
Subdivision and its chain homotopy to the identity preserve the support
of each simplex within its image, so inclusion of the small chains
induces an isomorphism on homology.

*Trace.* Follow $DP$ by enough barycentric subdivisions to return to
the small chains. A single number suffices, since the image is supported
on finitely many simplices. The resulting chain endomorphism $T$ induces
$a_*-b_*-c_*$ and has zero diagonal on the basis of small simplices
by local cancellation. Its image is a finite-dimensional subcomplex.
In each degree the trace on this image equals the sum of the diagonal
entries, as is seen by first restricting to the finite span of the
simplices occurring in the image. On homology the trace of $T_*$ also
equals that of the restriction to the image complex, by cyclicity of
trace applied to the factorisation through that complex. On the finite
complex the alternating chain and homology traces agree, since the
traces on boundaries cancel in adjacent degrees. Thus
$L(a)-L(b)-L(c)=0$. $\blacksquare$

In particular a map without fixed points has Lefschetz number zero,
by taking all three maps equal to it.
