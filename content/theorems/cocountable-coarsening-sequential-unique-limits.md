---
name: Unique limits after cocountable coarsening of a sequential space
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.sequential, ~arg1.unique-sequential-limits, result.unique-sequential-limits]
status: lean
lean: TopologyByExample.CocountableAt.uniqueSequentialLimits_of_sequential
lean_proof: "fun hs hu ↦ by let := hs; let := hu; exact (TopologyByExample.CocountableAt.uniqueSequentialLimits_of_sequential (p := Classical.choice))"
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md)
of a [sequential](../properties/sequential.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md)
also has unique sequential limits.

## Proof

The empty space satisfies the conclusion vacuously. Otherwise any
sequence with two limits in the coarsening would have
[the same limits in the original topology](cocountable-coarsening-sequential-input.md).
Thus the two limits coincide. $\blacksquare$
