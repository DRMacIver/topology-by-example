/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Preparation.Guard
import TopologyByExample.Theorems.FixedPointCrossing.Profile
import TopologyByExample.Theorems.FixedPointAxisMotion
import Mathlib.Tactic.Linarith

/-!
# Raising a prescribed open part of a chart line

Use a clipped vertical translation on each line of the tube.
The moving part is confined to the free transverse sections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation

open Crossing

local notation "V" => ℝ × ℝ × ℝ

private def cycle : V ≃ₜ V where
  toFun p := (p.2.1, p.2.2, p.1)
  invFun p := (p.2.2, p.1, p.2.1)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- A tent of arbitrarily small height in a tube, obtained by
an isotopy preserving every transverse section. -/
theorem raise_tent (a b : ℝ) {r : ℝ} (hr : 0 < r) :
    ∃ (l : ℝ → ℝ) (J : Isotopy V), Continuous l ∧
      (∀ s ∉ Ioo a b, l s = 0) ∧ (∀ s ∈ Ioo a b, 0 < l s) ∧
      (∀ s, l s ≤ r) ∧ J ∈ Isotopy.supportedIn (cylinder a b r) ∧
      (∀ p, (J.map 1 p).1 = p.1) ∧ ∀ s, J.map 1 (s, 0) = (s, 0, l s) := by
  let l (s : ℝ) := max 0 (min (r / 2) (min (s - a) (b - s)))
  have h₀ (s) (hs : s ∉ Ioo a b) : l s = 0 := by
    unfold l
    apply max_eq_left
    apply min_le_of_right_le
    rcases not_and_or.mp hs with hl | hu
    · exact min_le_of_left_le (sub_nonpos.mpr (not_lt.mp hl))
    exact min_le_of_right_le (sub_nonpos.mpr (not_lt.mp hu))
  have h₁ (s) (hs : s ∈ Ioo a b) : 0 < l s :=
    lt_max_of_lt_right (lt_min (half_pos hr) (lt_min (sub_pos.mpr hs.1) (sub_pos.mpr hs.2)))
  have hn (s) : 0 ≤ l s := le_max_left _ _
  have hb (s) : l s ≤ r / 2 := max_le (half_pos hr).le (min_le_left _ _)
  have hl : Continuous l := by unfold l; fun_prop
  let F (p : V) := raise 0 (l p.2.1) (r / 2) p.2.2 p.1
  have hf : Continuous F := by
    unfold F raise
    fun_prop (disch := first | exact (half_pos hr).ne' |
      exact fun p ↦ (add_pos_of_nonneg_of_pos (sub_nonneg.mpr (hn p.2.1)) (half_pos hr)).ne')
  have hm (y) : StrictMono (fun z ↦ F (z, y)) :=
    raise_strict (hn y.1) (fun _ ↦ half_pos hr) y.2
  have hd (p) : |F p - p.1| ≤ r := by
    obtain ⟨ha, hu⟩ := raise_bound (hn p.2.1) (half_pos hr).le p.2.2 p.1
    unfold F
    exact abs_le.mpr ⟨by linarith, by linarith [hb p.2.1]⟩
  obtain ⟨H, he, hfix⟩ := axis_isotopy hf hm hd
  refine ⟨l, H.conjugate cycle, hl, h₀, h₁, fun s ↦ (hb s).trans (half_le_self hr.le),
    ?_, fun p ↦ ?_, fun s ↦ ?_⟩
  · rintro t ⟨s, w, z⟩ hp
    have hh : H.map t (z, s, w) = (z, s, w) := by
      apply hfix
      change raise 0 (l s) (r / 2) w z = z
      by_contra h
      have hs : s ∈ Ioo a b := by
        by_contra hx
        exact h (raise_eq (h₀ s hx).symm _ _ _)
      obtain ⟨hw, hz, hz'⟩ := raise_support (hn _) (fun _ ↦ half_pos hr) h
      apply hp
      refine ⟨Ioo_subset_Icc_self hs, mem_closedBall_zero_iff.mpr ?_⟩
      rw [Prod.norm_def, Real.norm_eq_abs, Real.norm_eq_abs]
      exact max_le (by linarith) (abs_le.mpr ⟨by linarith, by linarith [hb s]⟩)
    exact congrArg cycle hh
  · exact congrArg (fun q : V ↦ q.2.1) (he (cycle.symm p))
  have h : H.map 1 (0, s, 0) = (l s, s, 0) :=
    (he _).trans (Prod.ext (raise_center (hn s) (fun _ ↦ half_pos hr)) rfl)
  exact congrArg cycle h

end TopologyByExample.FixedPointIndex.Cancellation.Three.Preparation
