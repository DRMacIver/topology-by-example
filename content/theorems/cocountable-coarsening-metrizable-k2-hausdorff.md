---
name: Closed coincidence sets after coarsening a metrizable space
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.metrizable, result.k2-hausdorff]
status: lean
lean: TopologyByExample.CocountableAt.kTwoHausdorff_of_metrizable
lean_proof: "fun hm ↦ by let := hm; exact (TopologyByExample.CocountableAt.kTwoHausdorff_of_metrizable (p := Classical.choice))"
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md)
of every [metrizable](../properties/metrizable.md) space is
[$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

The original space is sequential and Hausdorff. Thus every
coincidence set of continuous maps is closed. Moreover, in a
metrizable space every countably compact subset is sequentially
compact and hence compact. Since the coarsening retains every
countable closed set, apply the [compact coincidence test](countable-closed-test-k2-hausdorff.md)
to the identity back to the original topology. $\blacksquare$
