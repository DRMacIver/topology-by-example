---
name: Countable dispersion sets in products
kind: transfer
operator: product
clauses:
- - ~arg1.baire
  - ~arg1.t1
  - arg1.has-isolated-point
  - arg2.totally-disconnected
  - ~result.has-countable-dispersion-set
- - arg1.totally-disconnected
  - ~arg2.baire
  - ~arg2.t1
  - arg2.has-isolated-point
  - ~result.has-countable-dispersion-set
- - ~arg1.countable
  - ~arg1.totally-disconnected
  - ~arg2.has-countable-dispersion-set
  - result.has-countable-dispersion-set
- - ~arg1.has-countable-dispersion-set
  - ~arg2.countable
  - ~arg2.totally-disconnected
  - result.has-countable-dispersion-set
conditions:
- arg1.nonempty
- arg2.nonempty
status: lean
lean: TopologyByExample.PolishSpaces.prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td
lean_proof: ⟨fun h1 h2 h3 ↦ by let := h1; let := h2; exact (Classical.em (TopologyByExample.HasIsolatedPoint X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_hasCountableDispersionSet_of_baire_noIsolatedPoint_not_td hX hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; exact (Classical.em (TotallyDisconnectedSpace X)).imp id fun hX ↦ by_contra fun hY ↦ TopologyByExample.PolishSpaces.prod_not_hasCountableDispersionSet_of_not_td_baire_noIsolatedPoint hX hY h3, fun h1 h2 h3 ↦ by let := h1; let := h2; let := h3; exact TopologyByExample.PolishSpaces.prod_hasCountableDispersionSet_of_countable_td_cds, fun h1 h2 h3 ↦ by let := h1; let := h2; let := h3; exact TopologyByExample.PolishSpaces.prod_hasCountableDispersionSet_of_cds_countable_td⟩
---
## Statement

For nonempty $X$ and $Y$, if one factor is a crowded [Baire](../properties/baire.md) [$T_1$](../properties/t1.md) space and the other is not [totally disconnected](../properties/totally-disconnected.md), then $X \times Y$ has no [countable dispersion set](../properties/has-countable-dispersion-set.md). Conversely, if one factor is [countable](../properties/countable.md) and totally disconnected while the other has a countable dispersion set, then $X \times Y$ has a countable dispersion set.

## Proof

A crowded nonempty Baire $T_1$ space is uncountable, so multiplying by a nondegenerate connected subset yields uncountably many pairwise disjoint nondegenerate connected fibres; conversely, taking the product of a countable totally disconnected factor with a countable dispersion set leaves a totally disconnected complement. $\blacksquare$
