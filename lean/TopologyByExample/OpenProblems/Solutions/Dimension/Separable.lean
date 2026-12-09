/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.SipachevaProduct
public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Transfer

/-!
# A separable zero-dimensional group that is not strongly zero-dimensional

The refined Cantor space `Refined d` of Wage's example is separable: the countable set `d.D` is
dense, since a point of `d.A` is the limit of its attached sequence, which lies in `d.D`, and a
point outside `d.A` keeps its Cantor neighbourhoods, while `d.D` is dense even in the finer graph
topology (`Wage.separableSpace_refined`). The free Boolean group with the linear topology over a
separable space is separable (`LinFreeBoolean.separableSpace`), and every subgroup of the Cantor
group is second countable. So the library's version of Sipacheva's group `G₁ × H`, built over
Wage's spaces, is separable, hence of countable cellularity. It is nonarchimedean, so it has small
inductive dimension `0` (`smallInductiveDimLe_zero_of_nonarchimedean`), and it retracts onto
`C₁ × S₂`, which is not strongly zero-dimensional (`exists_separable_ind_zero_not_szd`).

**No published source recording these facts was found.** Sipacheva's paper does not state that
these groups are separable. Sipacheva's own group, built over the space of Charalambous's
book, has cellularity `2^ω` according to Lipin, Reznichenko and Sipacheva (arXiv:2509.05105,
Section 6): the separability is a property of the variant formalized here, built over Wage's
spaces, in which the points made isolated form the countable set `d.D`. The separability
argument is our own (written by AI agents) from the definitions of Wage's space and of the
linear topology; it is not claimed to be new, may well be known or folklore, and has not been
checked by a human.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878 (v2,
  2025).
* M. Wage, *The dimension of product spaces*, Proc. Natl. Acad. Sci. USA 75 (1978), 4671–4672,
  Example 1.
* A. Lipin, E. Reznichenko, O. Sipacheva, *`R_{ω₁}`-factorizable spaces and groups*,
  arXiv:2509.05105 (2025, preprint), Section 6.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.FreeBoolean
  TopologyByExample.OpenProblems Cardinal

namespace TopologyByExample.Dimension

universe u

/-- **Wage's refined Cantor space is separable**: the countable set `d.D` is dense. -/
theorem Wage.separableSpace_refined (d : Wage.WageData) : SeparableSpace (Wage.Refined d) := by
  refine ⟨⟨Wage.toRefined d '' d.D, d.D_countable.image _, fun x => ?_⟩⟩
  obtain ⟨x, rfl⟩ := (Wage.toRefined d).surjective x
  rw [mem_closure_iff_nhds]
  intro t ht
  rw [Wage.nhds_toRefined, mem_map] at ht
  by_cases hx : x ∈ d.A
  · rw [Wage.nhdsRefined_of_mem hx] at ht
    obtain ⟨m, hm⟩ := Filter.mem_atTop_sets.1 (mem_map.1 (mem_sup.1 ht).2)
    exact ⟨_, hm m le_rfl, d.seq x m, d.seq_mem x hx m, rfl⟩
  · rw [Wage.nhdsRefined_of_notMem hx] at ht
    have ht' : _ ∈ @nhds _ Wage.rho x := _root_.nhds_mono Wage.rho_le ht
    obtain ⟨y, hyt, hyD⟩ := (@mem_closure_iff_nhds _ Wage.rho _ _).1 (d.D_dense x) _ ht'
    exact ⟨_, hyt, y, hyD, rfl⟩

/-- The free Boolean group with the linear topology over a separable space is separable. -/
instance LinFreeBoolean.separableSpace {X : Type u} [TopologicalSpace X] [SeparableSpace X] :
    SeparableSpace (LinFreeBoolean X) :=
  (toLin (X := X)).surjective.denseRange.separableSpace continuous_toLin

/-- A nonarchimedean group has small inductive dimension `0`: every point has arbitrarily small
clopen neighbourhoods, the cosets of open subgroups. -/
theorem smallInductiveDimLe_zero_of_nonarchimedean {G : Type u} [Group G] [TopologicalSpace G]
    [NonarchimedeanGroup G] : SmallInductiveDimLe 0 G := by
  intro x U hU hxU
  have hW : (fun y => x * y) ⁻¹' U ∈ 𝓝 (1 : G) :=
    (hU.preimage (continuous_const.mul continuous_id)).mem_nhds (by simpa using hxU)
  obtain ⟨O, hO⟩ := NonarchimedeanGroup.is_nonarchimedean _ hW
  have hc : Continuous fun y : G => x⁻¹ * y := continuous_const.mul continuous_id
  refine ⟨(fun y => x⁻¹ * y) ⁻¹' O, O.isOpen.preimage hc, by simp, fun y hy => ?_,
    (O.isClopen.preimage hc).frontier_eq⟩
  simpa using hO hy

/-- **A separable, nonarchimedean (so `ind = 0`) Hausdorff group that is not strongly
zero-dimensional**: the library's version of Sipacheva's `G₁ × H` over Wage's spaces. -/
theorem exists_separable_ind_zero_not_szd :
    ∃ (G : Type) (_ : Group G) (_ : TopologicalSpace G), IsTopologicalGroup G ∧ T2Space G ∧
      SeparableSpace G ∧ topCellularity G ≤ ℵ₀ ∧ SmallInductiveDimLe 0 G ∧
      ¬ StronglyZeroDimensional G := by
  obtain ⟨_, _, s, r, hs, hr, hrs⟩ := SipachevaReduction.exists_retraction Wage.sipachevaSpaces_wage
  have := Wage.separableSpace_refined Wage.wageData
  have := nonarchimedeanGroup_subgroup (supportSubgroup Wage.wageS₂)
  have : SeparableSpace (LinFreeBoolean Wage.wageC₁) := inferInstance
  have : SecondCountableTopology (supportSubgroup Wage.wageS₂) :=
    TopologicalSpace.Subtype.secondCountableTopology _
  have : SeparableSpace (supportSubgroup Wage.wageS₂) := inferInstance
  exact ⟨LinFreeBoolean Wage.wageC₁ × supportSubgroup Wage.wageS₂, inferInstance, inferInstance,
    inferInstance, inferInstance, inferInstance, topCellularity_le_aleph0_of_separableSpace _,
    smallInductiveDimLe_zero_of_nonarchimedean,
    not_stronglyZeroDimensional_of_retract Wage.sipachevaSpaces_wage.not_stronglyZeroDimensional
      hs hr hrs⟩

end TopologyByExample.Dimension
