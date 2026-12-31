---
name: 'Local simple connectedness from category and countable $\pi$-character'
kind: implication
hypotheses: [hyperconnected, second-category, countable-pi-character]
conclusion: locally-simply-connected
status: lean
lean: TopologyByExample.PiCategory.localSimple
lean_proof: >-
  @TopologyByExample.PiCategory.localSimple X t h1 h3 h2
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) space of
[second category](../properties/second-category.md) with
[countable $\pi$-character](../properties/countable-pi-character.md) is
[locally simply connected](../properties/locally-simply-connected.md).

## Proof

Any two points have a [common generisation](hyperconnected-pi-common-generisation.md), so
[every subspace with nonempty interior is weakly contractible](directed-specialisation-neighbourhoods.md),
hence [simply connected](weakly-contractible-implies-simply-connected.md).
This applies to every nonempty open set, so the simply connected open
sets form a basis. $\blacksquare$
