/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAlphaTree
public import TopologyByExample.Spaces.PairAlphaSlice
public import TopologyByExample.Theorems.SmallClasses

/-!
# Separation at the root of two α-spaces

Testing neighbourhoods by almost containment gives T₁ in both examples.
Their failures of sequence amalgamation show that the root is nonisolated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.Alpha

private theorem tests_at_root {X : Type*} [TopologicalSpace X] (p : X) (W : Set X → Prop)
    (hw : ∀ U : Set X, IsOpen U ↔ (p ∈ U → ∀ A, W A → (A \ U).Finite))
    (hn : ¬Space .one X) : T1Space X ∧ AlmostDiscreteSpace X := by
  have h (x : X) (hx : x ≠ p) : IsOpen ({x} : Set X) :=
    (hw _).mpr fun hp ↦ (hx (mem_singleton_iff.mp hp).symm).elim
  constructor
  · refine ⟨fun {x} ↦ isOpen_compl_iff.mp ((hw _).mpr fun _ A _ ↦ ?_)⟩
    exact (finite_singleton x).subset fun y hy ↦ not_not.mp hy.2
  refine ⟨p, fun hp ↦ hn ?_, h⟩
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun x ↦ by
    by_cases he : x = p
    · exact he.symm ▸ hp
    exact h x he
  exact firstCountable

/-- The tree of increasing words is T₁ with one nonisolated point. -/
theorem Tree.separation : T1Space Tree.Point ∧ AlmostDiscreteSpace Tree.Point :=
  tests_at_root (∅ : Finset ℕ) Tree.Admissible (fun _ ↦ Iff.rfl)
    fun h ↦ Tree.negative (one_two h)

/-- The labelled almost-disjoint space is T₁ with one nonisolated point. -/
theorem Slice.separation : T1Space Slice.Point ∧ AlmostDiscreteSpace Slice.Point :=
  tests_at_root (0 : ℕ) (Orthogonal.Avoids (Slice.part 0)) (fun _ ↦ Iff.rfl)
    fun h ↦ Slice.not_three (two_three (one_two h))

end TopologyByExample.Alpha
