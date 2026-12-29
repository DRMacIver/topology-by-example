/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointDropBlend
public import TopologyByExample.Theorems.FixedPointDropCutoff
public import TopologyByExample.Theorems.FixedPointSupportedSpace

/-!
# Moving the top of the strip strictly below its base

In any neighbourhood of the closed strip, move points downwards on
vertical lines to carry the whole top below height zero. The motion
allows the top and bottom to meet, even at interior parameters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {c : ℝ → ℝ}

private def swapHeights (n : ℕ) : Space n ≃ₜ Space n where
  toFun x := (x.2.1, x.1, x.2.2)
  invFun x := (x.2.1, x.1, x.2.2)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- A vertical isotopy in any open neighbourhood of the strip,
sending every point of its upper edge strictly below its lower edge. -/
theorem vertical_drop (hc : Continuous c) (hn : ∀ s ∈ Icc 0 1, 0 ≤ c s)
    {U : Set (Space n)} (ho : IsOpen U) (hs : stripSet n c ⊆ U) :
    ∃ F ∈ Isotopy.supportedIn U,
      (∀ s z w, ∃ u ≤ z, F.map 1 (s, z, w) = (s, u, w)) ∧
      ∀ s ∈ Icc 0 1, (F.map 1 (s, c s, 0)).2.1 < 0 := by
  obtain ⟨δ, hδ, hsub⟩ := (stripSet_compact n hc).exists_cthickening_subset_open ho hs
  obtain ⟨A, θ, M, ha, hb, ht, hw, heq, hmove⟩ := drop_cutoff n hc hn hδ
  obtain ⟨H, hH, hdrop, hfix⟩ := drop_blend ha hb ht hw hδ
  refine ⟨H.conjugate (swapHeights n), ?_, fun s z w ↦ ?_, fun s h ↦ ?_⟩
  · rintro t ⟨s, z, w⟩ hx
    have he : H.map t (z, s, w) = (z, s, w) := by
      by_contra h
      obtain ⟨h₁, h₂, h₃⟩ := hfix t _ h
      exact hx (hsub (hmove s z w h₁ h₂ h₃))
    exact congrArg (swapHeights n) he
  · obtain ⟨u, hu, hu'⟩ := hH (z, s, w)
    exact ⟨u, hu, congrArg (swapHeights n) hu'⟩
  have hneg := hdrop (s, 0) (heq s h).2
  rw [(heq s h).1] at hneg
  exact hneg

end TopologyByExample.FixedPointIndex.ChartStrip
