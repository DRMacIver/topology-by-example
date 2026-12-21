---
name: Multiplying by an acyclic space preserves and reflects finitely generated homology
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.acyclic, ~arg1.finitely-generated-homology, result.finitely-generated-homology]
  - [~arg2.acyclic, ~result.finitely-generated-homology, arg1.finitely-generated-homology]
  - [~arg1.acyclic, ~arg2.finitely-generated-homology, result.finitely-generated-homology]
  - [~arg1.acyclic, ~result.finitely-generated-homology, arg2.finitely-generated-homology]
status: lean
lean: TopologyByExample.AcyclicFactor.prod_finitelyGeneratedHomology_iff_of_acyclic_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.AcyclicFactor.prod_finitelyGeneratedHomology_iff_of_acyclic_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.AcyclicFactor.prod_finitelyGeneratedHomology_iff_of_acyclic_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.AcyclicFactor.prod_finitelyGeneratedHomology_iff_of_acyclic_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.AcyclicFactor.prod_finitelyGeneratedHomology_iff_of_acyclic_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [acyclic](../properties/acyclic.md), then $X\times Y$ has
[finitely generated homology](../properties/finitely-generated-homology.md)
if and only if $X$ does. The same holds with the factors interchanged.

## Proof

The [projection argument](product-of-acyclic-spaces.md) identifies
the integral homology groups of $X\times Y$ and $X$ in every degree.
Both degreewise finite generation and vanishing above a fixed degree
are invariant under these isomorphisms.
Interchanging the factors is a homeomorphism. $\blacksquare$
