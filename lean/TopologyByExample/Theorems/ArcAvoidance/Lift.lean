/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCompactExtension
public import TopologyByExample.Theorems.FixedPointLineIsotopy
public import Mathlib.Analysis.Complex.Basic
import all TopologyByExample.Theorems.FixedPointLineIsotopy
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Moving the axis by a continuous transverse displacement

Use a conical cutoff in each transverse plane. The first coordinate
is fixed, so the contraction bound is needed only on that plane.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance

open scoped unitInterval

variable {W : Set ℝ} {u : ℝ → ℂ} {r ε : ℝ}

private theorem along (w : ℝ → ℂ) (hw : ∀ s, ‖w s‖ ≤ 1 / 2) (r : ℝ) :
    Bijective (fun p : ℝ × ℂ ↦ (p.1, p.2 + max 0 (r - dist p.2 0) • w p.1)) := by
  constructor
  · rintro ⟨s,x⟩ ⟨t,y⟩ he
    obtain rfl : s = t := congrArg Prod.fst he
    exact Prod.ext rfl ((tent_bijective 0 (w s) r (hw s)).injective (congrArg Prod.snd he))
  · rintro ⟨s,x⟩
    obtain ⟨z,hz⟩ := (tent_bijective 0 (w s) r (hw s)).surjective x
    exact ⟨(s,z),Prod.ext rfl hz⟩

/-- Move the axis with bounded displacement, preserving the first coordinate. -/
theorem lift (hu : Continuous u) (hs : ∀ s ∉ W, u s = 0)
    (hr : 0 < r) (he : 0 < ε) (hb : ∀ s, ‖u s‖ < min (r / 2) ε) :
    ∃ H ∈ Isotopy.supportedIn (W ×ˢ closedBall (0 : ℂ) r),
      (∀ t p, dist (H.map t p) p < ε) ∧ ∀ s, H.map 1 (s,0) = (s,u s) := by
  let w (t : I) (s : ℝ) := ((t : ℝ) / r) • u s
  have h₀ (t : I) (s : ℝ) : r * ‖w t s‖ ≤ ‖u s‖ := by
    dsimp only [w]
    rw [norm_smul, Real.norm_of_nonneg (div_nonneg t.property.1 hr.le), ← mul_assoc,
      mul_div_cancel₀ _ hr.ne']
    exact mul_le_of_le_one_left (norm_nonneg _) t.property.2
  have hw (t : I) (s : ℝ) : ‖w t s‖ ≤ 1 / 2 := by
    have h := (h₀ t s).trans_lt (lt_min_iff.mp (hb s)).1
    exact (le_of_mul_le_mul_left (by linarith only [h] : r * ‖w t s‖ ≤ r * (1 / 2)) hr)
  let f (t : I) (p : ℝ × ℂ) := (p.1,p.2 + max 0 (r - dist p.2 0) • w t p.1)
  have hf : Continuous (fun p : I × (ℝ × ℂ) ↦ f p.1 p.2) := by unfold f w; fun_prop
  have hd (t : I) (p : ℝ × ℂ) : dist (f t p) p < ε := by
    rw [Prod.dist_eq, dist_self, dist_eq_norm, add_sub_cancel_left, norm_smul,
      Real.norm_of_nonneg (le_max_left _ _)]
    refine max_lt he ((le_trans ?_ (h₀ t p.1)).trans_lt (lt_min_iff.mp (hb p.1)).2)
    exact mul_le_mul_of_nonneg_right (max_le hr.le (sub_le_self _ dist_nonneg)) (norm_nonneg _)
  obtain ⟨H,hH⟩ := Isotopy.exists_of_bounded f hf (fun p ↦ by simp [f,w])
    (fun t ↦ along (w t) (hw t) r) (fun t p ↦ (hd t p).le)
  refine ⟨H, fun t p hp ↦ ?_, fun t p ↦ by rw [hH]; exact hd t p, fun s ↦ ?_⟩
  · rw [hH]
    by_cases h : p.1 ∈ W
    · have h' : r < dist p.2 0 := lt_of_not_ge fun hz ↦ hp ⟨h,hz⟩
      simp only [f, max_eq_left (sub_nonpos.mpr h'.le), zero_smul, add_zero]
    simp [f,w,hs _ h]
  · rw [hH]
    simp [f,w,max_eq_right hr.le,hr.ne']

assert_standard_axioms lift

end TopologyByExample.FixedPointIndex.ArcAvoidance
