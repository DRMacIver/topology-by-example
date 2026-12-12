---
name: The one-point compactification of an almost discrete T₁ space is locally Hausdorff
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.t1, ~arg1.almost-discrete, result.locally-hausdorff]
status: lean
lean: TopologyByExample.LocallyHausdorffSpace.opc
---
## Statement

The one-point compactification of an almost discrete T₁ space is locally Hausdorff.

## Proof

The compactification is T₁. Only the original nonisolated point and the
added point can fail to be isolated. The complements of these two singletons
give an open cover by Hausdorff subspaces. Indeed, of any two distinct
points in either subspace at least one is isolated, and its singleton
and the complement separate them. $\blacksquare$
