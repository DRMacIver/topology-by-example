---
name: 'Product $S^2\times T$'
family: manifold-products
hypothesis: [abelian, finite, free, trivial, has-torsion, even]
hypothesis_phrase: '$Y=T$ and $d=2$'
order: 10
witness: {m: TopologyByExample.ManifoldProducts.Model.simpleT, odd: 'false'}
witness_proofs:
  abelian: by decide
  finite: by decide
  free: by decide
  trivial: by decide
  has-torsion: by decide
  even: by decide
example: 'the product $S^2\times T$'
example_name: 'the product $S^2\times T$'
construction: base
forms:
  subject: 'the product $S^2\times T$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Form $D$ by adjoining two incomparable points below the nonempty
face order of the six-vertex triangulation of the projective plane.
Set $Y=T=M(D)$.
Take the product $S^2\times Y$ of the
[two-sphere](../sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is trivial. It is
[finite](../../families/manifold-products/values/finite.md), so every
element has finite order, and
[torsion-free](../../families/manifold-products/values/free.md), so
only the identity can have finite order.
The [first integral homology vanishes](../../families/manifold-products/values/trivial.md).
The [integral homology contains torsion](../../families/manifold-products/values/has-torsion.md).

The Euler characteristic [is nonzero](../../families/manifold-products/values/even.md).
The space [admits no H-space structure](../../families/manifold-products/values/no-h.md).
