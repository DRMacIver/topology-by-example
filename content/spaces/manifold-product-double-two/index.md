---
name: 'Product $S^2\times M(W)$'
family: manifold-products
hypothesis: [nonabelian, infinite, torsion, trivial, integral, even]
hypothesis_phrase: '$Y=M(W)$ and $d=2$'
order: 3
witness: {m: TopologyByExample.ManifoldProducts.Model.double, odd: 'false'}
witness_proofs:
  nonabelian: by decide
  infinite: by decide
  torsion: by decide
  trivial: by decide
  integral: by decide
  even: by decide
example: 'the product $S^2\times M(W)$'
example_name: 'the product $S^2\times M(W)$'
construction: base
forms:
  subject: 'the product $S^2\times M(W)$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Identify the two copies of the maximal point $76$ in two copies
of the icosahedral order $I$, keeping the other points from
different copies incomparable. For this
[wedge order](../wedge-two-acyclic-icosahedral-complexes/index.md)
$W$, put $Y=M(W)$.
Take the product $S^2\times Y$ of the
[two-sphere](../sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [infinite](../../families/manifold-products/values/infinite.md)
and [nonabelian](../../families/manifold-products/values/nonabelian.md).
It [contains a nonidentity element of finite order](../../families/manifold-products/values/torsion.md).
The [first integral homology vanishes](../../families/manifold-products/values/trivial.md).
The [integral homology is torsion-free](../../families/manifold-products/values/integral.md).

The Euler characteristic [is nonzero](../../families/manifold-products/values/even.md).
The space [admits no H-space structure](../../families/manifold-products/values/no-h.md).
