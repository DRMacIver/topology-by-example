/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestHereditary

/-!
# Measuring the number of normality witnesses

Following Tall's Question D3 in Open Problems in Topology, Chapter 3,
pages 26–27, count the simultaneous choices of basic neighbourhoods
which suffice to separate all cuts of a closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests

open Set Cardinal

variable {X : Type} [TopologicalSpace X] (Y : Set X)

/-- A list of basic neighbourhood functions witnessing every cut. -/
def Witnesses (F : Set (Y → Set X)) : Prop :=
  (∀ f ∈ F, ∀ y : Y, IsOpen (f y) ∧ f y ∩ Y = {y.val}) ∧
    ∀ Z : Set Y, ∃ f ∈ F, Disjoint (⋃ y ∈ Z, f y) (⋃ y ∈ Zᶜ, f y)

/-- Simultaneous separation by open sets of all points. -/
def Separated : Prop :=
  ∃ U : Y → Set X, (∀ y, IsOpen (U y) ∧ y.val ∈ U y) ∧
    Pairwise (fun y z ↦ Disjoint (U y) (U z))

/-- Every simultaneously separated subfamily is countable. -/
def OnlySmall : Prop :=
  ∀ (B : Set Y) (U : Y → Set X), (∀ y ∈ B, IsOpen (U y) ∧ y.val ∈ U y) →
    (∀ y ∈ B, ∀ z ∈ B, y ≠ z → Disjoint (U y) (U z)) → B.Countable

/-- Tall's basic obstruction with an arbitrary bound on the number of witnesses. -/
def Obstruction (κ : Cardinal.{0}) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (Y : Set X),
    NormalSpace X ∧ T1Space X ∧ IsClosed Y ∧ IsDiscrete Y ∧ #Y = ℵ₁ ∧
    (∃ F : Set (Y → Set X), #F < κ ∧ Witnesses Y F) ∧ ¬ Separated Y

/-- The stronger obstruction requiring every uncountable subfamily to fail. -/
def StrongObstruction (κ : Cardinal.{0}) : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (Y : Set X),
    NormalSpace X ∧ T1Space X ∧ IsClosed Y ∧ IsDiscrete Y ∧ #Y = ℵ₁ ∧
    (∃ F : Set (Y → Set X), #F < κ ∧ Witnesses Y F) ∧ OnlySmall Y

/-- Each witness partitions the tips according to the cuts it separates. -/
def answers (f : Y → Set X) (y : Y) : Set (Set Y) :=
  {A | y ∈ A ∧ Disjoint (⋃ z ∈ A, f z) (⋃ z ∈ Aᶜ, f z)}

omit [TopologicalSpace X] in
theorem differing_answers {f : Y → Set X} {y z : Y} (h : answers Y f y ≠ answers Y f z) :
    Disjoint (f y) (f z) := by
  have one {y z : Y} {A : Set Y} (hy : A ∈ answers Y f y) (hz : A ∉ answers Y f z) :
      Disjoint (f y) (f z) :=
    hy.2.mono (subset_biUnion_of_mem hy.1)
      (subset_biUnion_of_mem (show z ∈ Aᶜ from fun h ↦ hz ⟨h, hy.2⟩))
  by_contra hn
  exact h (Set.ext fun _ ↦ ⟨fun hy ↦ Classical.byContradiction fun hz ↦ hn (one hy hz),
    fun hz ↦ Classical.byContradiction fun hy ↦ hn (one hz hy).symm⟩)

end TopologyByExample.FiniteTests
