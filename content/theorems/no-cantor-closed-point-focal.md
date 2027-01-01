---
name: 'A focal point in nonempty path connected spaces with closed specialisations and no Cantor copy'
kind: implication
hypotheses: [countable-closed-point-separation, compact-point-closures, '~contains-cantor-set', path-connected, '~empty-space-property']
conclusion: has-focal-point
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.focal
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Suppose $X$ contains no [copy of the Cantor set](../properties/contains-cantor-set.md).
If $X$ is [nonempty](../properties/empty-space-property.md) and
[path connected](../properties/path-connected.md), then it has a [focal point](../properties/has-focal-point.md).

## Proof

The space is nonempty, and its only path component is $X$ itself.
Apply the [focal point theorem for path components](no-cantor-closed-point-components.md). $\blacksquare$
