---
name: 'Two oscillating cylinders on the prism over $B_2\times D$'
family: perfect-prisms
hypothesis: [two, product, oscillating, symmetric]
order: 8
witness: {odd: 'false', torsion: 'true', o: 'false', hf: 'false'}
witness_proofs:
  two: by decide
  product: by decide
  oscillating: by decide
  symmetric: by decide
example: 'two oscillating cylinders on the prism over $B_2\times D$'
example_name: 'two oscillating cylinders on the prism over $B_2\times D$'
construction: base
forms:
  subject: 'two oscillating cylinders on the prism over $B_2\times D$'
---
## Definition

Let $Y=B_2\times D$ as in the [family definition](../../families/perfect-prisms/index.md).
Here $B_2$ is the order complex of the double cylinder of the two
circle maps into the Higman orders. The factor $D$ is the torus attachment.
In the prism $Y\times [0,1]$, attach separate
[oscillating mapping cylinders](../oscillating-cylinder/index.md) at
$(x,0)$ and $(y,1)$ by the left endpoints of their bases, using the
quotient topology. A fixed-point-free homeomorphism of $Y$ exchanges
the vertices $x$ and $y$.

## Description

The [Euler characteristic is two](../../families/perfect-prisms/values/not-euler.md).
The [first homology vanishes](../../families/perfect-prisms/values/first.md), but
[second homology contains torsion](../../families/perfect-prisms/values/not-homology.md).
There are [infinitely many homeomorphism orbits](../../families/perfect-prisms/values/not-orbits.md).
The space admits a [fixed-point-free homeomorphism](../../families/perfect-prisms/values/not-hfpp.md).
