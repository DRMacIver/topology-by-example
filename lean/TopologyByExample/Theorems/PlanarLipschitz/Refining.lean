/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Progression
import Mathlib.Tactic.Linarith

/-!
# Building long successions of scales backwards

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {s t R : ℝ} {n : ℕ}

/-- The scale t starts a controlled progression with n entries at most R. -/
def Admissible (K : Set ℂ) (f : ℂ → ℂ) (R : ℝ) (n : ℕ) (t : ℝ) : Prop :=
  ∃ r : ℕ → ℝ, Scales K f r ∧ t = r 0 ∧ ∀ i < n, r i ≤ R

theorem Admissible.pos (h : Admissible K f R n t) : 0 < t := by
  obtain ⟨r, hs, rfl, _⟩ := h
  exact hs.start

/-- A single modulus estimate at a smaller scale suffices to prepend it. -/
theorem Admissible.prepend (h : Admissible K f R n t) (hp : 0 < s) (hs : s ≤ R)
    (hd : 2 * s ≤ t) (hc : ∀ x ∈ K, ∀ y ∈ K, dist x y < 4 * s → dist (f x) (f y) ≤ t) :
    Admissible K f R (n + 1) s := by
  obtain ⟨r, hr, rfl, hb⟩ := h
  let u (i : ℕ) : ℝ := Nat.casesOn (motive := fun _ ↦ ℝ) i s r
  refine ⟨u, ⟨hp, ?_, ?_⟩, rfl, ?_⟩
  · rintro (_ | i)
    · exact hd
    exact hr.grow i
  · rintro (_ | i)
    · exact hc
    exact hr.control i
  rintro (_ | i) hi
  · exact hs
  exact hb i (Nat.lt_of_succ_lt_succ hi)

/-- One can always begin at any prescribed positive scale below the bound.
Use a progression above the diameter for the subsequent entries. -/
theorem admissible_one (hk : IsCompact K) (hm : MapsTo f K K) (ht : 0 < t) (hs : t ≤ R) :
    Admissible K f R 1 t := by
  let B := diam K + 2 * t
  have hd : diam K ≤ B := le_add_of_nonneg_right (by linarith)
  have hb : 0 < B := add_pos_of_nonneg_of_pos diam_nonneg (by linarith)
  have h (x : ℂ) (hx : x ∈ K) (y : ℂ) (hy : y ∈ K) : dist (f x) (f y) ≤ B :=
    (dist_le_diam_of_mem hk.isBounded (hm hx) (hm hy)).trans hd
  have ha : Admissible K f R 0 B := by
    refine ⟨fun i ↦ 2 ^ i * B, ⟨by rwa [pow_zero, one_mul], ?_, ?_⟩,
      by simp, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
    · intro i
      rw [pow_succ', mul_assoc]
    intro i x hx y hy _
    exact (h x hx y hy).trans (le_mul_of_one_le_left hb.le (one_le_pow₀ one_le_two))
  exact ha.prepend ht hs (le_add_of_nonneg_left diam_nonneg) fun x hx y hy _ ↦ h x hx y hy

/-- Uniform continuity allows arbitrarily many scales, with an initial
radius that may decrease as their number increases. -/
theorem many_scales (hk : IsCompact K) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (hR : 0 < R) (n : ℕ) : ∃ t, Admissible K f R (n + 1) t := by
  induction n with
  | zero => exact ⟨R, admissible_one hk hm hR le_rfl⟩
  | succ n ih =>
    obtain ⟨t, ht⟩ := ih
    obtain ⟨d, hd, hc⟩ := uniformContinuousOn_iff.mp
      (hk.uniformContinuousOn_of_continuous hf) _ ht.pos
    let s := min R (min (d / 4) (t / 2))
    have hs : 0 < s := lt_min hR (lt_min (by linarith) (by linarith [ht.pos]))
    have hs' : s ≤ min (d / 4) (t / 2) := min_le_right _ _
    refine ⟨s, ht.prepend hs (min_le_left _ _) (by linarith [hs'.trans (min_le_right _ _)]) ?_⟩
    exact fun x hx y hy h ↦ (hc _ hx _ hy (by linarith [hs'.trans (min_le_left _ _)])).le

end TopologyByExample.PlanarLipschitz
