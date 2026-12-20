---
name: 'Product $S^2\times M(I)\times T$'
family: manifold-products
hypothesis: [nonabelian, finite, torsion, trivial, has-torsion, even]
hypothesis_phrase: '$Y=M(I)\times T$ and $d=2$'
order: 11
witness: {m: TopologyByExample.ManifoldProducts.Model.smallT, odd: 'false'}
witness_proofs:
  nonabelian: by decide
  finite: by decide
  torsion: by decide
  trivial: by decide
  has-torsion: by decide
  even: by decide
example: 'the product $S^2\times M(I)\times T$'
example_name: 'the product $S^2\times M(I)\times T$'
construction: base
forms:
  subject: 'the product $S^2\times M(I)\times T$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Use the order $I$ of the
[icosahedral complex](../poincare-homology-sphere-minus-open-ball/index.md)
and the order $D$ obtained by adjoining two incomparable points
below all nonempty faces of the triangulated projective plane.
With $T=M(D)$, set $Y=M(I)\times T$.
Take the product $S^2\times Y$ of the
[two-sphere](../sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [finite](../../families/manifold-products/values/finite.md)
and [nonabelian](../../families/manifold-products/values/nonabelian.md).
It [contains a nonidentity element of finite order](../../families/manifold-products/values/torsion.md).
The [first integral homology vanishes](../../families/manifold-products/values/trivial.md).
The [integral homology contains torsion](../../families/manifold-products/values/has-torsion.md).

The Euler characteristic [is nonzero](../../families/manifold-products/values/even.md).
The space [admits no H-space structure](../../families/manifold-products/values/no-h.md).
