---
name: Nontrivial injective path connectedness is preserved by an ultraconnected second factor
kind: transfer
operator: product
clauses:
  - [~arg2.ultraconnected, ~arg1.injectively-path-connected, arg1.totally-path-disconnected, result.injectively-path-connected]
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

If $X$ is [injectively path connected](../properties/injectively-path-connected.md) and
[not totally path disconnected](../properties/totally-path-disconnected.md),
and $Y$ is [ultraconnected](../properties/ultraconnected.md), then $X\times Y$
is injectively path connected.

## Proof

By the [product theorem with an ultraconnected first factor](product-ultraconnected-injectively-path-connected.md),
$Y\times X$ is injectively path connected. Interchanging coordinates is a homeomorphism,
so $X\times Y$ is injectively path connected. $\blacksquare$
