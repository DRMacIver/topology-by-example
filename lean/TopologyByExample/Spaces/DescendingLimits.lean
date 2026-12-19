/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise

/-!
# A descending chain of limits

The isolated points converge to each member of a chain of limits.
Every two disjoint closed sets have an open member, yet one diagonal
neighbourhood admits no diagonal neighbourhood as a square root.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.DescendingLimits

/-- A sequence with countably many limits. -/
inductive Space
  /-- An isolated term. -/
  | x (n : ℕ)
  /-- A limit point. -/
  | p (i : ℕ)

open Space

instance : Nontrivial Space := ⟨x 0, p 0, by simp⟩

instance : Countable Space := by
  apply countable_univ_iff.mp
  refine ((countable_range x).union (countable_range p)).mono ?_
  rintro (n | i) _
  · exact Or.inl (mem_range_self n)
  exact Or.inr (mem_range_self i)

instance : TopologicalSpace Space where
  IsOpen U := ∀ i, p i ∈ U → (∀ j ≤ i, p j ∈ U) ∧ ∀ᶠ n in atTop, x n ∈ U
  isOpen_univ := fun _ _ ↦ ⟨fun _ _ ↦ trivial, .of_forall fun _ ↦ trivial⟩
  isOpen_inter U V hu hv i hi :=
    ⟨fun j h ↦ ⟨(hu i hi.1).1 j h, (hv i hi.2).1 j h⟩,
      (hu i hi.1).2.and (hv i hi.2).2⟩
  isOpen_sUnion S hs := by
    rintro i ⟨U, hu, hi⟩
    exact ⟨fun j h ↦ mem_sUnion_of_mem ((hs U hu i hi).1 j h) hu,
      (hs U hu i hi).2.mono fun _ h ↦ mem_sUnion_of_mem h hu⟩

private theorem closed_tail {F : Set Space} (h : IsClosed F) {i : ℕ}
    (hi : p i ∈ F) {j : ℕ} (hij : i ≤ j) : p j ∈ F :=
  by_contra fun hn ↦ (h.isOpen_compl j hn).1 i hij hi

instance : NormalSpace Space where
  normal F G hf hg hd := by
    by_cases h : ∃ i, p i ∈ F
    · obtain ⟨i, hi⟩ := h
      have ho : IsOpen G := fun j hj ↦ False.elim (disjoint_left.mp hd
        (closed_tail hf hi (le_max_left i j)) (closed_tail hg hj (le_max_right i j)))
      exact ⟨Gᶜ, G, hg.isOpen_compl, ho, hd.subset_compl_right, Subset.rfl, disjoint_compl_left⟩
    have ho : IsOpen F := fun i hi ↦ (h ⟨i, hi⟩).elim
    exact ⟨F, Fᶜ, ho, hf.isOpen_compl, Subset.rfl, hd.subset_compl_left, disjoint_compl_right⟩

private def basic (i : ℕ) : Set Space := {q | match q with
  | x n => i ≤ n
  | p j => j ≤ i}

private theorem open_basic (i : ℕ) : IsOpen (basic i) :=
  fun _ h ↦ ⟨fun _ hj ↦ hj.trans h, eventually_ge_atTop i⟩

private def R (y z : Space) := ∃ i, y ∈ basic i ∧ z ∈ basic i

private theorem diagonal : DiagonalNeighbourhood R := by
  rintro (n | n)
  all_goals exact ⟨basic n, open_basic n, show n ≤ n from le_rfl,
    fun _ hy _ hz ↦ ⟨n, hy, hz⟩⟩

/-- Every square of a diagonal neighbourhood contains a pair missed by the
union of the squares of the basic open sets. -/
theorem not_strong : ¬ StronglyCollectionwiseNormalSpace Space := by
  intro h
  obtain ⟨S, hs, hr⟩ := h.root R diagonal
  obtain ⟨U, hu, hp, hU⟩ := hs (p 0)
  obtain ⟨n, hn⟩ := (hu 0 hp).2.exists
  obtain ⟨V, hv, hq, hV⟩ := hs (p (n + 1))
  obtain ⟨i, hi, hj⟩ := hr _ _ _ (hV _ hq _ ((hv _ hq).1 0 (Nat.zero_le _))) (hU _ hp _ hn)
  exact (Nat.lt_succ_self n).not_ge ((show n + 1 ≤ i from hi).trans hj)

end TopologyByExample.DescendingLimits
