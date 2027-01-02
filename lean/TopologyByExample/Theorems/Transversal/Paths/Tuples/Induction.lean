/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Paths.Tuples.Codes
import TopologyByExample.Theorems.Transversal.Paths.Tuples.Capture
import TopologyByExample.Theorems.Transversal.Paths.Tuples.Growth
import all TopologyByExample.Theorems.SparseTwin009

/-!
# An induction on the number of free coordinates

At an assignment the labels outside the compact set of centres
are already controlled by a single cutoff. A centre with valid
labels extends the assignment by one coordinate and one of fewer
than 𝔟 possible indices. Combine the cutoffs for those extensions
with the local one.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.Transversal.Paths.Tuples

open CardinalCharacteristics ScaleSets

variable {I : Type} {f : BoundingIndex → ℕ → ℕ}

private theorem add_match {a : Assignment I} {z : I → Path} {j : I} {i : BoundingIndex}
    (hm : Matches f a z) (he : z j = code f i) : Matches f (insert (j, i) a) z := by
  intro k b hb
  rcases mem_insert_iff.mp hb with h | h
  · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    exact he
  exact hm k b h

variable [Finite I]

private theorem fewer_free {a : Assignment I} {j : I} (hj : j ∈ free a) (i : BoundingIndex) :
    (free (insert (j, i) a)).ncard < (free a).ncard := by
  refine ncard_lt_ncard ?_ (toFinite _)
  refine ⟨fun _ hk b hb ↦ hk b (mem_insert_of_mem _ hb), ?_⟩
  exact fun h ↦ h hj i (mem_insert _ _)

private theorem combine {t : BoundingIndex} (g : I → Iio t → ℕ → ℕ) :
    ∃ G, ∀ j i, g j i ≤ᶠ[atTop] G := by
  choose b hb using fun j ↦ BoundingScale.bounded_history t (g j)
  obtain ⟨G, hG⟩ := isEventuallyBounded_of_countable (countable_range b)
  exact ⟨G, fun j i ↦ (hb j _ (mem_range_self i)).trans (hG _ (mem_range_self j))⟩

variable {s : ℕ → Set (I → D)}

private theorem exclude_aux (hf : Scale f) (hs : ∀ r, BoundedTuples f (s r))
    (hn : ¬∃ A, BoundedTuples f A ∧ {r | (s r ∩ A).Infinite}.Infinite)
    (u : (I → D) → ℕ) (n : ℕ) :
    ∀ a : Assignment I, (free a).ncard = n →
      ∃ g, ∀ z, Valid f z → Matches f a z → Excludes f s u g z := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro a ha
    obtain ⟨l, hl⟩ := exclude_noncentres f s u a
    obtain ⟨t, ht⟩ := early_index (J := free a) hf (closed_centres f s a)
      fun _ hz ↦ fresh hf hs hn hz
    choose g hg using fun (j : free a) (i : Iio t) ↦
      ih _ ((fewer_free j.property i.val).trans_eq ha) (insert (j.val, i.val) a) rfl
    obtain ⟨G, hG⟩ := combine g
    refine ⟨fun r ↦ max (l r) (G r), fun z hv hm ↦ ?_⟩
    by_cases hz : z ∈ centres f s a
    · obtain ⟨j, hj, i, hi, he⟩ := ht z hz hv
      apply (hg ⟨j, hj⟩ ⟨i, hi⟩ z hv (add_match hm he)).mono
      exact (hG ⟨j, hj⟩ ⟨i, hi⟩).trans (Eventually.of_forall fun _ ↦ le_max_right _ _)
    exact (hl z hm hz).mono (Eventually.of_forall fun _ ↦ le_max_left _ _)

/-- If there is no infinite capture, one cutoff excludes every possible
limiting label of a sequence of hits. -/
theorem exclude_all (hf : Scale f) (hs : ∀ r, BoundedTuples f (s r))
    (hn : ¬∃ A, BoundedTuples f A ∧ {r | (s r ∩ A).Infinite}.Infinite)
    (u : (I → D) → ℕ) : ∃ g, ∀ z, Valid f z → Excludes f s u g z := by
  obtain ⟨g, hg⟩ := exclude_aux hf hs hn u _ ∅ rfl
  exact ⟨g, fun z hv ↦ hg z hv fun j i hi ↦ (notMem_empty (j, i) hi).elim⟩

end TopologyByExample.Alpha.Transversal.Paths.Tuples
