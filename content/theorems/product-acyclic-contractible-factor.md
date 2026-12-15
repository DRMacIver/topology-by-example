---
name: Multiplying by a contractible space preserves and reflects acyclicity
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.contractible, ~arg1.acyclic, result.acyclic]
  - [~arg2.contractible, ~result.acyclic, arg1.acyclic]
  - [~arg1.contractible, ~arg2.acyclic, result.acyclic]
  - [~arg1.contractible, ~result.acyclic, arg2.acyclic]
status: lean
lean: TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_acyclic_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [contractible](../properties/contractible.md), then the [product](../operators/product.md) $X \times Y$ is [acyclic](../properties/acyclic.md) if and only if $X$ is acyclic; symmetrically, if $X$ is contractible, then $X \times Y$ is acyclic if and only if $Y$ is acyclic.

## Proof

When $Y$ is contractible, the projection $X \times Y \to X$ is a homotopy equivalence, so $X \times Y$ and $X$ have isomorphic singular homology groups in every degree and the same path-connectedness. The symmetric statement follows by exchanging factors. $\blacksquare$
