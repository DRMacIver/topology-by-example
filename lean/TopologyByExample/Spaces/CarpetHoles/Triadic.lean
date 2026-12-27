/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetHoles.Domain
import Mathlib.Tactic.Linarith

/-!
# Peripheral points and triadic coordinates

Every peripheral point has a coordinate with denominator a power of three. A
convenient nonperipheral point is the pair of quarters, as deleting one ternary
digit interchanges a quarter with three quarters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetHoles

open Metric CarpetPlane CarpetPolygon MengerCells

/-- A scalar on the ternary grid of the indicated depth. -/
def triadic (n : ℕ) (t : ℝ) : Prop := ∃ k : ℤ, t * (3 : ℝ) ^ n = k

variable {x : P} {t : ℝ} {n i : ℕ}

theorem triadic_zero (h : triadic 0 t) (ht : 0 ≤ t ∧ t ≤ 1) : t = 0 ∨ t = 1 := by
  obtain ⟨k, hk⟩ := h
  simp only [pow_zero, mul_one] at hk
  rw [hk] at ht ⊢
  have hk₀ : 0 ≤ k := by exact_mod_cast ht.1
  have hk₁ : k ≤ 1 := by exact_mod_cast ht.2
  have he : k = 0 ∨ k = 1 := by omega
  rcases he with rfl | rfl <;> simp

private theorem endpoint (h : |t - mid n i| = (1 / 2) / scale n) : triadic (n + 1) t := by
  have hs := span_iff.mp h.le
  have hc : ¬cut n i t := fun he ↦ h.not_lt (cut_iff.mpr he)
  rcases hs.1.eq_or_lt with h₁ | h₁
  · exact ⟨3 * (i : ℤ) + 1, by push_cast; exact h₁.symm⟩
  · have h₂ := hs.2.eq_or_lt.resolve_right (fun e ↦ hc ⟨h₁, e⟩)
    exact ⟨3 * (i : ℤ) + 2, by push_cast; exact h₂⟩

theorem outer_end (hx : x ∈ outer.rim) : triadic 0 x.1 ∨ triadic 0 x.2 := by
  have h₁ := outer_iff.mp (outer.rim_subset hx)
  have h₂ : x ∉ outer.hole := (show x ∈ outer.disk \ outer.hole by rwa [outer.disk_sdiff]).2
  rw [inside_iff] at h₂
  by_cases h : 0 < x.1 ∧ x.1 < 1
  · right
    rcases h₁.2.2.1.eq_or_lt with h' | h'
    · exact ⟨0, by simp [← h']⟩
    exact ⟨1, by simp [h₁.2.2.2.eq_or_lt.resolve_right fun he ↦ h₂ ⟨h.1, h.2, h', he⟩]⟩
  · left
    rcases h₁.1.eq_or_lt with h' | h'
    · exact ⟨0, by simp [← h']⟩
    exact ⟨1, by simp [h₁.2.1.eq_or_lt.resolve_right fun he ↦ h ⟨h', he⟩]⟩

theorem peripheral_triadic (h : peripheral x) : ∃ n, triadic n x.1 ∨ triadic n x.2 := by
  rcases h with h | ⟨_, ⟨n, i, j, _, _, rfl, _⟩, hx⟩
  · exact ⟨0, outer_end h⟩
  rw [Square.rim, mem_sphere, dist_eq_max] at hx
  refine ⟨n + 1, ?_⟩
  rcases max_choice |x.1 - mid n i| |x.2 - mid n j| with h | h
  · exact Or.inl (endpoint (i := i) (h.symm.trans hx))
  · exact Or.inr (endpoint (i := j) (h.symm.trans hx))

/-- The distinguished nonperipheral point. -/
def p : P := (1 / 4, 1 / 4)

private theorem quarter (n : ℕ) : ¬middle n (1 / 4) ∧ ¬middle n (3 / 4) := by
  induction n with
  | zero =>
    rw [middle_zero (by norm_num), middle_zero (by norm_num)]
    norm_num
  | succ n ih =>
    have h₁ := middle_succ n 0 (by norm_num : (0 : ℝ) ≤ 3 / 4)
    have h₂ := middle_succ n 2 (by norm_num : (0 : ℝ) ≤ 1 / 4)
    norm_num at h₁ h₂
    exact ⟨mt h₁.mp ih.2, mt h₂.mp ih.1⟩

theorem p_mem : p ∈ carpet :=
  ⟨by norm_num [p], fun n h ↦ (quarter n).1 h.1⟩

private theorem quarter_not_triadic (n : ℕ) : ¬triadic n (1 / 4) := by
  rintro ⟨k, hk⟩
  have h : (3 : ℝ) ^ n = 4 * k := by linarith
  have h' : (3 : ℤ) ^ n = 4 * k := by exact_mod_cast h
  obtain ⟨m, hm⟩ := (show Odd ((3 : ℤ) ^ n) from (show Odd (3 : ℤ) from ⟨1, rfl⟩).pow)
  omega

theorem p_ordinary : ¬peripheral p := by
  intro h
  obtain ⟨n, hn⟩ := peripheral_triadic h
  exact hn.elim (quarter_not_triadic n) (quarter_not_triadic n)

end TopologyByExample.CarpetHoles
