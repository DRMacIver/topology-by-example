/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Forced

/-!
# The finite-support points of Cantor space

All single-digit perturbations used in the obstruction to a compact lift
stay inside this countable set of points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps.Restriction

open scoped OnePoint

/-- Binary sequences with finite support. -/
def short : Set Bits := {x | ∃ N : ℕ, ∀ n ≥ N, x n ≠ true}

theorem short_countable : short.Countable := by
  let f (s : Finset ℕ) : Bits := (s : Set ℕ).boolIndicator
  apply (countable_range f).mono
  rintro x ⟨N, hn⟩
  have hs : {n | x n = true}.Finite := (finite_Iio N).subset
    fun n h ↦ lt_of_not_ge fun he ↦ hn n he h
  refine ⟨hs.toFinset, ?_⟩
  funext n
  apply Bool.eq_iff_iff.mpr
  unfold f
  rw [← Set.mem_iff_boolIndicator]
  exact hs.mem_toFinset

theorem short_turn {x : Bits} (hx : x ∈ short) (n : ℕ) : turn x n ∈ short := by
  obtain ⟨N, hn⟩ := hx
  refine ⟨N + n + 1, fun i hi ↦ ?_⟩
  rw [turn_eq (by omega)]
  exact hn i (by omega)

theorem short_of_finite {x : Bits} (hp : x ∈ plane) (hf : x ∉ frequent) : x ∈ short := by
  obtain ⟨N, hn⟩ := finite_even hf
  refine ⟨2 * N, fun n h ↦ ?_⟩
  obtain ⟨k, rfl | rfl⟩ : ∃ k, n = 2 * k ∨ n = 2 * k + 1 := ⟨n / 2, by omega⟩
  · exact hn k (by omega)
  · exact hp k

theorem core_short {L : Set (Bits × Height)} : core L ⊆ short :=
  fun _ h ↦ short_of_finite h.1 h.2.1

end TopologyByExample.MichaelMaps.Restriction
