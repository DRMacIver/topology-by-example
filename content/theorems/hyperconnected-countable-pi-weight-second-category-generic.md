---
name: 'Hyperconnected spaces of second category with countable $\pi$-weight have a generic point'
kind: implication
hypotheses: [hyperconnected, countable-pi-weight, second-category]
conclusion: has-generic-point
status: lean
lean: TopologyByExample.GenericPiBase.generic
---
## Statement

Every [hyperconnected](../properties/hyperconnected.md) space of
[countable $\pi$-weight](../properties/countable-pi-weight.md) that
is of [second category](../properties/second-category.md) has a [generic point](../properties/has-generic-point.md).

## Proof

Every member of a countable $\pi$-base is open and dense.
Its complement is nowhere dense. Since the space is of second
category, these complements do not cover it. A point outside
their union belongs to every member of the $\pi$-base, hence
to every nonempty open set. $\blacksquare$
