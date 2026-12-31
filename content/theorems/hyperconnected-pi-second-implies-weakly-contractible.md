---
name: 'Weak contractibility from category and countable $\pi$-character'
kind: implication
hypotheses: [hyperconnected, second-category, countable-pi-character]
conclusion: weakly-contractible
status: lean
lean: TopologyByExample.PiCategory.weak
lean_proof: >-
  @TopologyByExample.PiCategory.weak X t h1 h3 h2
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) space of
[second category](../properties/second-category.md) with
[countable $\pi$-character](../properties/countable-pi-character.md) is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

Any two points have a [common generisation](hyperconnected-pi-common-generisation.md).
Thus the specialisation preorder is upward directed, which gives
[weak contractibility for all subspaces with nonempty interior](directed-specialisation-neighbourhoods.md).
Apply this to the whole space, which is nonempty by second category.
$\blacksquare$
