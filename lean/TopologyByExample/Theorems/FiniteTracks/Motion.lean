/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCompactExtension
public import TopologyByExample.Theorems.FixedPointLineIsotopy
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.Linarith

/-!
# Matching two nearby paths inside moving balls

At time t translate the centre of the ball to the corresponding point
of the second path. Cut off the translation linearly towards the boundary.
The homeomorphism is the identity whenever the two paths agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]
    {u v : C(I, V)} {r : ℝ}

/-- Match nearby paths that start together by translations supported in
moving balls, using the identity whenever the paths agree. -/
theorem matching (hr : 0 < r) (h₀ : u 0 = v 0)
    (h : ∀ t, dist (v t) (u t) ≤ r / 2) :
    ∃ F : Isotopy V, (∀ t, F.map t (u t) = v t) ∧
      (∀ t, u t = v t → ∀ y, F.map t y = y) ∧ ∀ t y, y ∉ ball (u t) r → F.map t y = y := by
  let w (t : I) := r⁻¹ • (v t - u t)
  have hw (t : I) : ‖w t‖ ≤ 1 / 2 := by
    rw [show w t = r⁻¹ • (v t - u t) from rfl, norm_smul,
      Real.norm_of_nonneg (inv_pos.mpr hr).le, inv_mul_le_iff₀ hr, ← dist_eq_norm]
    linarith [h t]
  let f (t : I) (x : V) := x + max 0 (r - dist x (u t)) • w t
  have hc : Continuous fun p : I × V ↦ f p.1 p.2 := by
    unfold f w
    fun_prop
  have hi (t : I) (ht : u t = v t) (y : V) : f t y = y := by
    simp [f, w, ht]
  have hd (t : I) (x : V) : dist (f t x) x ≤ r * (1 / 2) := by
    unfold f
    rw [dist_eq_norm, add_sub_cancel_left, norm_smul, Real.norm_eq_abs,
      abs_of_nonneg (le_max_left _ _)]
    exact mul_le_mul (max_le hr.le (sub_le_self _ dist_nonneg)) (hw t) (norm_nonneg _) hr.le
  obtain ⟨F, hf⟩ := Isotopy.exists_of_bounded f hc (hi _ h₀)
    (fun t ↦ tent_bijective _ _ _ (hw t)) hd
  refine ⟨F, fun t ↦ ?_, fun t ht y ↦ (hf t y).trans (hi t ht y), fun t y hy ↦ ?_⟩
  · rw [hf]
    unfold f w
    rw [dist_self, sub_zero, max_eq_right hr.le, smul_inv_smul₀ hr.ne', add_sub_cancel]
  rw [hf]
  simp only [f, max_eq_left (sub_nonpos.mpr (not_lt.mp (mt mem_ball.mpr hy))),
    zero_smul, add_zero]

/-- Match nearby paths with common endpoints by an isotopy from and to
the identity, supported at each time in the indicated moving ball. -/
theorem match_paths [TietzeExtension.{0, 0} V] {X : Type} [MetricSpace X] {e : V → X}
    (he : IsOpenEmbedding e) (hr : 0 < r) (h₀ : u 0 = v 0) (h₁ : u 1 = v 1)
    (h : ∀ t, dist (v t) (u t) ≤ r / 2) :
    ∃ F : Isotopy X, (∀ y, F.map 1 y = y) ∧
      (∀ t, F.map t (e (u t)) = e (v t)) ∧
      ∀ t y, y ∉ e '' ball (u t) r → F.map t y = y := by
  obtain ⟨G, hg, hi, hg'⟩ := matching hr h₀ h
  have hk : IsCompact (cthickening r (range u)) := (isCompact_range u.continuous).cthickening
  have hs : G ∈ Isotopy.supportedIn (cthickening r (range u)) := by
    intro t y hy
    exact hg' t y fun h ↦ hy
      (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self t) (mem_ball.mp h).le)
  obtain ⟨F, hF, hf⟩ := extend_compact_isotopy he hk hs
  refine ⟨F, fun y ↦ ?_, fun t ↦ ?_, fun t y hy ↦ ?_⟩
  · by_cases hy : y ∈ range e
    · obtain ⟨x, rfl⟩ := hy
      rw [hf, hi _ h₁]
    exact hF 1 y fun h ↦ hy (image_subset_range _ _ h)
  · rw [hf, hg]
  by_cases h' : y ∈ range e
  · obtain ⟨x, rfl⟩ := h'
    rw [hf, hg' t x (fun hx ↦ hy (mem_image_of_mem _ hx))]
  exact hF t y fun h ↦ h' (image_subset_range _ _ h)

end TopologyByExample.FixedPointIndex.Tracks
