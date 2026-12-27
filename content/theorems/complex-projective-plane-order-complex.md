---
name: An order triangulation of the complex projective plane
kind: general
concerns: {properties: [cw-complex], spaces: [sphere, complex-projective-plane]}
status: lean
lean: TopologyByExample.ProjectiveOrders.complexHomeomorph
---
## Statement

Let $P$ be the order of three successive pairs of incomparable
vertices, with all elements of each pair below all elements of each
later pair. The order of nonempty chains in $P\times P$ up to the
factor swap, ordered by inclusion up to the swap, has order complex
homeomorphic to the
[complex projective plane](../spaces/complex-projective-plane/index.md).

## Proof

The [signed-axis model](signed-order-sphere.md) gives $|P|\cong S^2$.
Identify the sphere with the complex projective line, the one-point
compactification of the complex affine chart. Multiplying binary
linear forms gives a continuous map
$$
([u:v],[x:y])\longmapsto [ux:uy+vx:vy].
$$
The coefficients never vanish simultaneously, and rescaling either
input rescales all three by the same factor.

For $[a:b:c]$ with $a=0$ use the factors $[0:1]$ and $[b:c]$.
Otherwise choose $d$ satisfying $d^2=b^2-4ac$. The factors
$$
[1:(b+d)/(2a)],\qquad [a:(b-d)/2]
$$
give the required form.

Any factor with coefficients $(u,v)$ forces the form to vanish
at $(v,-u)$. In any other factorization one of the two factors
must vanish there as well. Its coefficient vector is proportional
to $(u,v)$. Applying this argument to each factor in both directions
shows that the two unordered pairs agree, including the case of a
double factor. The
[symmetric-square triangulation](order-complex-symmetric-square.md)
therefore applies. $\blacksquare$
