---
name: Recognising the product of the circle and the rationals
kind: characterisation
hypotheses: [t2, admits-topological-group-structure, has-countable-dispersion-set, ~finite-fundamental-group, first-countable, ~open-path-components]
spaces: [circle-times-rationals]
status: lean
lean: TopologyByExample.DispersionCosets.rationals
---
## Statement

Let $G$ be a [first countable](../properties/first-countable.md)
[Hausdorff](../properties/t2.md)
[topological group](../properties/admits-topological-group-structure.md)
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and an [infinite fundamental group at some point](../properties/finite-fundamental-group.md).
If some [path component](../properties/open-path-components.md) is not open,
then $G$ is homeomorphic to
[the product of the circle and the rationals](../spaces/circle-times-rationals/index.md).

## Proof

In the [product classification](dispersion-group-products.md),
every product $S^1\times D$ with $D$ discrete has open path components
$S^1\times\{d\}$. Indeed, the circle is path connected and a path
projects to a single point of $D$. This leaves only $S^1\times\mathbb Q$. $\blacksquare$
