/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.Choices
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Boundedness and eventual difference as the two extreme tests

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

variable {F : Set (ℕ → ℕ)} {E : Set ℕ}

/-- Bounds on the omitted choices are exactly bounds for the restrictions. -/
theorem permits_cofinite (F : Set (ℕ → ℕ)) : permits .cofinite F = bounded F := by
  ext E
  constructor
  · rintro ⟨S, hs, he⟩
    have hex (n : ℕ) (hn : n ∈ E) : ∃ b : ℕ, ∀ k ∉ S n, k < b := by
      obtain ⟨m, hm⟩ := (show (univ \ S n).Finite from he n hn).bddAbove
      exact ⟨m + 1, fun k hk ↦ Nat.lt_succ_of_le (hm ⟨trivial, hk⟩)⟩
    choose! g hg using hex
    refine ⟨g, fun f hf ↦ (hs f hf).subset ?_⟩
    rintro n ⟨hn, h⟩
    obtain ⟨k, hm⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_zero_of_lt h)
    rw [hm] at h
    exact ⟨k, Classical.byContradiction fun h' ↦
      (Nat.le_of_lt_succ h).not_gt (hg n hn k h'), hm⟩
  rintro ⟨g, hg⟩
  refine ⟨fun n ↦ {k | n ∈ E ∧ g n ≤ k}, fun f hf ↦ (hg f hf).subset ?_, ?_⟩
  · rintro n ⟨k, ⟨hn, hk⟩, he⟩
    exact ⟨hn, he.symm ▸ Nat.lt_succ_of_le hk⟩
  intro n hn
  exact (finite_Iio (g n)).subset fun _ h ↦ lt_of_not_ge fun hk ↦ h.2 ⟨hn, hk⟩

/-- On the indicated labels some positive function is eventually different
from every member of the family. -/
theorem permits_hit_iff :
    E ∈ permits .hit F ↔ ∃ g : ℕ → ℕ, ∀ f ∈ F, {n ∈ E | f n = g n + 1}.Finite := by
  constructor
  · rintro ⟨S, hs, he⟩
    have hex (n : ℕ) (hn : n ∈ E) : (S n).Nonempty :=
      (show (univ ∩ S n).Nonempty from he n hn).mono inter_subset_right
    choose! g hg using hex
    exact ⟨g, fun f hf ↦ (hs f hf).subset fun n h ↦ ⟨g n, hg n h.1, h.2⟩⟩
  rintro ⟨g, hg⟩
  refine ⟨fun n ↦ {k | n ∈ E ∧ k = g n}, fun f hf ↦ (hg f hf).subset ?_, ?_⟩
  · rintro n ⟨k, ⟨hn, rfl⟩, he⟩
    exact ⟨hn, he⟩
  exact fun n hn ↦ ⟨g n, trivial, hn, rfl⟩

end RowGraphs

end TopologyByExample.Alpha
