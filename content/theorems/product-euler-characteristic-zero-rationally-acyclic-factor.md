---
name: Multiplying by a rationally acyclic space preserves and reflects Euler characteristic zero
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.rationally-acyclic, ~arg1.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~arg2.rationally-acyclic, ~result.euler-characteristic-zero, arg1.euler-characteristic-zero]
  - [~arg1.rationally-acyclic, ~arg2.euler-characteristic-zero, result.euler-characteristic-zero]
  - [~arg1.rationally-acyclic, ~result.euler-characteristic-zero, arg2.euler-characteristic-zero]
status: lean
lean: TopologyByExample.AcyclicFactor.prod_eulerCharacteristicZero_iff_of_rationallyAcyclic_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.AcyclicFactor.prod_eulerCharacteristicZero_iff_of_rationallyAcyclic_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.AcyclicFactor.prod_eulerCharacteristicZero_iff_of_rationallyAcyclic_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.AcyclicFactor.prod_eulerCharacteristicZero_iff_of_rationallyAcyclic_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.AcyclicFactor.prod_eulerCharacteristicZero_iff_of_rationallyAcyclic_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [rationally acyclic](../properties/rationally-acyclic.md),
then $X\times Y$ has [Euler characteristic zero](../properties/euler-characteristic-zero.md)
if and only if $X$ does. The same holds with the factors interchanged.

## Proof

The [projection argument](product-of-acyclic-spaces.md) with
$R=\mathbb Q$ identifies the rational homology in every degree.
Thus finite dimensionality of total rational homology agrees on the
two spaces, and when it holds the alternating sums of the Betti
numbers agree. Swapping the factors gives the other assertion. $\blacksquare$
