/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.AlmostDisjointnessPrinciples

/-!
# Almost disjoint copies of the natural numbers

Reserve zero for a common limit. Below the bounding number, given
infinite subsets of distinct copies, we can thin them so that each
copy misses every sufficiently late thinning.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Reduction

open CardinalCharacteristics

/-- Copies of ℕ in the positive integers with pairwise finite intersections. -/
structure Branches (I : Type) where
  /-- The inclusion of a copy. -/
  code : I → ℕ → ℕ
  /-- Points in the same copy have distinct codes. -/
  inj : ∀ i, Injective (code i)
  /-- Zero is reserved for the apex. -/
  zero : ∀ i, 0 ∉ range (code i)
  /-- Different copies have finite intersections. -/
  small : ∀ i j, i ≠ j → (range (code i) ∩ range (code j)).Finite

variable {I : Type}

/-- The required copies exist for all index sets of size at most continuum. -/
theorem branches (hi : #I ≤ 𝔠) : Nonempty (Branches I) := by
  obtain ⟨b, hb, hd⟩ := AlmostDisjointnessPrinciples.exists_ad_family_subset hi
    (Ioi_infinite (0 : ℕ))
  let e (i : I) := (hb i).2.natEmbedding (b i)
  let f (i : I) (n : ℕ) := (e i n).val
  have hr (i) : range (f i) ⊆ b i := range_subset_iff.mpr fun n ↦ (e i n).property
  exact ⟨f, fun i ↦ Subtype.val_injective.comp (e i).injective,
    fun i h ↦ (lt_irrefl 0) ((hb i).1 (hr i h)), fun i j hn ↦
      (show (b i ∩ b j).Finite from hd i j hn).subset (inter_subset_inter (hr i) (hr j))⟩

namespace Branches

variable (B : Branches I)

/-- Below 𝔟 thin infinite sets in distinct copies. Each fixed copy
then misses the whole tail of the sequence of thinnings. -/
theorem thin (hi : #I < boundingNumber) {u : ℕ → I} (hu : Injective u)
    {s : ℕ → Set ℕ} (hs : ∀ n, s n ⊆ range (B.code (u n))) (hin : ∀ n, (s n).Infinite) :
    ∃ t : ℕ → Set ℕ, (∀ n, t n ⊆ s n) ∧ (∀ n, (t n).Infinite) ∧
      (∀ n, t n ⊆ Ioi n) ∧ ∀ i, ∀ᶠ n in atTop, Disjoint (range (B.code i)) (t n) := by
  have bounds (i : I) (n : ℕ) :
      ∃ k, i ≠ u n → ∀ m ∈ range (B.code i) ∩ s n, m ≤ k := by
    by_cases h : i = u n
    · exact ⟨0, fun he ↦ (he h).elim⟩
    obtain ⟨k, hk⟩ := ((B.small i (u n) h).subset (inter_subset_inter Subset.rfl (hs n))).bddAbove
    exact ⟨k, fun _ _ hm ↦ hk hm⟩
  choose f hf using bounds
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt
    (mk_range_le.trans_lt hi : #(range f) < boundingNumber)
  refine ⟨fun n ↦ s n \ Iic (max n (g n)), fun _ ↦ sdiff_subset,
    fun n ↦ (hin n).sdiff (finite_Iic _), fun n m h ↦
      (le_max_left n (g n)).trans_lt (lt_of_not_ge (show ¬m ≤ max n (g n) from h.2)), fun i ↦ ?_⟩
  have he : ∀ᶠ n in atTop, i ≠ u n := by
    have h := ((finite_singleton i).preimage hu.injOn).eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at h
    exact h.mono fun _ h' ↦ Ne.symm h'
  filter_upwards [he, hg (f i) (mem_range_self i)] with n hn hle
  exact disjoint_left.mpr fun m hm ht ↦ ht.2 ((hf i n hn m ⟨hm, ht.1⟩).trans
    (hle.trans (le_max_right _ _)))

end Branches

end TopologyByExample.Alpha.Transversal.Reduction
