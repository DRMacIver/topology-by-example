---
name: A sequential Lindelöf space retains the compact coincidence test
kind: transfer
operator: cocountable-coarsening
clauses:
  - [~arg1.sequential, ~arg1.lindelof, ~arg1.k2-hausdorff, result.k2-hausdorff]
status: lean
lean: TopologyByExample.CocountableAt.kTwoHausdorff_of_lindelof
lean_proof: "fun hs hl hk ↦ by let := hs; let := hl; let := hk; exact (TopologyByExample.CocountableAt.kTwoHausdorff_of_lindelof (p := Classical.choice))"
---
## Statement

The [cocountable coarsening](../operators/cocountable-coarsening.md)
of a [sequential](../properties/sequential.md)
[Lindelöf](../properties/lindelof.md)
[$k_2$-Hausdorff](../properties/k2-hausdorff.md) space is
$k_2$-Hausdorff.

## Proof

The identity back to the original topology has closed inverse
images of countable closed sets. In a Lindelöf space every
closed countably compact set is compact, by taking a countable
subcover first. Apply the [compact coincidence test for injections](countable-closed-test-k2-hausdorff.md)
to the identity. $\blacksquare$
