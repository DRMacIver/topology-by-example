---
name: 'Oscillating cylinder on the prism over $B_3\times D$'
family: perfect-prisms
hypothesis: [three, product, oscillating, single]
order: 15
witness: {odd: 'true', torsion: 'true', o: 'false', hf: 'true'}
witness_proofs:
  three: by decide
  product: by decide
  oscillating: by decide
  single: by decide
example: 'an oscillating cylinder on the prism over $B_3\times D$'
example_name: 'an oscillating cylinder on the prism over $B_3\times D$'
construction: base
forms:
  subject: 'an oscillating cylinder on the prism over $B_3\times D$'
---
## Definition

Let $Y=B_3\times D$ as in the [family definition](../../families/perfect-prisms/index.md).
Here $B_3$ is the union of the two strips meeting in a torus. The factor $D$ is the torus attachment.
In the prism $Y\times [0,1]$, identify a vertex of a cell structure
with the left endpoint of the base of an
[oscillating mapping cylinder](../oscillating-cylinder/index.md).
Use the quotient topology.

## Description

The [Euler characteristic vanishes](../../families/perfect-prisms/values/euler.md).
The [first homology vanishes](../../families/perfect-prisms/values/first.md), but
[second homology contains torsion](../../families/perfect-prisms/values/not-homology.md).
There are [infinitely many homeomorphism orbits](../../families/perfect-prisms/values/not-orbits.md).
Every homeomorphism [has a fixed point](../../families/perfect-prisms/values/hfpp.md), while
[some continuous self-map has none](../../families/perfect-prisms/values/fpp.md).
