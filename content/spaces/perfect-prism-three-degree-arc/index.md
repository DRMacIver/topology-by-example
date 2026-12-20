---
name: 'Arc attached to the prism over $B_3\times D$'
family: perfect-prisms
hypothesis: [three, product, plain, single]
order: 14
witness: {odd: 'true', torsion: 'true', o: 'true', hf: 'true'}
witness_proofs:
  three: by decide
  product: by decide
  plain: by decide
  single: by decide
example: 'an arc attached to the prism over $B_3\times D$'
example_name: 'an arc attached to the prism over $B_3\times D$'
construction: base
forms:
  subject: 'an arc attached to the prism over $B_3\times D$'
---
## Definition

Let $Y=B_3\times D$ as in the [family definition](../../families/perfect-prisms/index.md).
Here $B_3$ is the union of the two strips meeting in a torus. The factor $D$ is the torus attachment.
In the prism $Y\times [0,1]$, identify the point $(x,0)$ with an endpoint
of a separate arc and use the quotient topology. Here $x$ is one of the
two vertices of $Y$ exchanged by the chosen homeomorphism.

## Description

The [Euler characteristic vanishes](../../families/perfect-prisms/values/euler.md).
The [first homology vanishes](../../families/perfect-prisms/values/first.md), but
[second homology contains torsion](../../families/perfect-prisms/values/not-homology.md).
There are [finitely many homeomorphism orbits](../../families/perfect-prisms/values/orbits.md).
Every homeomorphism [has a fixed point](../../families/perfect-prisms/values/hfpp.md), while
[some continuous self-map has none](../../families/perfect-prisms/values/fpp.md).
