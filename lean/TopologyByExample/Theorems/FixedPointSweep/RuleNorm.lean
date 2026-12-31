/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.RuleOperations
import Mathlib.Data.Set.Finite.Lemmas

/-!
# Maximum norms as finite affine choices

For finitely many coordinates the norm at each point agrees with
one of the absolute coordinate values. In the empty product it is
identically zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Sweep

namespace Rules

variable {X : Type*} [AddCommGroup X] [Module ℝ X] {S : Set X}

theorem evaluate {ι : Type*} {f : X → ι → ℝ} (h : Rules S f) (i : ι) :
    Rules S (fun x ↦ f x i) :=
  (linear univ (LinearMap.proj i : (ι → ℝ) →ₗ[ℝ] ℝ)).after h

theorem sup_norm {ι : Type*} [Fintype ι] {f : X → ι → ℝ} (h : Rules S f) :
    Rules S (fun x ↦ ‖f x‖) := by
  cases isEmpty_or_nonempty ι with
  | inl hι =>
    apply (const S 0).congr
    intro x _
    exact norm_eq_zero.mpr (Subsingleton.elim _ _)
  | inr hι =>
    refine choose_finite (fun i x ↦ |f x i|) (fun i ↦ (h.evaluate i).abs) ?_
    intro x _
    obtain ⟨i, _, hi⟩ := Set.exists_max_image univ (fun i ↦ ‖f x i‖)
      finite_univ univ_nonempty
    refine ⟨i, ?_⟩
    rw [← Real.norm_eq_abs]
    exact le_antisymm ((pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
      (fun j ↦ hi j (mem_univ _))) (norm_le_pi_norm _ _)

end Rules

end TopologyByExample.FixedPointIndex.Sweep
