---
name: A compact neighbourhood in a core-compact space of second category
kind: implication
hypotheses: [core-compact, second-category, submetacompact]
conclusion: ~nowhere-locally-compact
status: lean
lean: TopologyByExample.CoreCompactSpace.not_nowhereLocallyCompact_of_submetacompact
---
## Statement

In any [core-compact](../properties/core-compact.md)
[submetacompact](../properties/submetacompact.md) space of
[second category](../properties/second-category.md), some point
has a compact neighbourhood. Thus the space cannot be
[nowhere locally compact](../properties/nowhere-locally-compact.md).

## Proof

Apply the [compact closure criterion](submetacompact-core-compact-nonmeagre-open.md)
to the whole space. It gives a nonempty open set whose compact
closure is a neighbourhood of each of its points. $\blacksquare$
