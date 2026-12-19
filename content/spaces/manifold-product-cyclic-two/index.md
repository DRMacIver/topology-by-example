---
name: 'Product $S^2\times M(C)$'
family: manifold-products
hypothesis: [abelian, infinite, free, nontrivial, integral, even]
hypothesis_phrase: '$Y=M(C)$ and $d=2$'
order: 9
witness: {m: TopologyByExample.ManifoldProducts.Model.cyclic, odd: 'false'}
witness_proofs:
  abelian: by decide
  infinite: by decide
  free: by decide
  nontrivial: by decide
  integral: by decide
  even: by decide
example: 'the product $S^2\times M(C)$'
example_name: 'the product $S^2\times M(C)$'
construction: base
forms:
  subject: 'the product $S^2\times M(C)$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Let $C$ be the nine-point order whose order complex is a circle
and an octahedral sphere meeting at vertex $8$. Set $Y=M(C)$.
Take the product $S^2\times Y$ of the
[two-sphere](../sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [infinite](../../families/manifold-products/values/infinite.md)
and [abelian](../../families/manifold-products/values/abelian.md).
It [is torsion-free](../../families/manifold-products/values/free.md).
The [first integral homology is nonzero](../../families/manifold-products/values/nontrivial.md).
The [integral homology is torsion-free](../../families/manifold-products/values/integral.md).

The Euler characteristic [is nonzero](../../families/manifold-products/values/even.md).
The space [admits no H-space structure](../../families/manifold-products/values/no-h.md).
