/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.MaxNorm
public import TopologyByExample.Theorems.Banach.Sequence.Convergence
public import TopologyByExample.Theorems.BanachCK.Miljutin

/-!
# Coordinate axes on real sequence spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach

open scoped lp ENNReal ZeroAtInfty
open BanachCK

variable {ι κ : Type*} {p : ℝ≥0∞} [Fact (1 ≤ p)]

/-- The canonical axes of real ℓᵖ at any normed exponent. -/
def lpAxes (ι : Type*) (p : ℝ≥0∞) [Fact (1 ≤ p)] : Axes ℓ^p(ι, ℝ) ι := by
  classical
  have hp : 0 < p := zero_lt_one.trans_le (Fact.out : 1 ≤ p)
  refine
    { coord := lp.evalₗ (𝕜 := ℝ) (fun _ : ι ↦ ℝ) p
      unit := fun i ↦ lp.single p i 1
      bound := fun i x ↦ (Real.norm_eq_abs _).symm.trans_le (lp.norm_apply_le_norm hp.ne' x i)
      norm_unit := fun i ↦ (lp.norm_single hp i _).trans norm_one
      self := fun i ↦ lp.single_apply_self p i _
      other := fun {_ j} h ↦ lp.single_apply_ne p j _ h
      separates := fun h ↦ lp.ext (funext h) }

theorem maxNorm_lp : (lpAxes ι ∞).MaxNorm :=
  fun x hx ↦ lp.norm_le_of_forall_le zero_le_one fun i ↦
    (Real.norm_eq_abs (x i)).trans_le (hx i)

/-- Every surjective linear isometry of real bounded families is a signed permutation. -/
theorem signedPermutation_lp_top (T : ℓ^∞(ι, ℝ) ≃ₗᵢ[ℝ] ℓ^∞(κ, ℝ)) :
    (lpAxes ι ∞).SignedPermutation (lpAxes κ ∞) T :=
  maxNorm_lp.signedPermutation maxNorm_lp T

variable [TopologicalSpace ι] [DiscreteTopology ι] [TopologicalSpace κ] [DiscreteTopology κ]

/-- A coordinate vector in c₀. -/
def c0Unit (i : ι) : C₀(ι, ℝ) := by
  classical
  refine C0.ofCofinite (fun j ↦ if j = i then 1 else 0) (tendsto_const_nhds.congr' ?_)
  filter_upwards [eventually_cofinite_ne i] with j hj
  exact (ite_eq_right hj).symm

@[simp]
theorem c0Unit_self (i : ι) : c0Unit i i = 1 := by
  classical
  exact ite_eq_left rfl

theorem c0Unit_other {j i : ι} (h : j ≠ i) : c0Unit i j = 0 := by
  classical
  exact ite_eq_right h

theorem norm_c0Unit (i : ι) : ‖c0Unit i‖ = 1 := by
  refine le_antisymm ((C0.norm_le zero_le_one).mpr fun j ↦ ?_) ?_
  · by_cases h : j = i
    · simp [h]
    · simp [c0Unit_other h]
  · simpa using C0.norm_apply_le (c0Unit i) i

/-- The canonical axes of real c₀. -/
def c0Axes (ι : Type*) [TopologicalSpace ι] [DiscreteTopology ι] : Axes C₀(ι, ℝ) ι where
  coord i := ⟨⟨fun x ↦ x i, fun _ _ ↦ rfl⟩, fun _ _ ↦ rfl⟩
  unit := c0Unit
  bound i x := (Real.norm_eq_abs (x i)).symm.trans_le (C0.norm_apply_le x i)
  norm_unit := norm_c0Unit
  self := c0Unit_self
  other := c0Unit_other
  separates h := DFunLike.ext _ _ h

theorem maxNorm_c0 : (c0Axes ι).MaxNorm :=
  fun x hx ↦ (C0.norm_le zero_le_one).mpr fun i ↦
    (Real.norm_eq_abs (x i)).trans_le (hx i)

/-- The signed permutation representation of surjective real c₀ isometries. -/
theorem signedPermutation_c0 (T : C₀(ι, ℝ) ≃ₗᵢ[ℝ] C₀(κ, ℝ)) :
    (c0Axes ι).SignedPermutation (c0Axes κ) T :=
  maxNorm_c0.signedPermutation maxNorm_c0 T

end TopologyByExample.Banach
