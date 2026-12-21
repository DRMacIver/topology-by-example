---
name: Private extensions of P-spaces and perfectly normal spaces
kind: transfer
operator: private-extension
clauses:
  - [~arg1.p-space, result.cozero-complemented]
  - [~result.cozero-complemented, arg1.basically-disconnected]
  - [~arg1.perfectly-normal, ~arg1.t1, ~result.cozero-complemented, arg1.discrete]
status: lean
lean: TopologyByExample.PrivateExtension.basicallyDisconnected_of_cozero
lean_proof: >-
  ⟨fun h ↦ by let := h; exact TopologyByExample.PrivateExtension.cozero_of_pSpace,
  TopologyByExample.PrivateExtension.basicallyDisconnected_of_cozero,
  fun h k ↦ by let := h; let := k; exact TopologyByExample.PrivateExtension.discrete_of_cozero⟩
---
## Statement

The [private extension](../operators/private-extension.md) of a
[P-space](../properties/p-space.md) is
[cozero complemented](../properties/cozero-complemented.md).
If the private extension of $X$ is cozero complemented,
then $X$ is [basically disconnected](../properties/basically-disconnected.md).
If $X$ is also [perfectly normal](../properties/perfectly-normal.md)
and [$T_1$](../properties/t1.md), then $X$ is discrete.

## Proof

Use the [closed cozero set criterion](private-extension-cozero-criterion.md).
In a P-space every zero set is open since it is a $G_\delta$ set.
Thus all cozero sets are closed. Whenever cozero sets are closed,
their closures are open since cozero sets are open. In the perfectly
normal $T_1$ case each singleton is a zero set and therefore open.
$\blacksquare$
