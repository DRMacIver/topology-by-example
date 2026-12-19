---
name: 'Product $S^2\times M(I)$'
family: manifold-products
hypothesis: [nonabelian, finite, torsion, trivial, integral, even]
hypothesis_phrase: '$Y=M(I)$ and $d=2$'
order: 1
witness: {m: TopologyByExample.ManifoldProducts.Model.small, odd: 'false'}
witness_proofs:
  nonabelian: by decide
  finite: by decide
  torsion: by decide
  trivial: by decide
  integral: by decide
  even: by decide
example: 'the product $S^2\times M(I)$'
example_name: 'the product $S^2\times M(I)$'
construction: base
forms:
  subject: 'the product $S^2\times M(I)$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Use the $77$-element order $I$ of the
[acyclic icosahedral complex](../poincare-homology-sphere-minus-open-ball/index.md).
Set $Y=M(I)$.
Take the product $S^2\times Y$ of the
[two-sphere](../sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [finite](../../families/manifold-products/values/finite.md)
and [nonabelian](../../families/manifold-products/values/nonabelian.md).
It [contains a nonidentity element of finite order](../../families/manifold-products/values/torsion.md).
The [first integral homology vanishes](../../families/manifold-products/values/trivial.md).
The [integral homology is torsion-free](../../families/manifold-products/values/integral.md).

The Euler characteristic [is nonzero](../../families/manifold-products/values/even.md).
The space [admits no H-space structure](../../families/manifold-products/values/no-h.md).
