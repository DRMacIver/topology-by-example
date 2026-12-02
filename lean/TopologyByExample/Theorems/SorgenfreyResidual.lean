/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SorgenfreyMixedInterior

/-!
# Closed residual levels in finite Sorgenfrey powers

Remove from an open set its interiors in the mixed coordinate topologies. For
each fixed positive width, the remaining points whose lower-limit boxes stay
in the open set form a closed set. The proof separates points by the finite
patterns of coordinates equal to a chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyPower

variable {ι : Type*}

/-- Points not interior in any of the mixed coordinate topologies. -/
def residual (U : Set (ι → ℝₗ)) : Set (ι → ℝₗ) := U \ ⋃ i, mixedInterior U i

/-- Residual points admitting a box of a specified width inside the open set. -/
def residualLevel (U : Set (ι → ℝₗ)) (r : ℝₗ) : Set (ι → ℝₗ) :=
  {x | x ∈ residual U ∧ box r x ⊆ U}

/-- Every positive-width residual level is closed. -/
theorem isClosed_residualLevel [Finite ι] (U : Set (ι → ℝₗ)) {r : ℝₗ} (hr : 0 < r) :
    IsClosed (residualLevel U r) := by
  classical
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  let slice (L : Set ι) : Set (ι → ℝₗ) :=
    {y | y ∈ residualLevel U r ∧ ∀ i, y i = x i ↔ i ∈ L}
  have hex (L : Set ι) : ∃ V, IsOpen V ∧ x ∈ V ∧ Disjoint V (slice L) := by
    by_cases hz : (box r x ∩ slice L).Nonempty
    · obtain ⟨z, hzx, hzL⟩ := hz
      let V : Set (ι → ℝₗ) := box r x ∩ ⋂ i, ⋂ (_ : i ∉ L), {y | y i < z i}
      have hVo : IsOpen V := (isOpen_box r x).inter
        (isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun _ ↦
          isOpen_Iio.preimage (continuous_apply i))
      have hxV : x ∈ V := by
        refine ⟨fun _ ↦ ⟨le_rfl, lt_add_of_pos_right _ hr⟩, mem_iInter₂.2 ?_⟩
        intro i hi
        apply lt_of_le_of_ne (hzx i).1
        exact fun he ↦ hi ((hzL.2 i).1 he.symm)
      refine ⟨V, hVo, hxV, disjoint_left.2 ?_⟩
      intro y hyV hyL
      have hyne : y ≠ x := fun he ↦ hx (he ▸ hyL.1)
      obtain ⟨m, hm⟩ := Function.ne_iff.1 hyne
      have hmL : m ∉ L := fun h ↦ hm ((hyL.2 m).2 h)
      have hzy : z ∈ box r y := by
        intro i
        by_cases hi : i ∈ L
        · rw [(hyL.2 i).2 hi, (hzL.2 i).2 hi]
          exact ⟨le_rfl, lt_add_of_pos_right _ hr⟩
        · exact ⟨(mem_iInter₂.1 hyV.2 i hi).le,
            (hzx i).2.trans_le (add_le_add (hyV.1 i).1 le_rfl)⟩
      have hzint := mem_mixedInterior_of_box m hyL.1.2 hzy
        (mem_iInter₂.1 hyV.2 m hmL)
      exact hzL.1.1.2 (mem_iUnion.2 ⟨m, hzint⟩)
    · exact ⟨box r x, isOpen_box r x,
        fun _ ↦ ⟨le_rfl, lt_add_of_pos_right _ hr⟩,
        disjoint_left.2 fun y hy hyL ↦ hz ⟨y, hy, hyL⟩⟩
  choose V hVo hxV hV using hex
  apply Filter.mem_of_superset ((isOpen_iInter_of_finite hVo).mem_nhds (mem_iInter.2 hxV))
  intro y hy hyA
  let L : Set ι := {i | y i = x i}
  exact disjoint_left.1 (hV L) (mem_iInter.1 hy L) ⟨hyA, fun _ ↦ Iff.rfl⟩

/-- Reciprocal-width residual levels cover the entire residual set of an open set. -/
theorem iUnion_residualLevel {U : Set (ι → ℝₗ)} (hU : IsOpen U) :
    (⋃ n : ℕ+, residualLevel U ((n : ℝₗ)⁻¹)) = residual U := by
  apply Subset.antisymm
  · exact iUnion_subset fun _ _ hx ↦ hx.1
  · intro x hx
    obtain ⟨n, hn⟩ := exists_box_subset hU hx.1
    exact mem_iUnion.2 ⟨n, hx, hn⟩

/-- Mixed-coordinate perfectness implies perfectness of the lower-limit product. -/
theorem isGδ_compl_of_mixed_products [Finite ι]
    (hmix : ∀ i : ι, ∀ F : Set (Mixed i), IsClosed F → IsGδ F)
    {U : Set (ι → ℝₗ)} (hU : IsOpen U) : IsGδ Uᶜ := by
  have hstar : IsGδ (⋃ i, mixedInterior U i)ᶜ := by
    rw [compl_iUnion]
    apply IsGδ.iInter
    intro i
    change IsGδ (mixedEquiv i ⁻¹' interior (mixedEquiv i '' U))ᶜ
    rw [← preimage_compl]
    exact (hmix i _ isOpen_interior.isClosed_compl).preimage (continuous_mixedEquiv i)
  have hres : IsGδ (residual U)ᶜ := by
    rw [← iUnion_residualLevel hU, compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun n ↦
      (isClosed_residualLevel U (inv_pos.2 (Nat.cast_pos.2 n.pos))).isOpen_compl
  have hsub : (⋃ i, mixedInterior U i) ⊆ U := iUnion_subset (mixedInterior_subset U)
  have he : U = (⋃ i, mixedInterior U i) ∪ residual U := by
    ext x
    constructor
    · intro hx
      by_cases hs : x ∈ ⋃ i, mixedInterior U i
      · exact Or.inl hs
      · exact Or.inr ⟨hx, hs⟩
    · rintro (hx | hx)
      · exact hsub hx
      · exact hx.1
  rw [he, compl_union]
  exact hstar.inter hres

end TopologyByExample.SorgenfreyPower
