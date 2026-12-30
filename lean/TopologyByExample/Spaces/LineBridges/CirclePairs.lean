/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LineBridges.Tour

/-!
# Distinct pairs of circles along a dense row

Between two consecutive requests the larger circle index records
the intervening inserted point. The smaller index determines
which of its two neighbours was used.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace BridgedEarring

/-- The circle carrying the nth mark. -/
def circle (n : ℕ) : ℕ := (visit n).1

/-- The two circles carrying the marks of the nth bridge. -/
def ends (n : ℕ) : Set ℕ := {circle n, circle (n + 1)}

theorem separate (n : ℕ) : circle n ≠ circle (n + 1) := by
  obtain ⟨k, rfl | rfl⟩ := parity n
  · rw [circle, circle, even, odd]
    change request k ≠ k + 2
    have := request_le k
    omega
  rw [circle, circle, odd, show 2 * k + 1 + 1 = 2 * (k + 1) by omega, even]
  change k + 2 ≠ request (k + 1)
  have := request_le (k + 1)
  omega

theorem ends_eq (n : ℕ) : ends n = {request ((n + 1) / 2), n / 2 + 2} := by
  obtain ⟨k, rfl | rfl⟩ := parity n
  · rw [ends, circle, circle, even, odd, show (2 * k + 1) / 2 = k by omega,
      show 2 * k / 2 = k by omega]
    rfl
  rw [ends, circle, circle, odd, show (2 * k + 1) / 2 = k by omega,
    show 2 * k + 1 + 1 = 2 * (k + 1) by omega, even, show 2 * (k + 1) / 2 = k + 1 by omega]
  exact pair_comm _ _

/-- Any bridge has a circle not used by any given different bridge. -/
theorem other_circle {m n : ℕ} (h : m ≠ n) : ∃ i ∈ ends m, i ∉ ends n := by
  by_contra! hc
  rw [ends_eq, ends_eq] at hc
  have h₁ := hc _ (mem_insert _ _)
  have h₂ := hc (m / 2 + 2) (by simp)
  simp only [mem_insert_iff, mem_singleton_iff] at h₁ h₂
  have := request_le ((m + 1) / 2)
  have := request_le ((n + 1) / 2)
  have := request_parity ((m + 1) / 2)
  have := request_parity ((n + 1) / 2)
  omega

end BridgedEarring

end TopologyByExample.LineBridges
