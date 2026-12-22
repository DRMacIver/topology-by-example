---
name: 'Two oscillating cylinders on the prism over $B_3$'
family: perfect-prisms
hypothesis: [three, sphere, oscillating, symmetric]
order: 12
witness: {odd: 'true', torsion: 'false', o: 'false', hf: 'false'}
witness_proofs:
  three: by decide
  sphere: by decide
  oscillating: by decide
  symmetric: by decide
example: 'two oscillating cylinders on the prism over $B_3$'
example_name: 'two oscillating cylinders on the prism over $B_3$'
construction: base
forms:
  subject: 'two oscillating cylinders on the prism over $B_3$'
---
## Definition

Let $Y=B_3$ as in the [family definition](../../families/perfect-prisms/index.md).
Here $B_3$ is the union of the two strips meeting in a torus.
In the prism $Y\times [0,1]$, attach separate
[oscillating mapping cylinders](../oscillating-cylinder/index.md) at
$(x,0)$ and $(y,1)$ by the left endpoints of their bases, using the
quotient topology. A fixed-point-free homeomorphism of $Y$ exchanges
the vertices $x$ and $y$.

## Description

The [Euler characteristic vanishes](../../families/perfect-prisms/values/euler.md).
The [integral homology](../../families/perfect-prisms/values/first.md) is that of a three-sphere.
There are [infinitely many homeomorphism orbits](../../families/perfect-prisms/values/not-orbits.md).
The space admits a [fixed-point-free homeomorphism](../../families/perfect-prisms/values/not-hfpp.md).
