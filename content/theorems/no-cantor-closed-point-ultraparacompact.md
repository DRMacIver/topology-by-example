---
name: 'Disjoint refinements from open path components and closed specialisations'
kind: implication
hypotheses: [countable-closed-point-separation, compact-point-closures, '~contains-cantor-set', open-path-components]
conclusion: ultraparacompact
status: lean
lean: TopologyByExample.CountableClosedPointSeparation.ultraparacompact
---
## Statement

Let $X$ have [compact point closures](../properties/compact-point-closures.md)
and [countable separation at closed points of its Kolmogorov quotient](../properties/countable-closed-point-separation.md).
Suppose $X$ contains no [copy of the Cantor set](../properties/contains-cantor-set.md).
If the [path components are open](../properties/open-path-components.md),
then $X$ is [ultraparacompact](../properties/ultraparacompact.md).

## Proof

Each path component has a [focal point](no-cantor-closed-point-components.md).
Given an open cover, a member containing this point contains the whole
component. The path components themselves form a disjoint open refinement. $\blacksquare$
