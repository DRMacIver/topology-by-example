---
name: Multiplying by a contractible space preserves and reflects trivial first homology
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.contractible, ~arg1.trivial-first-homology, result.trivial-first-homology]
  - [~arg2.contractible, ~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~arg1.contractible, ~arg2.trivial-first-homology, result.trivial-first-homology]
  - [~arg1.contractible, ~result.trivial-first-homology, arg2.trivial-first-homology]
status: lean
lean: TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_trivialFirstHomology_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [contractible](../properties/contractible.md), then the [product](../operators/product.md) $X \times Y$ has [trivial first homology](../properties/trivial-first-homology.md) if and only if $X$ has trivial first homology; symmetrically when $X$ is contractible.

## Proof

When $Y$ is contractible, the projection $X \times Y \to X$ is a homotopy equivalence, so $H_1(X \times Y; \mathbb{Z}) \cong H_1(X; \mathbb{Z})$. The symmetric statement follows by exchanging factors. $\blacksquare$
