/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1173.TotallyMinimal
public import TopologyByExample.OpenProblems.RecentProgress3Part1

/-!
# The plane motion group: totally minimal, metabelian, not precompact

We record, in the vocabulary of the open-problem statements, the three properties of
`PlaneMotion = ℂ ⋊ 𝕋` that make it a counterexample to Question 3.10(b) of Dikranjan and
Megrelishvili (as observed by W. Xi and M. Shlossberg, *C-minimal topological groups*,
arXiv:2010.03208, Remark 3.12 and Example 3.13):

* it is totally minimal (`isTotallyMinimalGroup`, from
  `PlaneMotion.isOpenMap_of_continuous_surjective`);
* it is metabelian (`isMetabelianGroup`): every commutator is a translation, and translations
  commute;
* it is not precompact (`not_isPrecompactGroup`): finitely many translates of the neighbourhood
  `{ g | ‖g.z‖ < 1 }` of `1` have bounded translation parts.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set Function TopologyByExample.OpenProblems

/-- The plane motion group `ℂ ⋊ 𝕋` is totally minimal. -/
theorem isTotallyMinimalGroup : IsTotallyMinimalGroup PlaneMotion :=
  ⟨inferInstance, inferInstance, fun _ _ _ φ hH _ hc hs ↦
    haveI := hH; isOpenMap_of_continuous_surjective φ hc hs⟩

/-- The translations form a subgroup of `PlaneMotion`. -/
def translations : Subgroup PlaneMotion where
  carrier := {g | g.r = 1}
  mul_mem' {a b} ha hb := by simp_all
  one_mem' := rfl
  inv_mem' {a} ha := by simp_all

/-- The plane motion group `ℂ ⋊ 𝕋` is metabelian. -/
theorem isMetabelianGroup : RecentProgress3Part1.IsMetabelianGroup PlaneMotion := by
  have h1 : RecentProgress3Part1.derivedSeriesSet 1 PlaneMotion ⊆ {g | g.r = 1} := by
    change ((Subgroup.closure _ : Subgroup PlaneMotion) : Set PlaneMotion) ⊆ translations
    refine SetLike.coe_subset_coe.2 ((Subgroup.closure_le _).2 ?_)
    rintro _ ⟨a, -, b, -, rfl⟩
    change (a * b * a⁻¹ * b⁻¹).r = 1
    simp only [mul_r, inv_r]
    rw [mul_right_comm a.r, mul_inv_cancel, one_mul, mul_inv_cancel]
  change ((Subgroup.closure _ : Subgroup PlaneMotion) : Set PlaneMotion) = {1}
  refine Subset.antisymm ?_ (singleton_subset_iff.2 (Subgroup.one_mem _))
  have : Subgroup.closure {g : PlaneMotion | ∃ a ∈ RecentProgress3Part1.derivedSeriesSet 1
      PlaneMotion, ∃ b ∈ RecentProgress3Part1.derivedSeriesSet 1 PlaneMotion,
        g = a * b * a⁻¹ * b⁻¹} ≤ ⊥ := by
    refine (Subgroup.closure_le _).2 ?_
    rintro _ ⟨a, ha, b, hb, rfl⟩
    have ha' : a.r = 1 := h1 ha
    have hb' : b.r = 1 := h1 hb
    change a * b * a⁻¹ * b⁻¹ = 1
    ext <;> simp [ha', hb']
  intro x hx
  simpa using this hx

/-- The plane motion group `ℂ ⋊ 𝕋` is solvable. -/
theorem isSolvableGroup : RecentProgress3Part1.IsSolvableGroup PlaneMotion :=
  ⟨2, isMetabelianGroup⟩

/-- The plane motion group `ℂ ⋊ 𝕋` is not precompact. -/
theorem not_isPrecompactGroup : ¬ IsPrecompactGroup PlaneMotion := by
  rintro ⟨-, h⟩
  obtain ⟨F, hF⟩ := h {g | ‖g.z‖ < 1} (isOpen_lt (by fun_prop) continuous_const) (by simp)
  set R : ℝ := ∑ f ∈ F, ‖f.z‖ + 1 with hR
  have hmem : trans (R : ℂ) ∈ ⋃ g ∈ F, (fun x ↦ g * x) '' {g : PlaneMotion | ‖g.z‖ < 1} := by
    rw [hF]
    exact mem_univ _
  simp only [mem_iUnion, mem_image, mem_ofPred_eq] at hmem
  obtain ⟨f, hf, u, hu, hfu⟩ := hmem
  have hz : f.z + (f.r : ℂ) * u.z = R := by
    rw [← trans_z (R : ℂ), ← hfu, mul_z]
  have hRnn : 0 ≤ R := by positivity
  have hle : ‖f.z‖ ≤ ∑ f ∈ F, ‖f.z‖ :=
    Finset.single_le_sum (f := fun f : PlaneMotion ↦ ‖f.z‖) (fun _ _ ↦ norm_nonneg _) hf
  have : R < R := by
    calc R = ‖(R : ℂ)‖ := by rw [Complex.norm_real, Real.norm_of_nonneg hRnn]
      _ = ‖f.z + (f.r : ℂ) * u.z‖ := by rw [hz]
      _ ≤ ‖f.z‖ + ‖(f.r : ℂ) * u.z‖ := norm_add_le _ _
      _ = ‖f.z‖ + ‖u.z‖ := by rw [norm_mul, Circle.norm_coe, one_mul]
      _ < ‖f.z‖ + 1 := by linarith
      _ ≤ R := by linarith
  exact lt_irrefl _ this

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion
