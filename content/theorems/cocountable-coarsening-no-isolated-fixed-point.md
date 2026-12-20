---
name: Fixed points on cocountable coarsenings in the absence of isolated points
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.compact, ~arg1.metrizable, arg1.has-isolated-point, result.fixed-point-property]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.CocountableAt.fixedPoint_of_no_isolated
lean_proof: "fun hc hm ↦ by let := hc; let := hm; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id (TopologyByExample.CocountableAt.fixedPoint_of_no_isolated (p := Classical.choice))"
---
## Statement

If $X$ is a nonempty [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space with
[no isolated points](../properties/has-isolated-point.md),
then its [cocountable coarsening](../operators/cocountable-coarsening.md)
has the [fixed-point property](../properties/fixed-point-property.md).

## Proof

Choose $p$ in the nonempty space $X$. The hypothesis rules out any
isolated point away from $p$. The [coarsening is connected](cocountable-coarsening-connected-isolated.md)
and therefore [has the fixed-point property](cocountable-coarsening-fixed-point-iff-connected.md). $\blacksquare$
