---
name: Multiplying by a contractible space preserves and reflects torsion-free homology
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.contractible, ~arg1.torsion-free-homology, result.torsion-free-homology]
  - [~arg2.contractible, ~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~arg1.contractible, ~arg2.torsion-free-homology, result.torsion-free-homology]
  - [~arg1.contractible, ~result.torsion-free-homology, arg2.torsion-free-homology]
status: lean
lean: TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_torsionFreeHomology_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [contractible](../properties/contractible.md), then the [product](../operators/product.md) $X \times Y$ has [torsion-free homology](../properties/torsion-free-homology.md) if and only if $X$ has torsion-free homology; symmetrically when $X$ is contractible.

## Proof

When $Y$ is contractible, the projection $X \times Y \to X$ is a homotopy equivalence, so $H_n(X \times Y; \mathbb{Z}) \cong H_n(X; \mathbb{Z})$ in every degree $n$. The symmetric statement follows by exchanging factors. $\blacksquare$
