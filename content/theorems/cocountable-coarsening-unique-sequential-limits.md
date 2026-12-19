---
name: Unique sequential limits in a cocountable coarsening
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, result.unique-sequential-limits]
status: lean
lean: TopologyByExample.CocountableAt.uniqueSequentialLimits
lean_proof: "fun hc hm ↦ by let := hc; let := hm; exact (TopologyByExample.CocountableAt.uniqueSequentialLimits (p := Classical.choice))"
---
## Statement

If $X$ is [compact](../properties/compact.md) and
[metrizable](../properties/metrizable.md), its
[cocountable coarsening](../operators/cocountable-coarsening.md)
has [unique sequential limits](../properties/unique-sequential-limits.md).

## Proof

Any two limits of a sequence in $\mathcal{C}(X)$ are
[limits of the same sequence in $X$](cocountable-coarsening-sequences.md).
They coincide since $X$ is Hausdorff. $\blacksquare$
