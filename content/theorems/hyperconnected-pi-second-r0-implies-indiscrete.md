---
name: 'Hyperconnected $R_0$ spaces of second category and countable $\pi$-character are indiscrete'
kind: implication
hypotheses: [hyperconnected, second-category, countable-pi-character, r0]
conclusion: indiscrete
status: lean
lean: TopologyByExample.PiCategory.indiscrete
lean_proof: >-
  @TopologyByExample.PiCategory.indiscrete X t h1 h3 h2 h4
---
## Statement

In a [hyperconnected](../properties/hyperconnected.md) space of
[second category](../properties/second-category.md) with
[countable $\pi$-character](../properties/countable-pi-character.md), the [$R_0$](../properties/r0.md) axiom
forces the [indiscrete topology](../properties/indiscrete.md).

## Proof

Any two points have a [common generisation](hyperconnected-pi-common-generisation.md).
In an $R_0$ space each of the two points is topologically
indistinguishable from their common generisation, hence from the other.
$\blacksquare$
