/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen 4.S.no_infinite_all_sizes_homogeneous: no infinite set is homogeneous for every size

This unnumbered passage of the overture asks whether some infinite set is homogeneous for every
`n` at once, for a two-colouring of the finite subsets of `ω`, and answers no. The explicit colouring
gives a non-empty finite set the colour red (0) when it is large and blue (1) otherwise. For an
infinite `I` with least element `n`, the `(n + 1)`-element subsets of `I` take both colours. The
book leaves this verification to the reader; it is formalized here as a claim of the item. The
colouring is the local construction `redBlueColouring`, a total function on `Finset ℕ`. The empty
set, which the book does not colour, is given blue; this is harmless, since the emptiness of the set
makes it non-large.

The claim that no infinite set is homogeneous for all sizes at once is stated as a corollary of the
dichromatic claim. No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

-- LOCAL DEF
open Classical in
/-- Halbeisen 4.S.no_infinite_all_sizes_homogeneous (local construction). The two-colouring of the
finite subsets of `ω` used in the passage: a set is red (`0`) when it is large, and blue (`1`)
otherwise. Only its values on non-empty finite sets are described by the book. new. -/
noncomputable def redBlueColouring (x : Finset ℕ) : Fin 2 :=
  if IsLarge (x : Set ℕ) then 0 else 1

/-- Halbeisen 4.S.no_infinite_all_sizes_homogeneous. For an infinite `I ⊆ ω` whose least element is
`n`, the `(n + 1)`-element subsets of `I` receive both colours under `redBlueColouring`. -/
theorem dichromatic_finSubsets_succ_of_isLeast (I : Set ℕ) (hI : I.Infinite) (n : ℕ)
    (hn : IsLeast I n) :
    ∃ x ∈ finSubsets I (n + 1), ∃ y ∈ finSubsets I (n + 1),
      redBlueColouring x ≠ redBlueColouring y := by
  have hA : (I \ Set.Iic n).Infinite := hI.sdiff (Set.finite_Iic n)
  obtain ⟨s, hs, hscard⟩ := hA.exists_subset_card_eq (n + 1)
  obtain ⟨t, ht, htcard⟩ := hA.exists_subset_card_eq n
  have hgt : ∀ z ∈ I \ Set.Iic n, n < z := fun z hz => not_le.mp hz.2
  have hnt : n ∉ t := fun h => lt_irrefl n (hgt n (ht h))
  have hxcard : (insert n t).card = n + 1 := by
    rw [Finset.card_insert_of_notMem hnt, htcard]
  have hxmem : insert n t ∈ finSubsets I (n + 1) := by
    refine ⟨?_, hxcard⟩
    intro z hz
    rw [Finset.coe_insert, Set.mem_insert_iff] at hz
    rcases hz with rfl | hz
    · exact hn.1
    · exact (ht hz).1
  have hymem : s ∈ finSubsets I (n + 1) := ⟨fun z hz => (hs hz).1, hscard⟩
  have hxL : IsLarge ((insert n t : Finset ℕ) : Set ℕ) := by
    rw [isLarge_coe_finset_iff]
    refine ⟨n, Finset.mem_insert_self _ _, ?_, ?_⟩
    · intro z hz
      rw [Finset.mem_insert] at hz
      rcases hz with rfl | hz
      · exact le_rfl
      · exact (hgt z (ht hz)).le
    · rw [hxcard]
      omega
  have hyL : ¬ IsLarge (s : Set ℕ) := by
    rw [isLarge_coe_finset_iff]
    rintro ⟨m, hm, _, hlt⟩
    have := hgt m (hs hm)
    omega
  have hxc : redBlueColouring (insert n t) = 0 := by
    simp only [redBlueColouring, hxL, ↓reduceIte]
  have hyc : redBlueColouring s = 1 := by
    simp only [redBlueColouring, hyL, ↓reduceIte]
  exact ⟨insert n t, hxmem, s, hymem, by rw [hxc, hyc]; decide⟩

/-- Halbeisen 4.S.no_infinite_all_sizes_homogeneous. No infinite `I ⊆ ω` is homogeneous for
`redBlueColouring` on all of its `n`-element subsets, for every `n ∈ ω` at once. -/
theorem not_exists_infinite_all_sizes_homogeneous :
    ¬ ∃ I : Set ℕ, I.Infinite ∧ ∀ m : ℕ, IsHomogeneous redBlueColouring m I := by
  rintro ⟨I, hI, hhom⟩
  have hmem : sInf I ∈ I := Nat.sInf_mem hI.nonempty
  obtain ⟨c, hc⟩ : ∃ c, ∀ x ∈ finSubsets I (sInf I + 1), redBlueColouring x = c :=
    hhom (sInf I + 1)
  obtain ⟨x, hx, y, hy, hxy⟩ :=
    dichromatic_finSubsets_succ_of_isLeast I hI (sInf I) ⟨hmem, fun z hz => Nat.sInf_le hz⟩
  exact hxy ((hc x hx).trans (hc y hy).symm)

end Halbeisen
