---
name: 'Product $S^3\times M(C\times I)$'
family: manifold-products
hypothesis: [nonabelian, infinite, torsion, nontrivial, integral, odd]
hypothesis_phrase: '$Y=M(C\times I)$ and $d=3$'
order: 8
witness: {m: TopologyByExample.ManifoldProducts.Model.mixed, odd: 'true'}
witness_proofs:
  nonabelian: by decide
  infinite: by decide
  torsion: by decide
  nontrivial: by decide
  integral: by decide
  odd: by decide
example: 'the product $S^3\times M(C\times I)$'
example_name: 'the product $S^3\times M(C\times I)$'
construction: base
forms:
  subject: 'the product $S^3\times M(C\times I)$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Use the nine-point order $C$ for the wedge of a circle and a
two-sphere and the $77$-point order $I$ for the
[icosahedral complex](../poincare-homology-sphere-minus-open-ball/index.md).
First take the coordinatewise order on $C\times I$, then put
$Y=M(C\times I)$.
Take the product $S^3\times Y$ of the
[three-sphere](../three-sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [infinite](../../families/manifold-products/values/infinite.md)
and [nonabelian](../../families/manifold-products/values/nonabelian.md).
It [contains a nonidentity element of finite order](../../families/manifold-products/values/torsion.md).
The [first integral homology is nonzero](../../families/manifold-products/values/nontrivial.md).
The [integral homology is torsion-free](../../families/manifold-products/values/integral.md).

The Euler characteristic [vanishes](../../families/manifold-products/values/odd.md).
The space admits a [fixed-point-free homeomorphism](../../families/manifold-products/values/hfpp.md).
