---
name: Recognising the product of the circle and the discrete natural numbers
kind: characterisation
hypotheses: [t2, admits-topological-group-structure, has-countable-dispersion-set, ~finite-fundamental-group, ~compact, open-path-components]
spaces: [circle-times-naturals]
status: lean
lean: TopologyByExample.DispersionCosets.naturals
---
## Statement

Let $G$ be a noncompact [Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md),
an [infinite fundamental group at some point](../properties/finite-fundamental-group.md)
and [open path components](../properties/open-path-components.md).
Then $G$ is homeomorphic to
[the product of the circle and the discrete natural numbers](../spaces/circle-times-naturals/index.md).

## Proof

Openness of the path components gives a
[product with a countable discrete space](dispersion-group-discrete-product.md).
The discrete factor is infinite, since the
[product of two compact spaces is compact](product-compact.md). $\blacksquare$
