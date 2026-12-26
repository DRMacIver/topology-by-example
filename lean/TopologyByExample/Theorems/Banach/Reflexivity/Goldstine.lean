/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.DoubleDual
import Mathlib.Analysis.LocallyConvex.WeakDual
import Mathlib.Analysis.LocallyConvex.Separation

/-!
# Goldstine's theorem for real normed spaces

Separate a putative missing point of the weak-star closure by a weak-star continuous
functional. Evaluation at a single dual vector then contradicts the operator norm bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric NormedSpace

namespace TopologyByExample.Banach

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A one-sided bound on the closed unit ball controls the dual norm. -/
theorem dual_norm_le_of_forall_le (f : StrongDual ℝ E) {c : ℝ}
    (h : ∀ x, ‖x‖ ≤ 1 → f x ≤ c) : ‖f‖ ≤ c := by
  have hc : 0 ≤ c := by
    simpa only [map_zero] using h 0 (by rw [norm_zero]; exact zero_le_one)
  refine ContinuousLinearMap.opNorm_le_of_unit_norm hc fun x hx ↦ ?_
  rw [Real.norm_eq_abs, abs_le]
  have hn := h (-x) (by rw [norm_neg, hx])
  rw [map_neg] at hn
  exact ⟨neg_le.mp hn, h x hx.le⟩

/-- A point strictly below the dual norm can be exceeded on the closed unit ball. -/
theorem exists_lt_dual_apply (f : StrongDual ℝ E) {c : ℝ} (hc : c < ‖f‖) :
    ∃ x, ‖x‖ ≤ 1 ∧ c < f x := by
  by_contra! hn
  exact hc.not_ge (dual_norm_le_of_forall_le f hn)

/-- **Goldstine's theorem.** The evaluation image of the closed unit ball of a real
normed space is weak-star dense in the closed unit ball of the bidual. -/
theorem goldstine (Φ : StrongDual ℝ (StrongDual ℝ E)) (hΦ : ‖Φ‖ ≤ 1) :
    Φ.toWeakDual ∈ closure ((StrongDual.toWeakDual ∘ inclusionInDoubleDual ℝ E) ''
      closedBall (0 : E) 1) := by
  let : LocallyConvexSpace ℝ (WeakDual ℝ (StrongDual ℝ E)) :=
    inferInstanceAs (LocallyConvexSpace ℝ (WeakBilin (topDualPairing ℝ (StrongDual ℝ E))))
  have hc := (convex_closedBall (0 : E) (1 : ℝ)).linear_image
    (StrongDual.toWeakDual.toLinearMap.comp (inclusionInDoubleDual ℝ E).toLinearMap)
  by_contra hn
  obtain ⟨L, c, hL, hcL⟩ := geometric_hahn_banach_closed_point hc.closure isClosed_closure hn
  obtain ⟨f, rfl⟩ := (topDualPairing ℝ (StrongDual ℝ E)).dualEmbedding_surjective L
  change c < Φ f at hcL
  have hf : ‖f‖ ≤ c := by
    refine dual_norm_le_of_forall_le f fun x hx ↦ ?_
    have hx' : x ∈ closedBall (0 : E) 1 := by rwa [mem_closedBall, dist_zero_right]
    exact (hL _ (subset_closure (mem_image_of_mem _ hx'))).le
  apply hcL.not_ge
  calc
    Φ f ≤ ‖Φ f‖ := le_abs_self _
    _ ≤ 1 * ‖f‖ := Φ.le_of_opNorm_le hΦ f
    _ ≤ c := by rwa [one_mul]

/-- Approximate a point in the bidual unit ball on finitely many dual vectors at once,
without increasing the norm bound. -/
theorem goldstine_finset (Φ : StrongDual ℝ (StrongDual ℝ E)) (hΦ : ‖Φ‖ ≤ 1)
    (s : Finset (StrongDual ℝ E)) {ε : ℝ} (hε : 0 < ε) :
    ∃ x : E, ‖x‖ ≤ 1 ∧ ∀ f ∈ s, |Φ f - f x| < ε := by
  let U (f : StrongDual ℝ E) : Set (WeakDual ℝ (StrongDual ℝ E)) :=
    {p | |Φ f - p f| < ε}
  have ho : ∀ f, IsOpen (U f) := fun f ↦
    isOpen_lt (continuous_const.sub (WeakDual.continuous_eval continuous_id f)).abs continuous_const
  have hm : Φ.toWeakDual ∈ ⋂ f ∈ s, U f := by
    refine mem_iInter₂.mpr fun f _ ↦ ?_
    change |Φ f - Φ f| < ε
    rwa [sub_self, abs_zero]
  obtain ⟨_, hu, x, hx, rfl⟩ := mem_closure_iff.mp (goldstine Φ hΦ) _
    (isOpen_biInter_finset fun f _ ↦ ho f) hm
  rw [mem_closedBall, dist_zero_right] at hx
  exact ⟨x, hx, mem_iInter₂.mp hu⟩

end TopologyByExample.Banach
