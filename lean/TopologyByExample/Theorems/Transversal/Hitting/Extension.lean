/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.AllArrays
public import TopologyByExample.Theorems.Transversal.Hitting.Classification
public import TopologyByExample.Theorems.Transversal.Hitting.Hull

/-!
# Ideal laws and extension of a pair of row ideals

Closure below the bounding number implies the ideal laws, even if the
original family is empty. For the graph construction one only needs to
avoid branches from the second ideal, since the third can be enlarged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation Triple

variable {B H T : Set (Set ℕ)}

/-- Double orthogonal closure on families of size at most two suffices. -/
theorem ClosedBelowBounding.weakLaw (h : ClosedBelowBounding B) : WeakLaw B where
  lower := by
    intro s t hs ht
    refine h {t} (singleton_subset_iff.mpr ht)
      ((finite_singleton t).lt_aleph0.trans aleph0_lt_boundingNumber) ?_
    intro u hu
    rw [inter_comm]
    exact (hu t (mem_singleton t)).subset (inter_subset_inter Subset.rfl hs)
  union := by
    intro s t hs ht
    refine h {s, t} (insert_subset hs (singleton_subset_iff.mpr ht))
      (((finite_singleton t).insert s).lt_aleph0.trans aleph0_lt_boundingNumber) ?_
    intro u hu
    rw [inter_comm, inter_union_distrib_left]
    exact (hu s (mem_insert _ _)).union (hu t (mem_insert_of_mem _ (mem_singleton _)))
  finite := by
    intro s hs
    refine h ∅ (empty_subset B) (finite_empty.lt_aleph0.trans aleph0_lt_boundingNumber) ?_
    exact fun _ _ ↦ hs.subset inter_subset_left

/-- There are no ideal hypotheses on the input. -/
theorem rowHull.weakLaw (I : Set (Set ℕ)) : WeakLaw (rowHull I) :=
  (closed I).weakLaw

namespace RowGraphs

variable {G : (ℕ → ℕ) → Set (Set ℕ)}

/-- The last ideal need not enter the branch condition. -/
theorem display_of_middle (hn : Nested B H T)
    (hl : ∀ f, orth (orth (G f)) ⊆ B)
    (hb : ∀ E ∈ B, ∃ g : ℕ → ℕ, ∀ f, {n ∈ E | g n < f n} ∈ orth (orth (G f)))
    (hh : AvoidsBranches G H) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Displays x B H T := by
  have hn' : Nested B H H := ⟨hn.cofinite, hn.infinite, hn.infinite, hn.first, Subset.rfl⟩
  obtain ⟨_, _, _, -, hd⟩ := display_of_avoid hn' hl hb hh hh
  obtain ⟨_, p⟩ := of_display hd
  exact presents_iff.mp (p.enlarge hn.hit hn.second)

/-- Selection separately for each test family gives the required avoidance. -/
theorem display_of_selections (hn : Nested B H T)
    (hl : ∀ f, orth (orth (G f)) ⊆ B)
    (hb : ∀ E ∈ B, ∃ g : ℕ → ℕ, ∀ f, {n ∈ E | g n < f n} ∈ orth (orth (G f)))
    (hs : ∀ f, ∀ r : ℕ → Set ℕ, (∀ n, r n ∈ orth (G f) ∧ (r n).Infinite) →
      ∃ A ∈ orth (G f), {n | (r n ∩ A).Nonempty}.Infinite) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Displays x B H T :=
  display_of_middle hn hl hb fun f _ h ↦
    avoid_branches_of_selection (hs f) ((hl f).trans hn.first) hn.infinite h

end RowGraphs

end TopologyByExample.Alpha
