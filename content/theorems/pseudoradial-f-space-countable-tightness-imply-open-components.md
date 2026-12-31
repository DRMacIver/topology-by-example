---
name: Open components in pseudoradial F-spaces of countable tightness
kind: implication
hypotheses: [f-space, pseudoradial, countable-tightness]
conclusion: open-components
status: lean
lean: TopologyByExample.FSpace.openComponents_of_pseudoradial_tight
---
## Statement

Every [pseudoradial](../properties/pseudoradial.md)
[F-space](../properties/f-space.md) of
[countable tightness](../properties/countable-tightness.md) has
[open components](../properties/open-components.md).

## Proof

In a pseudoradial F-space
[cozero sets are closed](pseudoradial-f-space-closed-cozeros.md).
Combining this with countable tightness gives
[open components](closed-cozeros-countable-tightness-open-components.md).
$\blacksquare$
