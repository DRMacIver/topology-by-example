/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSupportedSpace
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Normed.Group.Continuity
import Mathlib.Tactic.Abel

/-!
# The Alexander isotopy inside a ball

Conjugate by homotheties about the centre with factors shrinking
to zero. The displacement bound tends to zero uniformly, giving
continuity at the stationary end of the isotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {p : E} {r : ℝ}

private theorem shrink_continuous {v : E → E} (hv : Continuous v)
    {M : ℝ} (hM : ∀ x, ‖v x‖ ≤ M) (a : E) :
    Continuous fun q : I × E ↦ q.1.val • v (q.1.val⁻¹ • (q.2 - a) + a) := by
  refine continuous_iff_continuousAt.mpr fun q ↦ ?_
  have ht : Continuous fun q : I × E ↦ q.1.val := continuous_subtypeVal.comp continuous_fst
  by_cases hq : q.1.val = 0
  · rw [ContinuousAt, hq, zero_smul]
    refine squeeze_zero_norm (a := fun z : I × E ↦ z.1.val * M) (fun z ↦ ?_) ?_
    · rw [norm_smul, Real.norm_of_nonneg z.1.property.1]
      exact mul_le_mul_of_nonneg_left (hM _) z.1.property.1
    · have h : Continuous (fun z : I × E ↦ z.1.val * M) := ht.mul continuous_const
      simpa only [hq, zero_mul] using h.tendsto q
  exact ht.continuousAt.smul (hv.continuousAt.comp
    (((ht.continuousAt.inv₀ hq).smul
      (continuous_snd.continuousAt.sub continuousAt_const)).add continuousAt_const))

/-- A homeomorphism fixed off a ball is the endpoint of an isotopy
fixed off that same ball with the same displacement bound.
If the centre is fixed it stays fixed throughout. -/
theorem alexander_controlled_center [ProperSpace E] {φ : E ≃ₜ E} (hr : 0 < r)
    (hφ : ∀ x, x ∉ ball p r → φ x = x) :
    ∃ H ∈ supportedIn (ball p r), H.map 1 = φ ∧
      (φ p = p → ∀ t, H.map t p = p) ∧
      ∀ δ : ℝ, (∀ x, dist (φ x) x < δ) → ∀ t x, dist (H.map t x) x < δ := by
  let v (x) := φ x - x
  have hb (x) : ‖v x‖ ≤ r + r := by
    unfold v
    rw [← dist_eq_norm]
    by_cases hx : x ∈ ball p r
    · have hφx : φ x ∈ ball p r :=
        by_contra fun h ↦ h (((φ.injective (hφ _ h)).symm) ▸ hx)
      exact (dist_triangle_right _ _ p).trans (add_le_add (mem_ball.mp hφx).le (mem_ball.mp hx).le)
    rw [hφ _ hx, dist_self]
    exact (add_pos hr hr).le
  let g (t : I) (x : E) := t.val⁻¹ • (x - p) + p
  let f (t : I) (x : E) := x + t.val • v (g t x)
  have h₀ (x) : f 0 x = x := by simp [f]
  have heq (t : I) (ht : t.val ≠ 0) (x : E) : g t (f t x) = φ (g t x) := by
    change t.val⁻¹ • (x + t.val • v (g t x) - p) + p = φ (g t x)
    rw [add_sub_right_comm, smul_add, inv_smul_smul₀ ht]
    unfold v g
    abel
  have hbij (t : I) : Function.Bijective (f t) := by
    by_cases ht : t.val = 0
    · rw [show t = 0 from Subtype.ext ht, show f 0 = id from funext h₀]
      exact Function.bijective_id
    let d : E ≃ₜ E := ((Homeomorph.addRight (-p)).trans
      (Homeomorph.smulOfNeZero t.val⁻¹ (inv_ne_zero ht))).trans (Homeomorph.addRight p)
    have hd (x) : d x = g t x := by unfold g; rw [sub_eq_add_neg]; rfl
    have hf : f t = d.symm ∘ φ ∘ d := by
      refine funext fun x ↦ d.eq_symm_apply.mpr ?_
      rw [Function.comp_apply, hd, hd, heq _ ht]
    rw [hf]
    exact d.symm.bijective.comp (φ.bijective.comp d.bijective)
  have hc : Continuous (fun q : I × E ↦ f q.1 q.2) :=
    continuous_snd.add (shrink_continuous (φ.continuous.sub continuous_id) hb p)
  have hdist (t x) : dist (f t x) x ≤ r + r := by
    unfold f
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_of_nonneg t.property.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) t.property.2).trans (hb _)
  obtain ⟨H, hH⟩ := exists_of_bounded f hc h₀ hbij hdist
  refine ⟨H, fun t x hx ↦ ?_, Homeomorph.ext fun x ↦ ?_, ?_, ?_⟩
  · rw [hH]
    by_cases ht : t.val = 0
    · simp [f, ht]
    have hg : g t x ∉ ball p r := by
      intro h
      apply hx
      rw [mem_ball, dist_eq_norm, ← smul_inv_smul₀ ht (x - p), norm_smul,
        Real.norm_of_nonneg t.property.1]
      refine (mul_le_of_le_one_left (norm_nonneg _) t.property.2).trans_lt ?_
      simpa only [mem_ball, dist_eq_norm, g, add_sub_cancel_right] using h
    simp [f, v, hφ _ hg]
  · rw [hH]
    simp [f, g, v]
  · intro hp t
    rw [hH]
    simp [f, v, g, hp]
  · intro δ hδ t x
    rw [hH, dist_eq_norm]
    unfold f
    rw [add_sub_cancel_left, norm_smul, Real.norm_of_nonneg t.property.1]
    exact (mul_le_of_le_one_left (norm_nonneg _) t.property.2).trans_lt
      (by simpa only [dist_eq_norm] using hδ (g t x))

/-- A homeomorphism fixed off a ball is the endpoint of an isotopy
fixed off that same ball with the same displacement bound. -/
theorem alexander_controlled [ProperSpace E] {φ : E ≃ₜ E} (hr : 0 < r)
    (hφ : ∀ x, x ∉ ball p r → φ x = x) :
    ∃ H ∈ supportedIn (ball p r), H.map 1 = φ ∧
      ∀ δ : ℝ, (∀ x, dist (φ x) x < δ) → ∀ t x, dist (H.map t x) x < δ := by
  obtain ⟨H, hs, he, -, hd⟩ := alexander_controlled_center hr hφ
  exact ⟨H, hs, he, hd⟩

/-- A homeomorphism fixed off a ball is the endpoint of an isotopy
fixed off that same ball. -/
theorem alexander [ProperSpace E] {φ : E ≃ₜ E} (hr : 0 < r)
    (hφ : ∀ x, x ∉ ball p r → φ x = x) :
    ∃ H ∈ supportedIn (ball p r), H.map 1 = φ := by
  obtain ⟨H, hs, he, _⟩ := alexander_controlled hr hφ
  exact ⟨H, hs, he⟩

end TopologyByExample.FixedPointIndex.Isotopy
