---
name: Compact perfectly normal products with a second-countable second factor
kind: transfer
operator: product
clauses:
- [~arg1.compact, ~arg1.t2, ~arg1.perfectly-normal, ~arg2.compact, ~arg2.t2, ~arg2.perfectly-normal, ~arg2.second-countable, result.perfectly-normal]
status: lean
lean: TopologyByExample.perfectlyNormalSpace_prod_of_secondCountable_right
lean_proof: fun _ _ _ _ _ _ _ ↦ TopologyByExample.perfectlyNormalSpace_prod_of_secondCountable_right
---
## Statement

If $X$ and $Y$ are compact Hausdorff
[perfectly normal](../properties/perfectly-normal.md) spaces and $Y$ is second
countable, then $X \times Y$ is perfectly normal.

## Proof

Apply the
[compact perfectly normal product theorem](compact-perfectly-normal-product.md)
to $Y \times X$; interchanging the two coordinates is a homeomorphism from
$Y \times X$ to $X \times Y$, so $X \times Y$ is perfectly normal.
$\blacksquare$
