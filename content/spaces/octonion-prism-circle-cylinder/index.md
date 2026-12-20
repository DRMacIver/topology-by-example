---
name: 'Oscillating cylinder on the prism over $S^1\times G_2\times I$'
family: octonion-prisms
hypothesis: [product, oscillating, single]
order: 7
witness: {circle: 'true', o: 'false', hf: 'true'}
witness_proofs:
  product: by decide
  oscillating: by decide
  single: by decide
example: 'an oscillating cylinder on the prism over $S^1\times G_2\times I$'
example_name: 'an oscillating cylinder on the prism over $S^1\times G_2\times I$'
construction: base
forms:
  subject: 'an oscillating cylinder on the prism over $S^1\times G_2\times I$'
---
## Definition

Let $G=S^1\times G_2$ be the product of the
[circle](../circle/index.md) and the
[octonion automorphism group](../octonion-automorphism-group/index.md).
Put $I=[0,1]$ and $Y=G\times I$ as in the
[family definition](../../families/octonion-prisms/index.md).
Identify a vertex of a CW structure on $Y\times I$ with the left
endpoint of the base of an
[oscillating mapping cylinder](../oscillating-cylinder/index.md).
Give the union the quotient topology.

## Description

The space has [infinite cyclic fundamental group](../../families/octonion-prisms/values/fundamental.md).
Its [fifth integral homology contains a class of order two](../../families/octonion-prisms/values/torsion.md).

The gluing point is the
[unique cut point](../../families/octonion-prisms/values/hfpp.md),
so every homeomorphism fixes it. The space admits a
[continuous self-map without fixed points](../../families/octonion-prisms/values/fpp.md).
The cylinder gives [infinitely many homeomorphism orbits](../../families/octonion-prisms/values/not-orbits.md).
