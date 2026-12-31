/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaUnderPsiCompact
public import TopologyByExample.Spaces.PairAlphaSlice
public import TopologyByExample.Spaces.PairAlphaTree
public import TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Four consecutive α-gaps with a focal point

Apply the uniform weakly first countable representation to the tree
and the labelled family in ZFC, and to the two upper matrices under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Alpha.RootedPsi

open UnderPsi

/-- A family of infinite subsets of the natural numbers with finite pairwise intersections. -/
abbrev Family := {A : Set (Set ℕ) // IsAlmostDisjointFamily A}

/-- The extension by a point below the tips and a focal point. -/
abbrev Carrier (A : Family) := CompactModel A.val

theorem nontrivial (A : Family) : Nontrivial (Carrier A) :=
  ⟨UnderSet.Point.root, UnderSet.Point.old UnderSet.Point.root, by simp⟩

private theorem encode {X : Type} [TopologicalSpace X] [Countable X] [Infinite X] (x : X)
    (hi : ∀ y, y ≠ x → IsOpen ({y} : Set X)) :
    ∃ A : Family, ∀ k, Space k (Carrier A) ↔ Space k X := by
  obtain ⟨A, ha, he⟩ := local_model x
  refine ⟨⟨A, ha⟩, fun k ↦ (he k).trans ⟨fun h ↦ ⟨?_⟩, fun h ↦ h.out x⟩⟩
  intro y
  by_cases hy : y = x
  · exact hy.symm ▸ h
  apply selects_of_countable
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (hi _ hy)]
  infer_instance

theorem matrices (p : Matrix.Plan) :
    ∃ A : Family, ∀ k, Space k (Carrier A) ↔ Space k (Matrix.Point p) := by
  have : Infinite (Matrix.Point p) := inferInstanceAs (Infinite (ℕ × ℕ))
  exact encode ((0, 0) : Matrix.Point p) fun _ h hx ↦ (h (Eq.symm hx)).elim

theorem tree :
    ∃ A : Family, ∀ k, Space k (Carrier A) ↔ Space k Tree.Point := by
  have : Infinite Tree.Point := inferInstanceAs (Infinite (Finset ℕ))
  exact encode (∅ : Finset ℕ) fun _ h hx ↦ (h (Eq.symm hx)).elim

theorem labelled :
    ∃ A : Family, ∀ k, Space k (Carrier A) ↔ Space k Slice.Point := by
  have : Infinite Slice.Point := inferInstanceAs (Infinite ℕ)
  exact encode (0 : ℕ) fun _ h hx ↦ (h (Eq.symm hx)).elim

/-- The code for the first matrix. -/
def first : Family := (matrices Matrix.half).choose

/-- The code for the second matrix. -/
def second : Family := (matrices Matrix.two).choose

/-- The code for the tree of increasing words. -/
def third : Family := tree.choose

/-- The code for the space of the zero-labelled family. -/
def fourth : Family := labelled.choose

theorem half (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : Space .half (Carrier first) :=
  ((matrices Matrix.half).choose_spec _).mpr (Matrix.half_yes h)

theorem not_one (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬Space .one (Carrier first) :=
  (Matrix.half_no h) ∘ ((matrices Matrix.half).choose_spec _).mp

theorem two (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : Space .two (Carrier second) :=
  ((matrices Matrix.two).choose_spec _).mpr (Matrix.two_yes h)

theorem not_half (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : ¬Space .half (Carrier second) :=
  (Matrix.two_no h) ∘ ((matrices Matrix.two).choose_spec _).mp

theorem three : Space .three (Carrier third) :=
  (tree.choose_spec _).mpr Tree.positive

theorem not_two : ¬Space .two (Carrier third) :=
  Tree.negative ∘ (tree.choose_spec _).mp

theorem four : Space .four (Carrier fourth) :=
  (labelled.choose_spec _).mpr Slice.four

theorem not_three : ¬Space .three (Carrier fourth) :=
  Slice.not_three ∘ (labelled.choose_spec _).mp

end TopologyByExample.Alpha.RootedPsi
