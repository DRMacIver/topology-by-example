/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Middle
public import TopologyByExample.Theorems.LuzinResolution.Fibres
public import TopologyByExample.Theorems.LuzinResolution.MiddleSplits
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The axis inside the midpoint section

Every neighbourhood of an axis point contains points on both available
sides. At an exceptional site, use nearby zeros of its oscillation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

variable {E J : Set ℝ}

/-- Restrict the axis to an interval, taking the midpoint in every fibre. -/
def line (E J : Set ℝ) := core E ∩ LuzinResolution.axis E J

theorem position {p : Space E} (hp : p ∈ line E J) : t p ∈ J :=
  (mem_axis.mp hp.2).1

theorem level {p : Space E} (hp : p ∈ line E J) : v p = 0 :=
  (mem_axis.mp hp.2).2

theorem centre {p : Space E} (hp : p ∈ line E J) : u p = 0 :=
  abs_eq_zero.mp <| le_antisymm ((abs_u p).trans_eq (level hp)) (abs_nonneg _)

theorem inject (E J : Set ℝ) : InjOn t (line E J) := by
  intro p hp q hq he
  exact congrArg Subtype.val (separate (a₁ := ⟨p, hp.1⟩) (a₂ := ⟨q, hq.1⟩)
    (Prod.ext he (Prod.ext ((centre hp).trans (centre hq).symm)
      ((level hp).trans (level hq).symm))))

theorem mid_mem (E : Set ℝ) {a : ℝ} (ha : a ∈ J) (hb : |a| ≤ 1) :
    onAxis E a hb ∈ line E J := ⟨canon _ _ _, mem_axis.mpr ⟨ha, rfl⟩⟩

/-- The image of the midpoint line is the prescribed set of positions. -/
theorem positions (E : Set ℝ) (hb : J ⊆ Icc (-1 : ℝ) 1) : t '' line E J = J :=
  Subset.antisymm (image_subset_iff.mpr fun _ hp ↦ position hp)
    (fun _ ha ↦ ⟨_, mid_mem E ha (abs_le.mpr (hb ha)), rfl⟩)

/-- Even on a free fibre, the midpoint uses the value of the wave at zero. -/
theorem wave_on (x : E) (a : ℝ) (ha : |a| ≤ 1) :
    z x (onAxis E a ha) = wave x a := by
  by_cases he : a = x
  · subst a
    rw [onAxis_zero]
    simp [wave]
  have h := law x (onAxis E a ha)
  change (0 + |a - x|) * _ = 0 + signal x a at h
  rw [zero_add, zero_add, signal] at h
  exact mul_left_cancel₀ (abs_ne_zero.mpr (sub_ne_zero.mpr he)) h

/-- Arbitrarily near any position there is a zero of the wave on
whichever side we ask for. -/
theorem zero_between {a b ε : ℝ} (hab : a ≠ b) (he : 0 < ε) :
    ∃ r ∈ uIoo a b, |r - a| < ε ∧ wave a r = 0 := by
  obtain ⟨r, hr, hr', hz⟩ := wave_near a 0 (by simp)
    (lt_min he (abs_pos.mpr (sub_ne_zero.mpr (Ne.symm hab))))
  obtain ⟨h₁, h₂⟩ := lt_min_iff.mp hr'
  rcases lt_or_gt_of_ne hab with h | h
  · rw [abs_of_pos (sub_pos.mpr h)] at h₂
    exact ⟨r, mem_uIoo_of_lt hr (by linarith [(abs_lt.mp h₂).2]), h₁, hz⟩
  rw [abs_of_neg (sub_neg.mpr h)] at h₂
  refine ⟨a - (r - a), mem_uIoo_of_gt (by linarith [(abs_lt.mp h₂).2]) (by linarith),
    ?_, ?_⟩
  · rwa [show a - (r - a) - a = -(r - a) by ring, abs_neg]
  rw [wave, show a - (r - a) - a = -(r - a) by ring, inv_neg, Real.sin_neg]
  exact (congrArg Neg.neg hz).trans neg_zero

/-- At ordinary positions the projection alone controls neighbourhoods. -/
theorem ordinary_line {p : Space E} (hp : p ∈ line E J) (hx : t p ∉ E)
    {V : Set (Space E)} (hv : V ∈ 𝓝 p) :
    ∃ ε > 0, ∀ q ∈ line E J, |t q - t p| < ε → q ∈ V := by
  obtain ⟨ε, he, hs⟩ := ordinary_box
    (fun x h ↦ hx (h.1.symm ▸ x.property)) hv
  refine ⟨ε, he, fun q hq ht ↦ hs q ht ?_ ?_⟩
  · simpa only [centre hq, centre hp, sub_self, abs_zero] using he
  simpa only [level hq, level hp, sub_self, abs_zero] using he

/-- A neighbourhood contains points in the direction of every
other position of the interval. -/
theorem toward (hj : IsPreconnected J) (hb : J ⊆ Icc (-1 : ℝ) 1)
    {p : Space E} (hp : p ∈ line E J) {V : Set (Space E)} (hv : V ∈ 𝓝 p)
    {y : ℝ} (hy : y ∈ J) (hne : t p ≠ y) :
    ∃ q ∈ line E J, q ∈ V ∧ t q ∈ uIoo (t p) y := by
  have mem {r : ℝ} (hr : r ∈ uIoo (t p) y) : r ∈ J :=
    hj.ordConnected.uIcc_subset (position hp) hy (uIoo_subset_uIcc_self hr)
  by_cases hx : t p ∈ E
  · let x : E := ⟨t p, hx⟩
    have h : Over p x := ⟨rfl, level hp⟩
    obtain ⟨ε, he, hs⟩ := h.box hv
    obtain ⟨r, hr, h₁, hz⟩ := zero_between hne he
    refine ⟨_, mid_mem E (mem hr) (abs_le.mpr (hb (mem hr))), hs _ h₁ he ?_, hr⟩
    rw [wave_on, hp.1 x h]
    change |wave (t p) r - 0| < ε
    simpa [hz] using he
  obtain ⟨ε, he, hs⟩ := ordinary_line hp hx hv
  obtain ⟨r, hr, h₁, -⟩ := zero_between hne he
  have hr' := mid_mem E (mem hr) (abs_le.mpr (hb (mem hr)))
  exact ⟨_, hr', hs _ hr' h₁, hr⟩

end Midpoint

end TopologyByExample.LuzinResolution
