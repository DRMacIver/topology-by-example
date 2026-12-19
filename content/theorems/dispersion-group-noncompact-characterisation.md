---
name: Recognising the two noncompact products of circles with a countable group
kind: characterisation
hypotheses: [t2, admits-topological-group-structure, has-countable-dispersion-set, ~finite-fundamental-group, ~compact, first-countable]
spaces: [circle-times-naturals, circle-times-rationals]
status: lean
lean: TopologyByExample.DispersionCosets.noncompact
---
## Statement

Let $G$ be a noncompact [first countable](../properties/first-countable.md)
[Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and an [infinite fundamental group at some point](../properties/finite-fundamental-group.md).
Then $G$ is homeomorphic to
[$S^1\times\mathbb N$](../spaces/circle-times-naturals/index.md)
or [$S^1\times\mathbb Q$](../spaces/circle-times-rationals/index.md).

## Proof

The [product classification](dispersion-group-products.md) leaves only
one further possibility, the product of the circle with a nonempty
finite discrete space. Both factors would be compact and so would
[their product](product-compact.md). $\blacksquare$
