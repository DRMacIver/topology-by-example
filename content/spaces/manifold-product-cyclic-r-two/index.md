---
name: 'Product $S^2\times M(C)\times R$'
family: manifold-products
hypothesis: [abelian, infinite, torsion, nontrivial, has-torsion, even]
hypothesis_phrase: '$Y=M(C)\times R$ and $d=2$'
order: 18
witness: {m: TopologyByExample.ManifoldProducts.Model.cyclicR, odd: 'false'}
witness_proofs:
  abelian: by decide
  infinite: by decide
  torsion: by decide
  nontrivial: by decide
  has-torsion: by decide
  even: by decide
example: 'the product $S^2\times M(C)\times R$'
example_name: 'the product $S^2\times M(C)\times R$'
construction: base
forms:
  subject: 'the product $S^2\times M(C)\times R$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Use the nine-point order $C$ for the wedge of a circle and a
two-sphere. Let $R$ be the
[real projective plane](../real-projective-plane/index.md)
and put $Y=M(C)\times R$.
Take the product $S^2\times Y$ of the
[two-sphere](../sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [infinite](../../families/manifold-products/values/infinite.md)
and [abelian](../../families/manifold-products/values/abelian.md).
It [contains a nonidentity element of finite order](../../families/manifold-products/values/torsion.md).
The [first integral homology is nonzero](../../families/manifold-products/values/nontrivial.md).
The [integral homology contains torsion](../../families/manifold-products/values/has-torsion.md).

The Euler characteristic [is nonzero](../../families/manifold-products/values/even.md).
The space [admits no H-space structure](../../families/manifold-products/values/no-h.md).
