---
name: Multiplying by a rationally acyclic space preserves and reflects rational acyclicity
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.rationally-acyclic, ~arg1.rationally-acyclic, result.rationally-acyclic]
  - [~arg2.rationally-acyclic, ~result.rationally-acyclic, arg1.rationally-acyclic]
  - [~arg1.rationally-acyclic, ~result.rationally-acyclic, arg2.rationally-acyclic]
status: lean
lean: TopologyByExample.AcyclicFactor.prod_rationallyAcyclic_iff_of_rationallyAcyclic_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.AcyclicFactor.prod_rationallyAcyclic_iff_of_rationallyAcyclic_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.AcyclicFactor.prod_rationallyAcyclic_iff_of_rationallyAcyclic_right _ _ _ _ hY).mp hXY, fun hX hXY ↦ (@TopologyByExample.AcyclicFactor.prod_rationallyAcyclic_iff_of_rationallyAcyclic_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [rationally acyclic](../properties/rationally-acyclic.md),
then $X\times Y$ is rationally acyclic if and only if $X$ is.
The same holds with the factors interchanged.

## Proof

Apply the [projection argument](product-of-acyclic-spaces.md)
with $R=\mathbb Q$. It identifies the rational homology groups in
every degree. Since $Y$ is path connected, the product is path
connected exactly when $X$ is. Swapping the factors gives the other
assertion. $\blacksquare$
