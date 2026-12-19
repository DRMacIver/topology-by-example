---
name: 'Arc attached to the prism over $S^1\times G_2\times I$'
family: octonion-prisms
hypothesis: [product, plain, single]
order: 6
witness: {circle: 'true', o: 'true', hf: 'true'}
witness_proofs:
  product: by decide
  plain: by decide
  single: by decide
example: 'an arc attached to the prism over $S^1\times G_2\times I$'
example_name: 'an arc attached to the prism over $S^1\times G_2\times I$'
construction: base
forms:
  subject: 'an arc attached to the prism over $S^1\times G_2\times I$'
---
## Definition

Let $G=S^1\times G_2$ be the product of the
[circle](../circle/index.md) and the
[octonion automorphism group](../octonion-automorphism-group/index.md).
Put $I=[0,1]$ and $Y=G\times I$ as in the
[family definition](../../families/octonion-prisms/index.md).
Choose vertices $x,y$ of a CW structure on $Y$ exchanged by a
fixed-point-free homeomorphism of $Y$. Identify one endpoint of
an arc with $(x,0)$ in $Y\times I$ and use the quotient topology.

## Description

The space has [infinite cyclic fundamental group](../../families/octonion-prisms/values/fundamental.md).
Its [fifth integral homology contains a class of order two](../../families/octonion-prisms/values/torsion.md).

The gluing point is
[fixed by every homeomorphism](../../families/octonion-prisms/values/hfpp.md).
There are [finitely many homeomorphism orbits](../../families/octonion-prisms/values/orbits.md).
The space admits a [continuous self-map without fixed points](../../families/octonion-prisms/values/fpp.md).
