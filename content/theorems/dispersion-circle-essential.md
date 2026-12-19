---
name: A circle in a Hausdorff space with countable dispersion is essential
kind: general
concerns: {properties: [t2, has-countable-dispersion-set, contractible], spaces: [circle]}
status: lean
lean: TopologyByExample.DendriteTheory.not_nullhomotopic_circle_of_cds
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md) and have a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
No embedding of the [circle](../spaces/circle/index.md) in $X$ is
homotopic to a constant map.

## Proof

Suppose a homotopy contracts an embedded circle to a point of $X$.
Its compact image $K$ inherits a countable dispersion set by intersection,
and so has [dimension at most one](sigma-compact-regular-t1-cds-implies-dim-at-most-one.md).
By [circle extension](circle-extension-dimension-one.md), the inverse
parametrisation of the embedded circle extends over $K$. Composing with
this extension would contract the circle in itself, contradicting
$\pi_1(S^1)\cong\mathbb Z$. $\blacksquare$
