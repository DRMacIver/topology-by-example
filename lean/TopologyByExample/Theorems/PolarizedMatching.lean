/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Combinatorics.Hall.Basic

/-!
# Two disjoint choices of witnesses

Assign independent indices to two copies of every finite set, using
Hall's theorem and the numerical lower bound on their sizes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.PolarizedCovers

/-- From a set of at least 2n+2 indices at stage n one may reserve two
indices, one in each part of a fixed partition. -/
theorem matching (T : ℕ → Finset ℕ) (ht : ∀ i, 2 * i + 2 ≤ (T i).card) :
    ∃ I : Set ℕ, ∀ i, (∃ a ∈ I, a ∈ T i) ∧ ∃ b ∈ Iᶜ, b ∈ T i := by
  let S (n : ℕ) := T (n / 2)
  have hall (s : Finset ℕ) : s.card ≤ (s.biUnion S).card := by
    rcases s.eq_empty_or_nonempty with rfl | hs
    · simp
    let m := s.max' hs
    have hs' : s ⊆ Finset.range (m + 1) := fun _ hi ↦
      Finset.mem_range.mpr (Nat.lt_succ_of_le (s.le_max' _ hi))
    have hm : S m ⊆ s.biUnion S := fun _ hi ↦
      Finset.mem_biUnion.mpr ⟨m, s.max'_mem hs, hi⟩
    calc
      s.card ≤ (Finset.range (m + 1)).card := Finset.card_le_card hs'
      _ = m + 1 := Finset.card_range _
      _ ≤ 2 * (m / 2) + 2 := by omega
      _ ≤ (S m).card := ht _
      _ ≤ (s.biUnion S).card := Finset.card_le_card hm
  obtain ⟨f, hf, hm⟩ := (Finset.all_card_le_biUnion_card_iff_exists_injective S).mp hall
  refine ⟨range (fun j ↦ f (2 * j)), fun i ↦ ⟨⟨_, mem_range_self i, ?_⟩, f (2 * i + 1), ?_, ?_⟩⟩
  · simpa only [S, show 2 * i / 2 = i by omega] using hm (2 * i)
  · rintro ⟨j, hj⟩
    have : 2 * j = 2 * i + 1 := hf hj
    omega
  · simpa only [S, show (2 * i + 1) / 2 = i by omega] using hm (2 * i + 1)

end TopologyByExample.PolarizedCovers
