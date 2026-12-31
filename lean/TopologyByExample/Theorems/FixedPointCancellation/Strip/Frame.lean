/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Finite
public import TopologyByExample.Theorems.FixedPointCancellation.Blocks

/-!
# Affine changes of a common chart

Translations and invertible linear maps preserve finite sets of
affine fixed points. The inverse change recovers the old chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {X E : Type} [MetricSpace X] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {e : E → X} {h : X → X} {S : Set E}

/-- Pull back the fixed data along an affine bijection. -/
theorem FiniteAffine.pull (a : FiniteAffine h e S) (T : E ≃ₜ E)
    (L : E ≃ₗ[ℝ] E) (ht : ∀ p q, T p - T q = L (p - q)) :
    FiniteAffine h (e ∘ T) (T ⁻¹' S) where
  chart := a.chart.comp T.isOpenEmbedding
  finite := a.finite.preimage T.injective.injOn
  fixed x := by rw [a.fixed, image_comp, image_preimage_eq _ T.surjective]
  affine x hx := by
    obtain ⟨A, hA⟩ := a.affine (T x) hx
    refine ⟨recoordinate L.symm A, ?_⟩
    filter_upwards [(T.continuous.tendsto x).eventually hA] with y hy
    simp only [Function.comp_apply, hy]
    apply congrArg e
    symm
    rw [← sub_eq_iff_eq_add', ht, add_sub_cancel_left, recoordinate_apply,
      L.apply_symm_apply, ht]
    rfl

/-- Undo an affine change of coordinates. -/
theorem FiniteAffine.unpull {T : E ≃ₜ E} (a : FiniteAffine h (e ∘ T) (T ⁻¹' S))
    (L : E ≃ₗ[ℝ] E) (ht : ∀ p q, T p - T q = L (p - q)) :
    FiniteAffine h e S := by
  have ht' (p q) : T.symm p - T.symm q = L.symm (p - q) := by
    rw [L.eq_symm_apply, ← ht, T.apply_symm_apply, T.apply_symm_apply]
  have he : e ∘ T ∘ T.symm = e := funext fun y ↦ congrArg e (T.apply_symm_apply y)
  have hs : T.symm ⁻¹' T ⁻¹' S = S := by
    ext y
    simp
  simpa only [Function.comp_assoc, he, hs] using a.pull T.symm L.symm ht'

end TopologyByExample.FixedPointIndex.Cancellation
