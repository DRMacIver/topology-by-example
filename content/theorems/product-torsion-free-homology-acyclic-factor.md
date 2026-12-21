---
name: Multiplying by an acyclic space preserves and reflects torsion-free homology
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.acyclic, ~arg1.torsion-free-homology, result.torsion-free-homology]
  - [~arg2.acyclic, ~result.torsion-free-homology, arg1.torsion-free-homology]
  - [~arg1.acyclic, ~arg2.torsion-free-homology, result.torsion-free-homology]
  - [~arg1.acyclic, ~result.torsion-free-homology, arg2.torsion-free-homology]
status: lean
lean: TopologyByExample.AcyclicFactor.prod_torsionFreeHomology_iff_of_acyclic_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.AcyclicFactor.prod_torsionFreeHomology_iff_of_acyclic_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.AcyclicFactor.prod_torsionFreeHomology_iff_of_acyclic_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.AcyclicFactor.prod_torsionFreeHomology_iff_of_acyclic_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.AcyclicFactor.prod_torsionFreeHomology_iff_of_acyclic_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [acyclic](../properties/acyclic.md), then $X\times Y$ has
[torsion-free homology](../properties/torsion-free-homology.md)
if and only if $X$ does. The same holds with the factors interchanged.

## Proof

The [projection argument](product-of-acyclic-spaces.md) identifies
the integral homology groups of $X\times Y$ and $X$ in every degree.
An isomorphism of abelian groups preserves the order of each element.
Interchanging the factors is a homeomorphism. $\blacksquare$
