---
name: Zero-dimensional subspaces of W-groups with pointwise countable type are H-spaces
kind: implication
hypotheses: [zero-dimensional, embeds-in-w-group, pointwise-countable-type]
conditions: [nonempty]
conclusion: h-space
status: lean
lean: TopologyByExample.Independence.wgroup_hspace
---
## Statement

Every nonempty [zero-dimensional](../properties/zero-dimensional.md)
space of [pointwise countable type](../properties/pointwise-countable-type.md)
that [embeds in a W-group](../properties/embeds-in-w-group.md) admits an
[H-space structure](../properties/h-space.md).

## Proof

Taking the whole space as a nonempty $G_\delta$ gives a
[point with a countable local base](w-group-pointwise-countable-type-countable-character.md).
In a zero-dimensional space
[one such point suffices](zero-dimensional-point-countable-character-h-space.md). $\blacksquare$
