---
name: 'Product $S^2\times M(C)\times T$'
family: manifold-products
hypothesis: [abelian, infinite, free, nontrivial, has-torsion, even]
hypothesis_phrase: '$Y=M(C)\times T$ and $d=2$'
order: 17
witness: {m: TopologyByExample.ManifoldProducts.Model.cyclicT, odd: 'false'}
witness_proofs:
  abelian: by decide
  infinite: by decide
  free: by decide
  nontrivial: by decide
  has-torsion: by decide
  even: by decide
example: 'the product $S^2\times M(C)\times T$'
example_name: 'the product $S^2\times M(C)\times T$'
construction: base
forms:
  subject: 'the product $S^2\times M(C)\times T$'
---
## Definition

Let $M(P)$ be the [construction from pairs of disjoint faces](../../families/manifold-products/index.md)
for a finite order $P$.
Use the nine-point order $C$ for the wedge of a circle and a
two-sphere. Form $D$ by adjoining two incomparable points below
the nonempty faces of the triangulated projective plane.
With $T=M(D)$, set $Y=M(C)\times T$.
Take the product $S^2\times Y$ of the
[two-sphere](../sphere/index.md) and $Y$ with the product topology.

## Description

The fundamental group is [infinite](../../families/manifold-products/values/infinite.md)
and [abelian](../../families/manifold-products/values/abelian.md).
It [is torsion-free](../../families/manifold-products/values/free.md).
The [first integral homology is nonzero](../../families/manifold-products/values/nontrivial.md).
The [integral homology contains torsion](../../families/manifold-products/values/has-torsion.md).

The Euler characteristic [is nonzero](../../families/manifold-products/values/even.md).
The space [admits no H-space structure](../../families/manifold-products/values/no-h.md).
