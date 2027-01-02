/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Hitting.AvoidBranches
public import TopologyByExample.Theorems.Transversal.Hitting.Branches
public import TopologyByExample.Theorems.Transversal.Hitting.Labels

/-!
# Compatibility of three row ideals when the bounding number is the continuum

For a single array there are no additional restrictions on the last two
ideals in this case. More generally the same holds in ZFC for the double
orthogonal of a small family, in particular for the finite ideal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal.Separation

namespace RowGraphs

open TopologyByExample.Alpha.Matrix Triple

variable {B H T I : Set (Set ℕ)}

/-- A small family of tests for each graph suffices to prescribe both later ideals. -/
theorem SmallTests.display (h : SmallTests B) (hn : Nested B H T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Displays x B H T := by
  obtain ⟨G, hs, hb⟩ := h
  exact display_of_avoid hn (fun f ↦ (hs f).2) hb
    (fun f _ he ↦ avoid_branches (hs f).1 ((hs f).2.trans hn.first) hn.infinite he)
    (fun f _ he ↦ avoid_branches (hs f).1 ((hs f).2.trans (hn.first.trans hn.second)) hn.hit he)

/-- A second sufficient condition uses the fourth selection property for
infinite members of the orthogonal of a bipolar ideal. -/
theorem display_of_selection (hn : Nested B H T) (hb : Bipolar B)
    (hsel : ∀ r : ℕ → Set ℕ, (∀ n, r n ∈ orth B ∧ (r n).Infinite) →
      ∃ A ∈ orth B, {n | (r n ∩ A).Nonempty}.Infinite) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Displays x B H T := by
  have he : orth (orth B) = B := hb
  refine display_of_avoid (G := fun _ ↦ B) hn (fun _ ↦ he.subset) ?_
    (fun _ _ h ↦ avoid_branches_of_selection hsel (he.subset.trans hn.first) hn.infinite h)
    (fun _ _ h ↦ avoid_branches_of_selection hsel
      (he.subset.trans (hn.first.trans hn.second)) hn.hit h)
  intro E hE
  exact ⟨fun _ ↦ 0, fun _ ↦ he.symm ▸ hn.cofinite.lower (sep_subset _ _) hE⟩

/-- Under equality of the bounding number and the continuum this is an
exact criterion for realisation of a given triple in a single array. -/
theorem display_iff (hbc : boundingNumber = 𝔠) :
    (∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Displays x B H T) ↔
      Nested B H T ∧ ClosedBelowBounding B := by
  constructor
  · rintro ⟨_, _, _, -, h⟩
    exact ⟨h.nested, h.closed⟩
  rintro ⟨hn, hb⟩
  exact (smallTests_of_closed hbc hb).display hn

/-- A scale suffices for a hull with at most as many generators as scale elements. -/
theorem display_hull (hd : boundingNumber = dominatingNumber)
    (hi : #I ≤ boundingNumber) (hn : Nested (rowHull I) H T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧ Displays x (rowHull I) H T :=
  (smallTests_hull hd hi).display hn

/-- For a small family no cardinal assumption is needed. -/
theorem display_bipolar (hi : #I < boundingNumber) (hn : Nested (orth (orth I)) H T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Ground x ∧ Displays x (orth (orth I)) H T :=
  (smallTests_bipolar hi).display hn

/-- Every pair of nested ideals occurs with the first ideal minimal. -/
theorem display_fin (hh : WeakLaw H) (ht : WeakLaw T) (h : H ⊆ T) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Ground x ∧ Displays x {s : Set ℕ | s.Finite} H T := by
  have hf : orth (orth (∅ : Set (Set ℕ))) = {s : Set ℕ | s.Finite} := by
    ext E
    constructor
    · intro he
      have hi := he E (by intro A ha; cases ha)
      rwa [inter_self] at hi
    intro he A _
    exact Set.Finite.inter_of_left he _
  have hs : #(∅ : Set (Set ℕ)) < boundingNumber := by
    exact countable_empty.le_aleph0.trans_lt aleph0_lt_boundingNumber
  have htest := smallTests_bipolar hs
  rw [hf] at htest
  exact htest.display ⟨⟨fun he ha ↦ Set.Finite.subset ha he,
    fun he ha ↦ Set.Finite.union he ha, id⟩, hh, ht, fun _ he ↦ hh.finite he, h⟩

end RowGraphs

end TopologyByExample.Alpha
