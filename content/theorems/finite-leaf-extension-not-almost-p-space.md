---
name: 'Obstructions to the almost P property in a private sequence extension'
kind: transfer
operator: finite-leaf-extension
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countable, ~result.almost-p-space]
  - [~arg1.gdelta-points, ~result.almost-p-space]
  - [~arg1.has-isolated-point, ~result.almost-p-space]
status: lean
lean: TopologyByExample.FiniteLeafExtension.not_almostP_of_countable
lean_proof: >-
  ⟨fun _ ↦ TopologyByExample.FiniteLeafExtension.not_almostP_of_countable,
  TopologyByExample.FiniteLeafExtension.not_almostP_of_gdelta,
  fun _ ↦ TopologyByExample.FiniteLeafExtension.not_almostP_of_isolated⟩
---
## Statement

Let $X$ be nonempty. If $X$ is [countable](../properties/countable.md),
has [$G_\delta$ points](../properties/gdelta-points.md) or has
[an isolated point](../properties/has-isolated-point.md), then the
[private sequence extension](../operators/finite-leaf-extension.md)
of $X$ fails to be an [almost P-space](../properties/almost-p-space.md).

## Proof

In the first case $X$ itself is a nonempty countable $G_\delta$.
In the second case use any singleton, and in the third use an open
singleton. Apply the [countable $G_\delta$ criterion](finite-leaf-extension-almost-p-criterion.md). $\blacksquare$
