/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.CoordinateAxes
public import TopologyByExample.Theorems.BanachCK.C0Dual

/-!
# Restricting and extending coordinates in c₀

Restriction along an injection is a metric quotient. Pulling back
a continuous functional along this map preserves its norm. This
allows normalized equations on countable coordinate sets to be
used in larger spaces without any change in their bounds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open BanachCK

variable {I J : Type*} [TopologicalSpace I] [DiscreteTopology I]
  [TopologicalSpace J] [DiscreteTopology J]

/-- Restriction to a family of distinct coordinates. -/
def c0Restrict (m : J ↪ I) : C₀(I, ℝ) →L[ℝ] C₀(J, ℝ) :=
  LinearMap.mkContinuous
    { toFun := fun x ↦ C0.ofCofinite (x ∘ m)
        ((C0.tendsto_cofinite x).comp m.injective.tendsto_cofinite)
      map_add' := fun _ _ ↦ rfl
      map_smul' := fun _ _ ↦ rfl }
    1 fun x ↦ by
      rw [one_mul]
      exact (C0.norm_le (norm_nonneg _)).mpr fun _ ↦ C0.norm_apply_le x _

@[simp]
theorem c0Restrict_apply (m : J ↪ I) (x : C₀(I, ℝ)) (j : J) :
    c0Restrict m x j = x (m j) := rfl

theorem norm_c0Restrict_le (m : J ↪ I) (x : C₀(I, ℝ)) : ‖c0Restrict m x‖ ≤ ‖x‖ :=
  (C0.norm_le (norm_nonneg _)).mpr fun _ ↦ C0.norm_apply_le x _

/-- A vector on the restricted coordinates extends without increasing
the norm. -/
theorem exists_c0Restrict_preimage (m : J ↪ I) (x : C₀(J, ℝ)) :
    ∃ y, c0Restrict m y = x ∧ ‖y‖ ≤ ‖x‖ := by
  classical
  let f := extend m x (fun _ ↦ 0)
  have he (j) : f (m j) = x j := m.injective.extend_apply _ _ _
  have hz (i) (hi : i ∉ range m) : f i = 0 := extend_apply' _ _ _ hi
  have ht : Tendsto f cofinite (𝓝 0) := by
    refine C0.tendsto_cofinite_zero_iff_finite.mpr fun ε hp ↦
      ((C0.finite_norm_ge x hp).image m).subset ?_
    intro i hi
    by_cases h : i ∈ range m
    · obtain ⟨j, rfl⟩ := h
      exact ⟨j, by simpa only [mem_ofPred_eq, he] using hi, rfl⟩
    exact (hp.not_ge ((show ε ≤ ‖f i‖ from hi).trans_eq (by rw [hz i h, norm_zero]))).elim
  refine ⟨C0.ofCofinite f ht, ZeroAtInftyContinuousMap.ext he,
    C0.norm_ofCofinite_le ht (norm_nonneg _) fun i ↦ ?_⟩
  by_cases h : i ∈ range m
  · obtain ⟨j, rfl⟩ := h
    rw [he]
    exact C0.norm_apply_le _ _
  rw [hz i h, norm_zero]
  exact norm_nonneg _

/-- Precomposition with restriction is isometric on the dual. -/
@[simp]
theorem norm_comp_c0Restrict (m : J ↪ I) (L : StrongDual ℝ C₀(J, ℝ)) :
    ‖L.comp (c0Restrict m)‖ = ‖L‖ := by
  refine le_antisymm (ContinuousLinearMap.opNorm_le_bound _ (norm_nonneg L) fun y ↦
    (L.le_opNorm _).trans (mul_le_mul_of_nonneg_left (norm_c0Restrict_le _ y)
      (norm_nonneg L))) (L.opNorm_le_bound (norm_nonneg (L.comp (c0Restrict m))) fun x ↦ ?_)
  obtain ⟨y, hy, hn⟩ := exists_c0Restrict_preimage m x
  rw [← hy]
  exact ((L.comp (c0Restrict m)).le_opNorm y).trans
    (mul_le_mul_of_nonneg_left (by rwa [hy]) (norm_nonneg (L.comp (c0Restrict m))))

/-- Coordinate evaluation on a discrete space has norm one. -/
@[simp]
theorem norm_c0_eval (i : I) : ‖C0.eval i‖ = 1 := by
  refine le_antisymm ((C0.eval i).opNorm_le_bound zero_le_one fun x ↦ ?_) ?_
  · rw [one_mul]
    exact C0.norm_apply_le _ _
  · simpa [norm_c0Unit] using (C0.eval i).le_opNorm (c0Unit i)

end TopologyByExample.Banach
