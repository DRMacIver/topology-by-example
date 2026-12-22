---
name: Unique sequential limits in a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.metrizable, result.unique-sequential-limits]
status: lean
lean: TopologyByExample.CocountableAt.uniqueSequentialLimits
lean_proof: "fun hm ↦ by let := hm; exact (TopologyByExample.CocountableAt.uniqueSequentialLimits (p := Classical.choice))"
---
## Statement

If $X$ is [metrizable](../properties/metrizable.md), its
[cocountable coarsening](../operators/cocountable-coarsening.md)
has [unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

Any two limits of a sequence in $\mathcal{C}(X)$ are
[limits of the same sequence in $X$](cocountable-coarsening-sequences.md).
They coincide since $X$ is Hausdorff. $\blacksquare$
