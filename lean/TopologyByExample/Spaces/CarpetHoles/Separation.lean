/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetHoles.Thirds
import Mathlib.Tactic.Linarith

/-!
# Uniform relative separation of ternary squares

After magnifying the finer square to side one, every coarser endpoint is a multiple
of three. If the squares come within one unit then the entire finer square is inside
the coarser open square, which is impossible for retained holes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetHoles

open Metric CarpetPlane CarpetPolygon MengerCells

variable {n m i j : ℕ} {s t u : ℝ}

private theorem magnify {n m : ℕ} (h : m < n) (j : ℕ) :
    ∃ a b : ℕ, ∀ t : ℝ,
      (span m j t ↔ 3 * (a : ℝ) ≤ t * scale n ∧ t * scale n ≤ 3 * (b : ℝ)) ∧
      (cut m j t ↔ 3 * (a : ℝ) < t * scale n ∧ t * scale n < 3 * (b : ℝ)) := by
  let k := n - (m + 1)
  let p : ℕ := 3 ^ k
  have he : scale n = scale m * (3 * (p : ℝ)) := by
    unfold scale p
    push_cast
    rw [← pow_succ', ← pow_add, show m + 1 + (k + 1) = n + 1 by unfold k; omega]
  have hp : 0 < (3 * (p : ℝ)) := by unfold p; positivity
  refine ⟨(3 * j + 1) * p, (3 * j + 2) * p, fun t ↦ ?_⟩
  have h₁ : (3 : ℝ) * (((3 * j + 1) * p : ℕ) : ℝ) = (3 * j + 1) * (3 * (p : ℝ)) := by
    push_cast
    ring
  have h₂ : (3 : ℝ) * (((3 * j + 2) * p : ℕ) : ℝ) = (3 * j + 2) * (3 * (p : ℝ)) := by
    push_cast
    ring
  simp only [he, h₁, h₂, ← mul_assoc t, mul_le_mul_iff_left₀ hp,
    mul_lt_mul_iff_left₀ hp, span, cut, and_self]

theorem contained (h : m < n) (hs : span n i s) (ht : span m j t)
    (hd : |s * scale n - t * scale n| < 1) (hu : span n i u) : cut m j u := by
  obtain ⟨a, b, he⟩ := magnify h j
  obtain ⟨ha, hb⟩ := (he t).1.mp ht
  have hl : (a : ℝ) < i + 1 := by linarith [hs.2, (abs_lt.mp hd).1]
  have hr : (i : ℝ) < b := by linarith [hs.1, (abs_lt.mp hd).2]
  have hl' : a ≤ i := Nat.lt_succ_iff.mp (by exact_mod_cast hl)
  have hr' : i + 1 ≤ b := by exact_mod_cast hr
  have h₁ : (a : ℝ) ≤ i := by exact_mod_cast hl'
  have h₂ : (i : ℝ) + 1 ≤ b := by exact_mod_cast hr'
  exact (he _).2.mpr ⟨by linarith [hu.1], by linarith [hu.2]⟩

private theorem same (hs : span n i s) (ht : span n j t)
    (hd : |s * scale n - t * scale n| < 1) : i = j := by
  have h₁ : (i : ℝ) < j + 1 := by linarith [hs.1, ht.2, (abs_lt.mp hd).2]
  have h₂ : (j : ℝ) < i + 1 := by linarith [hs.2, ht.1, (abs_lt.mp hd).1]
  exact le_antisymm (Nat.lt_succ_iff.mp (by exact_mod_cast h₁))
    (Nat.lt_succ_iff.mp (by exact_mod_cast h₂))

variable {x y : P} {k l : ℕ}

private theorem close (hd : dist x y < 2 * (tile n i j).r) :
    |x.1 * scale n - y.1 * scale n| < 1 ∧ |x.2 * scale n - y.2 * scale n| < 1 := by
  have he : 2 * (tile n i j).r = 1 / scale n := by
    change 2 * (1 / 2 / scale n) = _
    ring
  rw [he, lt_div_iff₀ (scale_pos n)] at hd
  rw [← sub_mul, ← sub_mul, abs_mul, abs_mul, abs_of_pos (scale_pos n)]
  exact ⟨(mul_le_mul_of_nonneg_right (fst_bound x y) (scale_pos n).le).trans_lt hd,
    (mul_le_mul_of_nonneg_right (snd_bound x y) (scale_pos n).le).trans_lt hd⟩

theorem captured (h : m < n) (hx : x ∈ (tile n i j).disk) (hy : y ∈ (tile m k l).disk)
    (hd : dist x y < 2 * (tile n i j).r) : (tile n i j).disk ⊆ (tile m k l).hole := by
  intro z hz
  obtain ⟨hs, ht⟩ := close hd
  obtain ⟨hx₁, hx₂⟩ := disk_iff.mp hx
  obtain ⟨hy₁, hy₂⟩ := disk_iff.mp hy
  obtain ⟨hz₁, hz₂⟩ := disk_iff.mp hz
  exact hole_iff.mpr ⟨contained h hx₁ hy₁ hs hz₁, contained h hx₂ hy₂ ht hz₂⟩

theorem in_middle (hx : x ∈ (tile n i j).hole) : middle n x.1 ∧ middle n x.2 := by
  obtain ⟨h₁, h₂⟩ := hole_iff.mp hx
  exact ⟨middle_cut.mpr ⟨i, h₁⟩, middle_cut.mpr ⟨j, h₂⟩⟩

private theorem depth_gap (h : m < n) (hx : x ∈ (tile n i j).disk)
    (hy : y ∈ (tile m k l).disk)
    (hno : ∀ b < n, ¬(middle b (tile n i j).c.1 ∧ middle b (tile n i j).c.2)) :
    2 * (tile n i j).r ≤ dist x y := by
  by_contra! hd
  exact hno m h (in_middle (captured h hx hy hd
    ((tile n i j).hole_subset (tile n i j).centre)))

/-- Distinct closed holes are separated by at least the smaller side length. -/
theorem separated {D E : Square} (hD : D ∈ holes) (hE : E ∈ holes) (hne : D ≠ E)
    (hx : x ∈ D.disk) (hy : y ∈ E.disk) : min (2 * D.r) (2 * E.r) ≤ dist x y := by
  obtain ⟨n, i, j, _, _, rfl, hno⟩ := hD
  obtain ⟨m, k, l, _, _, rfl, hno'⟩ := hE
  rcases lt_trichotomy m n with h | rfl | h
  · exact (min_le_left _ _).trans (depth_gap h hx hy hno)
  · by_contra! hd
    obtain ⟨hs, ht⟩ := close (lt_of_lt_of_le hd (min_le_left _ _))
    obtain ⟨hx₁, hx₂⟩ := disk_iff.mp hx
    obtain ⟨hy₁, hy₂⟩ := disk_iff.mp hy
    exact hne (by rw [same hx₁ hy₁ hs, same hx₂ hy₂ ht])
  · exact (min_le_right _ _).trans ((depth_gap h hy hx hno').trans_eq (dist_comm _ _))

theorem valid : Configuration outer holes := by
  constructor
  · rintro _ ⟨_, _, _, hi, hj, rfl, _⟩
    exact nested hi hj
  · intro D hD E hE hne
    apply disjoint_left.mpr
    intro x hx hy
    have h := separated hD hE hne hx hy
    rw [dist_self] at h
    exact (lt_min (by linarith [D.positive]) (by linarith [E.positive])).not_ge h

end TopologyByExample.CarpetHoles
