/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StepPieces
import Mathlib.Data.Finset.Max

/-!
# Removing the last cut of a step function

Choose a rational in the last bounded interval of the partition of the positive ray.
The value there gives a pulse ending at the largest cut. Dividing by this pulse leaves
a function controlled by the remaining cuts and trivial from that rational onwards.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.StepOrbits

open OpenProblems.Solutions.TbeOp3572 OpenProblems.Solutions.TbeOp3572.StepGroup

variable {G : Type} [Group G] {f : Total G} {T : Finset ℝ}

/-- The only function needing no cuts is the identity. -/
theorem eq_one_of_controlled_empty (h : Controlled ∅ f.val) : f = 1 := by
  apply Subtype.ext
  apply StepGroup.ext
  intro x
  change f.val x = 1
  by_cases hx : 0 ≤ x
  · rw [h.2 x 1 hx zero_le_one (by simp)]
    exact f.val.prop.1 _ (by simp)
  exact f.val.prop.1 _ fun hmem ↦ hx hmem.1

private theorem exists_last_rational (hne : T.Nonempty) (ht : 0 < T.max' hne) :
    ∃ q : ℚ, 0 < (q : ℝ) ∧ (q : ℝ) < T.max' hne ∧
      ∀ z ∈ T.erase (T.max' hne), z < (q : ℝ) := by
  let S := insert 0 (T.erase (T.max' hne))
  have h0 : 0 ∈ S := Finset.mem_insert_self _ _
  have hS : S.Nonempty := ⟨0, h0⟩
  have hlt : S.max' hS < T.max' hne := by
    refine (S.max'_lt_iff hS).2 fun z hz ↦ ?_
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact ht
    exact T.lt_max'_of_mem_erase_max' hne hz
  obtain ⟨q, hq, hqt⟩ := exists_rat_btwn hlt
  exact ⟨q, (S.le_max' _ h0).trans_lt hq, hqt,
    fun z hz ↦ (S.le_max' z (Finset.mem_insert_of_mem hz)).trans_lt hq⟩

/-- A function with a nonempty set of cuts either already has fewer cuts or is obtained
from such a function by appending a nonidentity pulse. The earlier factor is trivial
from a positive rational strictly below the endpoint of the pulse. -/
theorem peel (h : Controlled T f.val) (hne : T.Nonempty) :
    ∃ (f' : Total G) (S : Finset ℝ), S.card < T.card ∧ Controlled S f'.val ∧
      (f = f' ∨ ∃ (a : G) (q : ℚ) (t : ℝ), a ≠ 1 ∧ 0 < (q : ℝ) ∧ (q : ℝ) < t ∧
        t ≤ 1 ∧ (∀ x : ℝ, (q : ℝ) ≤ x → f'.val x = 1) ∧ f = f' * segment a t) := by
  let t := T.max' hne
  let S := T.erase t
  have ht : t ∈ T := T.max'_mem hne
  obtain ⟨ht0, ht1⟩ := h.1 t ht
  obtain ⟨q, hq0, hqt, hq⟩ := exists_last_rational hne ht0
  let a := f.val q
  let g := f * (segment a t)⁻¹
  have hg (x : ℝ) (hx : 0 ≤ x) : g.val x = f.val x * (if x < t then a else 1)⁻¹ := by
    change f.val x * (pulse G a t x)⁻¹ = _
    simp only [pulse_apply, min_eq_left ht1, max_eq_right ht0.le, hx, true_and]
  have hlast (x : ℝ) (hx : 0 ≤ x) (hxS : ∀ z ∈ S, z ≤ x) : g.val x = 1 := by
    rw [hg x hx]
    split
    next hxt =>
      have hxa : f.val x = a := by
        refine h.2 x q hx hq0.le fun z hz ↦ ?_
        by_cases hzt : z = t
        · subst z
          exact iff_of_true hxt hqt
        have hzS : z ∈ S := Finset.mem_erase.mpr ⟨hzt, hz⟩
        exact iff_of_false (not_lt.mpr (hxS z hzS)) (not_lt.mpr (hq z hzS).le)
      rw [hxa, mul_inv_cancel]
    next hxt =>
      have hx1 : f.val x = f.val 1 := by
        refine h.2 x 1 hx zero_le_one fun z hz ↦ ?_
        exact iff_of_false (not_lt.mpr ((T.le_max' z hz).trans (le_of_not_gt hxt)))
          (not_lt.mpr (h.1 z hz).2)
      rw [hx1, f.val.prop.1 1 (by simp), inv_one, mul_one]
  refine ⟨g, S, Finset.card_erase_lt_of_mem ht, ⟨fun z hz ↦ h.1 z (Finset.mem_of_mem_erase hz),
    ?_⟩, ?_⟩
  · intro x y hx hy hxy
    by_cases hxS : ∀ z ∈ S, z ≤ x
    · have hyS : ∀ z ∈ S, z ≤ y := fun z hz ↦
        le_of_not_gt fun hyz ↦ (not_lt.mpr (hxS z hz)) ((hxy z hz).mpr hyz)
      rw [hlast x hx hxS, hlast y hy hyS]
    push Not at hxS
    obtain ⟨z, hz, hxz⟩ := hxS
    have hzt : z < t := T.lt_max'_of_mem_erase_max' hne hz
    have hxt := hxz.trans hzt
    have hyt := ((hxy z hz).mp hxz).trans hzt
    have he : f.val x = f.val y := by
      refine h.2 x y hx hy fun w hw ↦ ?_
      by_cases hwt : w = t
      · subst w
        exact iff_of_true hxt hyt
      exact hxy w (Finset.mem_erase.mpr ⟨hwt, hw⟩)
    rw [hg x hx, hg y hy, he, ite_eq_left hxt, ite_eq_left hyt]
  · by_cases ha : a = 1
    · left
      have hs : segment a t = 1 := by
        apply Subtype.ext
        apply StepGroup.ext
        intro x
        change pulse G a t x = 1
        simp [pulse_apply, ha]
      simp [g, hs]
    right
    refine ⟨a, q, t, ha, hq0, hqt, ht1, fun x hx ↦ hlast x (hq0.le.trans hx)
      (fun z hz ↦ (hq z hz).le.trans hx), ?_⟩
    exact (inv_mul_cancel_right _ _).symm

end TopologyByExample.StepOrbits
