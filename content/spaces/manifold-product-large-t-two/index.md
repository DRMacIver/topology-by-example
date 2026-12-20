---
name: 'Product $S^2\times M(H)\times T$'
family: manifold-products
hypothesis: [nonabelian, infinite, free, trivial, has-torsion, even]
hypothesis_phrase: '$Y=M(H)\times T$ and $d=2$'
order: 15
witness: {m: TopologyByExample.ManifoldProducts.Model.largeT, odd: 'false'}
witness_proofs:
  nonabelian: by decide
  infinite: by decide
  free: by decide
  trivial: by decide
  has-torsion: by decide
  even: by decide
example: 'the product $S^2\times M(H)\times T$'
example_name: 'the product $S^2\times M(H)\times T$'
construction: base
forms:
  subject: 'the product $S^2\times M(H)\times T$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Use the $84$-element order $H$ of the
[complex with Higman fundamental group](../higman-order-complex/index.md).
Let $D$ be the order obtained by adjoining two incomparable points
below all nonempty faces of the triangulated projective plane.
With $T=M(D)$, set $Y=M(H)\times T$.
Take the product $S^2\times Y$ of the
[two-sphere](../sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [infinite](../../families/manifold-products/values/infinite.md)
and [nonabelian](../../families/manifold-products/values/nonabelian.md).
It [is torsion-free](../../families/manifold-products/values/free.md).
The [first integral homology vanishes](../../families/manifold-products/values/trivial.md).
The [integral homology contains torsion](../../families/manifold-products/values/has-torsion.md).

The Euler characteristic [is nonzero](../../families/manifold-products/values/even.md).
The space [admits no H-space structure](../../families/manifold-products/values/no-h.md).
