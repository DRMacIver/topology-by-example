---
name: Multiplying by a contractible space preserves and reflects Euler characteristic zero
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.contractible, ~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~arg2.contractible, ~result.euler-characteristic-zero, arg1.euler-characteristic-zero]
  - [~arg1.contractible, ~arg2.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~arg1.contractible, ~result.euler-characteristic-zero, arg2.euler-characteristic-zero]
status: lean
lean: TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_eulerCharacteristicZero_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [contractible](../properties/contractible.md), then the [product](../operators/product.md) $X \times Y$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md) if and only if $X$ has Euler characteristic zero; symmetrically when $X$ is contractible.

## Proof

When $Y$ is contractible, the projection $X \times Y \to X$ is a homotopy equivalence, so the rational Betti numbers of $X \times Y$ and $X$ agree in every degree. The symmetric statement follows by exchanging factors. $\blacksquare$
