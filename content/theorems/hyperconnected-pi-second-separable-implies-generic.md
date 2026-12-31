---
name: 'A generic point from separability and countable $\pi$-character'
kind: implication
hypotheses: [hyperconnected, second-category, countable-pi-character, separable]
conclusion: has-generic-point
status: lean
lean: TopologyByExample.PiCategory.generic
lean_proof: >-
  @TopologyByExample.PiCategory.generic X t h1 h3 h2 h4
---
## Statement

In a [hyperconnected](../properties/hyperconnected.md) space of
[second category](../properties/second-category.md) with
[countable $\pi$-character](../properties/countable-pi-character.md), [separability](../properties/separable.md)
implies the existence of a [generic point](../properties/has-generic-point.md).

## Proof

A [common generisation](hyperconnected-pi-common-generisation.md) of a countable dense set lies
in every nonempty open set. $\blacksquare$
