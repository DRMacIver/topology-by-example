---
name: 'Product $S^3\times M(H)$'
family: manifold-products
hypothesis: [nonabelian, infinite, free, trivial, integral, odd]
hypothesis_phrase: '$Y=M(H)$ and $d=3$'
order: 6
witness: {m: TopologyByExample.ManifoldProducts.Model.large, odd: 'true'}
witness_proofs:
  nonabelian: by decide
  infinite: by decide
  free: by decide
  trivial: by decide
  integral: by decide
  odd: by decide
example: 'the product $S^3\times M(H)$'
example_name: 'the product $S^3\times M(H)$'
construction: base
forms:
  subject: 'the product $S^3\times M(H)$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Use the $84$-element order $H$ of the
[acyclic complex with Higman fundamental group](../higman-order-complex/index.md).
Set $Y=M(H)$.
Take the product $S^3\times Y$ of the
[three-sphere](../three-sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [infinite](../../families/manifold-products/values/infinite.md)
and [nonabelian](../../families/manifold-products/values/nonabelian.md).
It [is torsion-free](../../families/manifold-products/values/free.md).
The [first integral homology vanishes](../../families/manifold-products/values/trivial.md).
The [integral homology is torsion-free](../../families/manifold-products/values/integral.md).

The Euler characteristic [vanishes](../../families/manifold-products/values/odd.md).
The space admits a [fixed-point-free homeomorphism](../../families/manifold-products/values/hfpp.md).
