/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Routes

/-!
# Moving one interior point of an interval

Map the two pieces on either side of the chosen point affinely
onto the pieces determined by its desired image. This gives an
increasing homeomorphism fixing both endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bends

variable {a b c d : ℝ} (hc : c ∈ Ioo a b) (hd : d ∈ Ioo a b)

/-- Left affine piece sending a to a and c to d. -/
def left := (stretch hc.1).symm.trans (stretch hd.1)

/-- Right affine piece sending c to d and b to b. -/
def right := (stretch hc.2).symm.trans (stretch hd.2)

theorem left_a : left hc hd a = a := by
  have h := (stretch hc.1).symm_apply_apply 0
  rw [stretch_start] at h
  simp [left, h]

theorem left_c : left hc hd c = d := by
  have h := (stretch hc.1).symm_apply_apply 1
  rw [stretch_end] at h
  simp [left, h]

theorem right_b : right hc hd b = b := by
  have h := (stretch hc.2).symm_apply_apply 1
  rw [stretch_end] at h
  simp [right, h]

theorem right_c : right hc hd c = d := by
  have h := (stretch hc.2).symm_apply_apply 0
  rw [stretch_start] at h
  simp [right, h]

/-- Piecewise linear change sending the marked point c to d. -/
def change (s : ℝ) := if s ≤ c then left hc hd s else right hc hd s

theorem below {s : ℝ} (h : s ≤ c) : change hc hd s = left hc hd s := ite_eq_left h

theorem above {s : ℝ} (h : c ≤ s) : change hc hd s = right hc hd s := by
  rcases h.eq_or_lt with rfl | hl
  · rw [below _ _ le_rfl, left_c, right_c]
  exact ite_eq_right hl.not_ge

theorem increasing : StrictMono (change hc hd) := by
  intro s t h
  by_cases hs : c ≤ s
  · rw [above _ _ hs, above _ _ (hs.trans h.le)]
    exact (right hc hd).strictMono h
  by_cases ht : t ≤ c
  · rw [below _ _ (h.le.trans ht), below _ _ ht]
    exact (left hc hd).strictMono h
  rw [below _ _ (le_of_not_ge hs), above _ _ (le_of_not_ge ht)]
  exact (((left hc hd).strictMono (lt_of_not_ge hs)).trans_eq (left_c hc hd)).trans
    ((right_c hc hd).symm.trans_lt ((right hc hd).strictMono (lt_of_not_ge ht)))

theorem inverse : LeftInverse (change hd hc) (change hc hd) := by
  intro s
  rcases le_total s c with h | h
  · rw [below _ _ h, below _ _ (((left hc hd).monotone h).trans_eq (left_c hc hd))]
    exact (left hc hd).symm_apply_apply _
  rw [above _ _ h, above _ _ ((right_c hc hd).symm.trans_le ((right hc hd).monotone h))]
  exact (right hc hd).symm_apply_apply _

/-- Order automorphism fixing a and b and sending c to d. -/
def bend : ℝ ≃o ℝ where
  toFun := change hc hd
  invFun := change hd hc
  left_inv := inverse hc hd
  right_inv := inverse hd hc
  map_rel_iff' := (increasing hc hd).le_iff_le

theorem at_left : bend hc hd a = a := (below hc hd hc.1.le).trans (left_a hc hd)

theorem at_right : bend hc hd b = b := (above hc hd hc.2.le).trans (right_b hc hd)

theorem at_point : bend hc hd c = d := (below hc hd le_rfl).trans (left_c hc hd)

end Bends

end TopologyByExample.HalfLineBridges
