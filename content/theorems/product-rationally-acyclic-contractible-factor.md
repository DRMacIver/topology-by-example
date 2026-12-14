---
name: Multiplying by a contractible space preserves and reflects rational acyclicity
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.contractible, ~arg1.rationally-acyclic, result.rationally-acyclic]
  - [~arg2.contractible, ~result.rationally-acyclic, arg1.rationally-acyclic]
  - [~arg1.contractible, ~arg2.rationally-acyclic, result.rationally-acyclic]
  - [~arg1.contractible, ~result.rationally-acyclic, arg2.rationally-acyclic]
status: lean
lean: TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.CWComplexes.prod_rationallyAcyclic_iff_of_contractible_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [contractible](../properties/contractible.md), then the [product](../operators/product.md) $X \times Y$ is [rationally acyclic](../properties/rationally-acyclic.md) if and only if $X$ is rationally acyclic; symmetrically, if $X$ is contractible, then $X \times Y$ is rationally acyclic if and only if $Y$ is rationally acyclic.

## Proof

When $Y$ is contractible, the projection $X \times Y \to X$ is a homotopy equivalence, inducing isomorphisms on rational singular homology in every degree and preserving path-connectedness. The symmetric statement follows by exchanging factors. $\blacksquare$
