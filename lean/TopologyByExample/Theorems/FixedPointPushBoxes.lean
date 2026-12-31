/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPushCenter
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.Linarith

/-!
# Pushing off two disjoint closed balls

The centres lie in a convex obstacle. Enlarge both radii slightly,
preserving a compact set of prescribed values and a compact set of
additional obstacles. Successive radial pushes put all remaining
points outside the original closed balls.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {p q : E} {r : ℝ}

omit [NormedSpace ℝ E] in
private theorem two_ball_margin (hr : r < 1 / 2) {K : Set E} (hk : IsCompact K)
    (hs : ∀ x ∈ K, r < dist x p ∧ r < dist x q) :
    ∃ R : ℝ, r < R ∧ R < 1 / 2 ∧ ∀ x ∈ K, R < dist x p ∧ R < dist x q := by
  rcases K.eq_empty_or_nonempty with h | h
  · obtain ⟨R, hR, hR'⟩ := exists_between hr
    exact ⟨R, hR, hR', by simp [h]⟩
  let d (x : E) := min (dist x p) (dist x q)
  have hd : Continuous d := by unfold d; fun_prop
  obtain ⟨x, hx, hm⟩ := hk.exists_isMinOn h hd.continuousOn
  have hl : r < d x := lt_min_iff.mpr (hs x hx)
  obtain ⟨R, hR, hR'⟩ := exists_between (lt_min hr hl)
  exact ⟨R, hR, (lt_min_iff.mp hR').1, fun y hy ↦
    lt_min_iff.mp ((lt_min_iff.mp hR').2.trans_le (hm hy))⟩

/-- Push the complement of a convex set C and a compact set F
off two closed balls, preserving any prescribed compact set K
already outside the balls. -/
theorem push_boxes {C F K : Set E} (hc : Convex ℝ C) (hp : p ∈ C) (hq : q ∈ C)
    (hd : dist p q = 1) (hr : 0 < r) (hr' : r < 1 / 2)
    (hf : IsCompact F) (hk : IsCompact K)
    (hs : ∀ x ∈ F ∪ K, r < dist x p ∧ r < dist x q) :
    ∃ φ : E → E, ContinuousOn φ (C ∪ F)ᶜ ∧ EqOn φ id K ∧
      MapsTo φ (C ∪ F)ᶜ (C ∪ F ∪ closedBall p r ∪ closedBall q r)ᶜ := by
  obtain ⟨R, hrR, hR, hfar⟩ := two_ball_margin hr' (hf.union hk) hs
  have hR' := hr.trans hrR
  have hfar' (x) (hx : x ∈ closedBall p r) : R < dist x q := by
    have h := mem_closedBall.mp hx
    linarith only [dist_triangle p x q, dist_comm p x, hr', hR, h, hd]
  have hne (x) (hx : x ∈ (C ∪ F)ᶜ) : x ≠ p := fun he ↦
    hx (Or.inl (he.symm ▸ hp))
  have h₁ (x) (hx : x ∈ (C ∪ F)ᶜ) : pushCenter p R x ∉ C :=
    pushCenter_outside hc hp (fun h ↦ hx (Or.inl h)) R
  have h₂ (x) (hx : x ∈ (C ∪ F)ᶜ) : pushCenter p R x ≠ q :=
    fun he ↦ h₁ x hx (he.symm ▸ hq)
  refine ⟨pushCenter q R ∘ pushCenter p R, ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · exact (pushCenter_continuousOn q R).comp
      ((pushCenter_continuousOn p R).mono fun x hx ↦ hne x hx)
      (fun x hx ↦ h₂ x hx)
  · obtain ⟨h, h'⟩ := hfar x (Or.inr hx)
    rw [Function.comp_apply, pushCenter_fixed hR' h.le, pushCenter_fixed hR' h'.le]
    rfl
  have hF : pushCenter p R x ∉ F := pushCenter_avoids hR'
    (fun y hy ↦ (hfar y (Or.inl hy)).1) (fun h ↦ hx (Or.inr h)) (hne _ hx)
  have hP : pushCenter p R x ∉ closedBall p r := by
    rw [mem_closedBall, pushCenter_dist (hne _ hx)]
    exact not_le.mpr (hrR.trans_le (le_max_right _ _))
  rintro (((h | h) | h) | h)
  · exact pushCenter_outside hc hq (h₁ x hx) R h
  · exact pushCenter_avoids hR' (fun y hy ↦ (hfar y (Or.inl hy)).2) hF (h₂ x hx) h
  · exact pushCenter_avoids hR' hfar' hP (h₂ x hx) h
  rw [Function.comp_apply, mem_closedBall, pushCenter_dist (h₂ x hx)] at h
  exact (hrR.trans_le (le_max_right _ _)).not_ge h

end TopologyByExample.FixedPointIndex
