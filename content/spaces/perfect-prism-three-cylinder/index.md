---
name: 'Oscillating cylinder on the prism over $B_3$'
family: perfect-prisms
hypothesis: [three, sphere, oscillating, single]
order: 11
witness: {odd: 'true', torsion: 'false', o: 'false', hf: 'true'}
witness_proofs:
  three: by decide
  sphere: by decide
  oscillating: by decide
  single: by decide
example: 'an oscillating cylinder on the prism over $B_3$'
example_name: 'an oscillating cylinder on the prism over $B_3$'
construction: base
forms:
  subject: 'an oscillating cylinder on the prism over $B_3$'
---
## Definition

Let $Y=B_3$ as in the [family definition](../../families/perfect-prisms/index.md).
Here $B_3$ is the union of the two strips meeting in a torus.
In the prism $Y\times [0,1]$, identify a vertex of a cell structure
with the left endpoint of the base of an
[oscillating mapping cylinder](../oscillating-cylinder/index.md).
Use the quotient topology.

## Description

The [Euler characteristic vanishes](../../families/perfect-prisms/values/euler.md).
The [integral homology](../../families/perfect-prisms/values/first.md) is that of a three-sphere.
There are [infinitely many homeomorphism orbits](../../families/perfect-prisms/values/not-orbits.md).
Every homeomorphism [has a fixed point](../../families/perfect-prisms/values/hfpp.md), while
[some continuous self-map has none](../../families/perfect-prisms/values/fpp.md).
