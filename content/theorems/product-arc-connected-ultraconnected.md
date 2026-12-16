---
name: Nontrivial arc connectedness is preserved by an ultraconnected second factor
kind: transfer
operator: product
clauses:
  - [~arg2.ultraconnected, ~arg1.arc-connected, arg1.totally-path-disconnected, result.arc-connected]
status: lean
lean: TopologyByExample.injectivelyPathConnectedSpace_prod_ultraconnected_of_not_totallyPathDisconnected
lean_proof: |
  fun _ _ ↦ by
    by_cases h : TopologyByExample.TotallyPathDisconnectedSpace X
    · exact Or.inl h
    · exact Or.inr
        (TopologyByExample.injectivelyPathConnectedSpace_prod_ultraconnected_of_not_totallyPathDisconnected h)
---
## Statement

If $X$ is [arc connected](../properties/arc-connected.md) and
[not totally path disconnected](../properties/totally-path-disconnected.md),
and $Y$ is [ultraconnected](../properties/ultraconnected.md), then $X\times Y$
is arc connected.

## Proof

By the [product theorem with an ultraconnected first factor](product-ultraconnected-arc-connected.md),
$Y\times X$ is arc connected. Interchanging coordinates is a homeomorphism,
so $X\times Y$ is arc connected. $\blacksquare$
