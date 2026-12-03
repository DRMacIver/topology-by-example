---
name: Compact perfectly normal products with a second-countable first factor
kind: transfer
operator: product
clauses:
- [~arg1.compact, ~arg1.t2, ~arg1.perfectly-normal, ~arg2.compact, ~arg2.t2, ~arg2.perfectly-normal, ~arg1.second-countable, result.perfectly-normal]
status: lean
lean: TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
lean_proof: fun _ _ _ _ _ _ _ ↦ TopologyByExample.SuslinCantorCone.perfectlyNormalSpace_prod
---
## Statement

If $X$ and $Y$ are compact Hausdorff
[perfectly normal](../properties/perfectly-normal.md) spaces and $X$ is second
countable, then $X \times Y$ is perfectly normal.

## Proof

Apply the
[compact perfectly normal product theorem](compact-perfectly-normal-product.md).
$\blacksquare$
