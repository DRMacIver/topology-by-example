---
name: 'Private sequence extensions of crowded $T_1$ almost P-spaces'
kind: transfer
operator: finite-leaf-extension
clauses:
  - [~arg1.t1, ~arg1.almost-p-space, arg1.has-isolated-point, result.almost-p-space]
status: lean
lean: TopologyByExample.FiniteLeafExtension.almostP_of_crowded
lean_proof: >-
  fun _ h ↦ or_iff_not_imp_left.mpr (TopologyByExample.FiniteLeafExtension.almostP_of_crowded h)
---
## Statement

The [private sequence extension](../operators/finite-leaf-extension.md)
of a [$T_1$](../properties/t1.md)
[almost P-space](../properties/almost-p-space.md) with
[no isolated points](../properties/has-isolated-point.md)
is an almost P-space.

## Proof

Any point of a countable $G_\delta$ set would itself be a
$G_\delta$ point by deleting the countably many other closed singletons.
The almost P property would then make this point isolated, a contradiction.
Apply the [countable $G_\delta$ criterion](finite-leaf-extension-almost-p-criterion.md). $\blacksquare$
