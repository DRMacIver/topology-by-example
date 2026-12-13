---
name: The one-point compactification reflects uniqueness of sequential limits
kind: transfer
operator: one-point-compactification
clauses:
  - [~result.unique-sequential-limits, arg1.unique-sequential-limits]
status: lean
lean: TopologyByExample.SinglePointUnique.opc
lean_proof: "fun h ↦ @TopologyByExample.SinglePointUnique.opc X _ h"
---
## Statement

If the [one-point compactification](../operators/one-point-compactification.md) of $X$ has [unique sequential limits](../properties/unique-sequential-limits.md), so does $X$.

## Proof

The inclusion is continuous and injective, so two distinct limits of a sequence in $X$ would give two distinct limits of the same sequence in the compactification. $\blacksquare$
