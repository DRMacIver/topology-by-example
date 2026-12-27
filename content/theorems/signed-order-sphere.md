---
name: The sphere as an order complex of signed axes
kind: general
concerns: {properties: [cw-complex, compact], spaces: [sphere]}
status: lean
lean: TopologyByExample.McCord.Signed.sphereHomeomorph
---
## Statement

Let $I$ be a finite linearly ordered set. At each $i\in I$ put two
incomparable elements $i^+,i^-$, placing both below both elements
at $j$ whenever $i<j$. The order complex of the resulting order
is homeomorphic to the unit sphere of $\mathbb R^I$.

## Proof

For a point with weights $w$ form the signed coordinates
$x_i=w(i^+)-w(i^-)$. At most one of the two weights is positive
on each axis, so $\sum_i |x_i|=1$. Conversely the positive and
negative parts of any vector satisfying this equation give its
unique weights. Their support is a chain.

Normalize the vector to Euclidean length one. Division by the sum
of the absolute coordinates reverses this normalization on the
unit sphere. The resulting continuous bijection from a compact
order complex to a Hausdorff space is a homeomorphism. $\blacksquare$
