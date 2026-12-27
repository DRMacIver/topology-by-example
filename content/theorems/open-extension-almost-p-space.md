---
name: 'The almost P property is unchanged by open extension'
kind: transfer
operator: open-extension
rule: iff-all
property: almost-p-space
status: lean
lean: TopologyByExample.OpenExtension.almostP_iff
---
## Statement

The [open extension](../operators/open-extension.md) of $X$ is an
[almost P-space](../properties/almost-p-space.md) if and only if $X$
is an almost P-space.

## Proof

Use [open heredity](open-subspace-almost-p-space.md) for the forward
implication. Conversely, a $G_\delta$ set containing the new point is
the whole space because every neighbourhood of that point is the
whole space. Any other nonempty $G_\delta$ set is a nonempty $G_\delta$
subset of the open copy of $X$, so it contains a nonempty open set. $\blacksquare$
