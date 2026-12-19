---
name: 'Prism over $B_3\times D$'
family: perfect-prisms
hypothesis: [three, product, plain, symmetric]
order: 13
witness: {odd: 'true', torsion: 'true', o: 'true', hf: 'false'}
witness_proofs:
  three: by decide
  product: by decide
  plain: by decide
  symmetric: by decide
example: 'the prism over $B_3\times D$'
example_name: 'the prism over $B_3\times D$'
construction: base
forms:
  subject: 'the prism over $B_3\times D$'
---
## Definition

Let $Y=B_3\times D$ as in the [family definition](../../families/perfect-prisms/index.md).
Here $B_3$ is the union of the two strips meeting in a torus. The factor $D$ is the torus attachment.
Take the product with $I=[0,1]$.

## Description

The [Euler characteristic vanishes](../../families/perfect-prisms/values/euler.md).
The [first homology vanishes](../../families/perfect-prisms/values/first.md), but
[second homology contains torsion](../../families/perfect-prisms/values/not-homology.md).
There are [finitely many homeomorphism orbits](../../families/perfect-prisms/values/orbits.md).
The space admits a [fixed-point-free homeomorphism](../../families/perfect-prisms/values/not-hfpp.md).
