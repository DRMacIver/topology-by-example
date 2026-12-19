---
name: Fixed points exclude circles in normal Hausdorff spaces of dimension at most one
kind: general
concerns: {properties: [normal, t2, fixed-point-property, dim-at-most-one], spaces: [circle]}
status: lean
lean: TopologyByExample.PolishSpaces.no_circle_of_fpp
---
## Statement

A [normal](../properties/normal.md) [Hausdorff](../properties/t2.md)
space of [dimension at most one](../properties/dim-at-most-one.md)
with the [fixed-point property](../properties/fixed-point-property.md)
contains no [circle](../spaces/circle/index.md).

## Proof

Suppose $e:S^1\to X$ is an embedding. Its image is compact and thus
closed. By [circle extension](circle-extension-dimension-one.md)
the inverse parametrisation extends to a continuous $r:X\to S^1$.
Then $x\mapsto e(-r(x))$ has no fixed point, since applying $r$
to a fixed point equation would give $r(x)=-r(x)$. $\blacksquare$
