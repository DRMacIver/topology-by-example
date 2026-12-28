/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# The intersection property for countable prescriptions

A box of cuts prescribes countably many positive and negative
answers. At most ℵ₁ dense open requirements can always be met.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal

variable {Y : Type}

/-- A nonempty basic open set of the countable box power of two. -/
structure Box (Y : Type) where
  /-- The coordinates prescribed to be in the cut. -/
  yes : Set Y
  /-- The coordinates prescribed to be outside the cut. -/
  no : Set Y
  /-- Countably many positive requirements. -/
  yc : yes.Countable
  /-- Countably many negative requirements. -/
  nc : no.Countable
  /-- The two requirements are consistent. -/
  disjoint : Disjoint yes no

namespace Box

/-- Extension of prescriptions. -/
def Extends (B A : Box Y) : Prop := A.yes ⊆ B.yes ∧ A.no ⊆ B.no

/-- A cut meets all the prescriptions. -/
def Allows (B : Box Y) (Z : Set Y) : Prop := B.yes ⊆ Z ∧ Disjoint Z B.no

/-- The cuts satisfying a requirement contain a dense open set. -/
def DenseRequirement (E : Set (Set Y)) : Prop :=
  ∀ A : Box Y, ∃ B : Box Y, B.Extends A ∧ ∀ Z, B.Allows Z → Z ∈ E

/-- Fewer than κ dense open requirements can be met simultaneously. -/
def Intersection (Y : Type) (κ : Cardinal.{0}) : Prop :=
  ∀ (I : Type), #I < κ → ∀ E : I → Set (Set Y),
    (∀ i, DenseRequirement (E i)) → ∃ Z, ∀ i, Z ∈ E i

/-- All the positive and negative requirements can be combined along any chain. -/
theorem compatible {I : Type} [LinearOrder I] (a : I → Box Y)
    (h : ∀ j i, j < i → (a i).Extends (a j)) :
    Disjoint (⋃ i, (a i).yes) (⋃ i, (a i).no) := by
  refine disjoint_left.mpr fun y hy hn ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp hy
  obtain ⟨j, hj⟩ := mem_iUnion.mp hn
  rcases lt_trichotomy i j with e | rfl | e
  · exact disjoint_left.mp (a j).disjoint ((h i j e).1 hi) hj
  · exact disjoint_left.mp (a i).disjoint hi hj
  exact disjoint_left.mp (a i).disjoint hi ((h j i e).2 hj)

/-- Countable chains have a common extension. -/
theorem bound {I : Type} [LinearOrder I] [Countable I] (a : I → Box Y)
    (h : ∀ j i, j < i → (a i).Extends (a j)) : ∃ B : Box Y, ∀ i, B.Extends (a i) :=
  ⟨⟨_, _, countable_iUnion fun i ↦ (a i).yc, countable_iUnion fun i ↦ (a i).nc,
    compatible a h⟩, fun i ↦ ⟨subset_iUnion (fun j ↦ (a j).yes) i,
      subset_iUnion (fun j ↦ (a j).no) i⟩⟩

end Box

end TopologyByExample.FiniteTests
