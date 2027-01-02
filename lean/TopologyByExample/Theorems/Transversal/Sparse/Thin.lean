/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sparse.Blocks
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.SparseTwin009
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Order.Interval.Set.Infinite

/-!
# Defeating fewer than 𝔟 old generators

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sparse

open TopologyByExample.Alpha.Matrix

open Filter
open Cardinal hiding univ
open CardinalCharacteristics

/-- Thin the given infinite sets to defeat all the old generators at
once. Each old generator is allowed to meet finitely many of the
given sets in infinite sets. -/
theorem thin_rows {I : Type} (hi : #I < boundingNumber) (G : I → Set D)
    {s : ℕ → Set D} (hs : ∀ n, (s n).Infinite)
    (hf : ∀ i, ∀ᶠ n in atTop, (s n ∩ G i).Finite) :
    ∃ t : ℕ → Set D, Pairwise (Disjoint on t) ∧
      (∀ n, t n ⊆ s n ∧ (t n).Infinite) ∧ ∀ i, Few t (G i) := by
  classical
  obtain ⟨a, ha, hm⟩ := choose_distinct (fun n ↦ s (Nat.unpair n).1) fun _ ↦ hs _
  let u (n k : ℕ) := a (Nat.pair n k)
  have hu (n) : Injective (u n) := fun _ _ e ↦ (Nat.pair_eq_pair.mp (ha e)).2
  have he (n k) : u n k ∈ s n := by simpa only [u, Nat.unpair_pair] using hm (Nat.pair n k)
  choose! b hb using fun i n (h : (s n ∩ G i).Finite) ↦ (h.preimage (hu n).injOn).bddAbove
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt ((mk_range_le (f := b)).trans_lt hi)
  let t (n) := u n '' Ioi (g n)
  refine ⟨t, ?_, fun n ↦ ⟨image_subset_iff.mpr (fun _ _ ↦ he _ _),
    (Ioi_infinite _).image (hu n).injOn⟩, fun i ↦ few_of_disjoint ?_⟩
  · intro n m hnm
    apply disjoint_left.mpr
    rintro _ ⟨k, -, rfl⟩ ⟨l, -, hl⟩
    exact hnm (Nat.pair_eq_pair.mp (ha hl.symm)).1
  filter_upwards [hf i, hg _ (mem_range_self i)] with n hn h
  apply disjoint_left.mpr
  rintro _ ⟨k, hk, rfl⟩ h'
  exact (show g n < k from hk).not_ge ((hb i n hn ⟨he n k, h'⟩).trans h)

end TopologyByExample.Alpha.Transversal.Sparse
