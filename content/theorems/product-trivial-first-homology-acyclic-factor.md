---
name: Multiplying by an acyclic space preserves and reflects trivial first homology
kind: transfer
lean_universe: shared
operator: product
clauses:
  - [~arg2.acyclic, ~arg1.trivial-first-homology, result.trivial-first-homology]
  - [~arg2.acyclic, ~result.trivial-first-homology, arg1.trivial-first-homology]
  - [~arg1.acyclic, ~arg2.trivial-first-homology, result.trivial-first-homology]
  - [~arg1.acyclic, ~result.trivial-first-homology, arg2.trivial-first-homology]
status: lean
lean: TopologyByExample.AcyclicFactor.prod_trivialFirstHomology_iff_of_acyclic_right
lean_proof: "⟨fun hY hX ↦ (@TopologyByExample.AcyclicFactor.prod_trivialFirstHomology_iff_of_acyclic_right _ _ _ _ hY).mpr hX, fun hY hXY ↦ (@TopologyByExample.AcyclicFactor.prod_trivialFirstHomology_iff_of_acyclic_right _ _ _ _ hY).mp hXY, fun hX hY ↦ (@TopologyByExample.AcyclicFactor.prod_trivialFirstHomology_iff_of_acyclic_left _ _ _ _ hX).mpr hY, fun hX hXY ↦ (@TopologyByExample.AcyclicFactor.prod_trivialFirstHomology_iff_of_acyclic_left _ _ _ _ hX).mp hXY⟩"
---
## Statement

If $Y$ is [acyclic](../properties/acyclic.md), then $X\times Y$ has
[trivial first homology](../properties/trivial-first-homology.md)
if and only if $X$ does. The same holds with the factors interchanged.

## Proof

The [projection argument](product-of-acyclic-spaces.md) identifies
the integral homology groups of $X\times Y$ and $X$ in every degree.
In particular, vanishing in degree one is equivalent on the two spaces.
Interchanging the factors is a homeomorphism. $\blacksquare$
