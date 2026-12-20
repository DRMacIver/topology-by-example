---
name: 'Product $S^2\times M(H)$'
family: manifold-products
hypothesis: [nonabelian, infinite, free, trivial, integral, even]
hypothesis_phrase: '$Y=M(H)$ and $d=2$'
order: 5
witness: {m: TopologyByExample.ManifoldProducts.Model.large, odd: 'false'}
witness_proofs:
  nonabelian: by decide
  infinite: by decide
  free: by decide
  trivial: by decide
  integral: by decide
  even: by decide
example: 'the product $S^2\times M(H)$'
example_name: 'the product $S^2\times M(H)$'
construction: base
forms:
  subject: 'the product $S^2\times M(H)$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Use the $84$-element order $H$ of the
[acyclic complex with Higman fundamental group](../higman-order-complex/index.md).
Set $Y=M(H)$.
Take the product $S^2\times Y$ of the
[two-sphere](../sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [infinite](../../families/manifold-products/values/infinite.md)
and [nonabelian](../../families/manifold-products/values/nonabelian.md).
It [is torsion-free](../../families/manifold-products/values/free.md).
The [first integral homology vanishes](../../families/manifold-products/values/trivial.md).
The [integral homology is torsion-free](../../families/manifold-products/values/integral.md).

The Euler characteristic [is nonzero](../../families/manifold-products/values/even.md).
The space [admits no H-space structure](../../families/manifold-products/values/no-h.md).
