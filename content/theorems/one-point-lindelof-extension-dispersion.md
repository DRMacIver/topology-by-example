---
name: 'A dispersion point in a one-point Lindelöf extension'
kind: transfer
operator: one-point-lindelof-extension
clauses:
  - [~arg1.p-space, ~arg1.t1, ~arg1.totally-disconnected, arg1.has-isolated-point, result.has-dispersion-point]
status: lean
lean: TopologyByExample.LindelofExtension.dispersion
lean_proof: >-
  fun _ _ _ ↦ or_iff_not_imp_left.mpr TopologyByExample.LindelofExtension.dispersion
---
## Statement

Let $X$ be a [totally disconnected](../properties/totally-disconnected.md)
[$T_1$](../properties/t1.md) [P-space](../properties/p-space.md)
without [isolated points](../properties/has-isolated-point.md).
The [one-point Lindelöf extension](../operators/one-point-lindelof-extension.md)
$L(X)$ has a [dispersion point](../properties/has-dispersion-point.md).

## Proof

The extension is [connected](one-point-lindelof-extension-connected.md).
Deleting $\infty$ leaves the original, totally disconnected space $X$. $\blacksquare$
