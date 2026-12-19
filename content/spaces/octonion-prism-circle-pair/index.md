---
name: 'Two oscillating cylinders on the prism over $S^1\times G_2\times I$'
family: octonion-prisms
hypothesis: [product, oscillating, symmetric]
order: 8
witness: {circle: 'true', o: 'false', hf: 'false'}
witness_proofs:
  product: by decide
  oscillating: by decide
  symmetric: by decide
example: 'two oscillating cylinders on the prism over $S^1\times G_2\times I$'
example_name: 'two oscillating cylinders on the prism over $S^1\times G_2\times I$'
construction: base
forms:
  subject: 'two oscillating cylinders on the prism over $S^1\times G_2\times I$'
---
## Definition

Let $G=S^1\times G_2$ be the product of the
[circle](../circle/index.md) and the
[octonion automorphism group](../octonion-automorphism-group/index.md).
Put $I=[0,1]$ and $Y=G\times I$ as in the
[family definition](../../families/octonion-prisms/index.md).
Choose vertices $x,y$ of a CW structure on $Y$ exchanged by a
fixed-point-free homeomorphism of $Y$. Attach two
[oscillating mapping cylinders](../oscillating-cylinder/index.md)
by the left endpoints of their bases to $(x,0)$ and $(y,1)$ in
$Y\times I$, respectively. Use the quotient topology.

## Description

The space has [infinite cyclic fundamental group](../../families/octonion-prisms/values/fundamental.md).
Its [fifth integral homology contains a class of order two](../../families/octonion-prisms/values/torsion.md).

A [fixed-point-free homeomorphism](../../families/octonion-prisms/values/not-hfpp.md)
exchanges the two cylinders. There are
[infinitely many homeomorphism orbits](../../families/octonion-prisms/values/not-orbits.md).
