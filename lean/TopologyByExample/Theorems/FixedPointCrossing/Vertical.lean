/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCrossing.Profile
public import TopologyByExample.Theorems.FixedPointCrossing.Width
public import TopologyByExample.Theorems.FixedPointAxisMotion
public import TopologyByExample.Theorems.FixedPointSupportedSpace
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Vertical motions fixed outside the strict part of a strip

The motion is obtained line by line with a continuous choice of
margin. At stationary parameters the displacement bound still gives
continuity when the allowed margin vanishes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Crossing

local notation "V" => ℝ × ℝ × ℝ

variable {l r d : ℝ → ℝ} {U : Set V} {M : ℝ}

private theorem raise_continuous (hl : Continuous l) (hr : Continuous r)
    (hd : Continuous d) (hle : ∀ s, l s ≤ r s) (hn : ∀ s, 0 ≤ d s)
    (hp : ∀ s, l s < r s → 0 < d s) :
    Continuous fun p : V ↦ raise (l p.2.1) (r p.2.1) (d p.2.1) p.2.2 p.1 := by
  apply continuous_iff_continuousAt.mpr
  intro p
  rcases (hle p.2.1).eq_or_lt with he | ht
  · have hg : Continuous fun q : V ↦ q.1 + (r q.2.1 - l q.2.1) := by fun_prop
    unfold ContinuousAt
    simp only [raise_eq he]
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le (continuous_fst.tendsto p)
      (by simpa only [he, sub_self, add_zero] using hg.tendsto p)
      (fun q ↦ (raise_bound (hle _) (hn _) _ _).1) (fun q ↦ (raise_bound (hle _) (hn _) _ _).2)
  have h₁ := (hp _ ht).ne'
  have h₂ := (add_pos (sub_pos.mpr ht) (hp _ ht)).ne'
  unfold raise
  fun_prop (disch := first | exact h₁ | exact h₂)

private def verticalCoordinates : V ≃ₜ V where
  toFun p := (p.2.1, p.2.2, p.1)
  invFun p := (p.2.2, p.1, p.2.1)
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- Move one graph onto the other by a vertical motion. The open set
need contain the vertical segments only where the graphs differ. -/
theorem vertical_ordered (hl : Continuous l) (hr : Continuous r) (hle : ∀ s, l s ≤ r s)
    (hb : ∀ s, r s - l s ≤ M) (ho : IsOpen U)
    (hs : ∀ s, l s < r s → ∀ z ∈ Icc (l s) (r s), (s, 0, z) ∈ U) :
    ∃ J ∈ Isotopy.supportedIn U, (∀ s, J.map 1 (s, 0, l s) = (s, 0, r s)) ∧
      ∀ s w z, ∃ u ≥ z, J.map 1 (s, w, z) = (s, w, u) := by
  obtain ⟨d, hd, hn, hp, hsub⟩ := strip_width hl hr hle ho hs
  have hf := raise_continuous hl hr hd hle hn hp
  obtain ⟨H, hH, hfix⟩ := axis_isotopy (D := M) hf
    (fun y ↦ raise_strict (hle y.1) (hp y.1) y.2) (fun p ↦ by
      obtain ⟨ha, hb'⟩ := raise_bound (hle p.2.1) (hn _) p.2.2 p.1
      rw [abs_of_nonneg (sub_nonneg.mpr ha)]
      exact (sub_le_iff_le_add'.mpr hb').trans (hb _))
  refine ⟨H.conjugate verticalCoordinates, ?_, fun s ↦ ?_, fun s w z ↦ ?_⟩
  · rintro t ⟨s, w, z⟩ hx
    have h : H.map t (z, s, w) = (z, s, w) := by
      apply hfix
      by_contra hm
      obtain ⟨hw, hz, hz'⟩ := raise_support (hle s) (hp s) hm
      exact hx (hsub s w z hw hz hz')
    exact congrArg verticalCoordinates h
  · have h : H.map 1 (l s, s, 0) = (r s, s, 0) :=
      (hH _).trans (Prod.ext (raise_center (hle s) (hp s)) rfl)
    exact congrArg verticalCoordinates h
  exact ⟨_, (raise_bound (hle s) (hn s) w z).1,
    congrArg verticalCoordinates (hH (z, s, w))⟩

/-- Retain the prescribed motion on the lower graph. The open set
need contain the vertical segments only where the graphs differ. -/
theorem vertical (hl : Continuous l) (hr : Continuous r) (hle : ∀ s, l s ≤ r s)
    (hb : ∀ s, r s - l s ≤ M) (ho : IsOpen U)
    (hs : ∀ s, l s < r s → ∀ z ∈ Icc (l s) (r s), (s, 0, z) ∈ U) :
    ∃ J ∈ Isotopy.supportedIn U, ∀ s, J.map 1 (s, 0, l s) = (s, 0, r s) := by
  obtain ⟨J, hj, hg, _⟩ := vertical_ordered hl hr hle hb ho hs
  exact ⟨J, hj, hg⟩

assert_standard_axioms vertical_ordered
assert_standard_axioms vertical

end TopologyByExample.FixedPointIndex.Crossing
