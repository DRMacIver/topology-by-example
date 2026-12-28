/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThreeColourGraph
public import TopologyByExample.Theorems.DeltaSetSpaceCover
public import TopologyByExample.Theorems.DiscreteCoversCompactSets
import Mathlib.Tactic.TypeStar

/-!
# Countable Δ-spaces and the three-colour graph

Finite singleton closures suffice on countable spaces. Thus the three-colour
graph is a Δ-space although it fails semilocal simple connectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- On a countable space the singleton closures form a countable closed cover. -/
theorem DeltaSetSpace.of_countable_finite_closures {X : Type*} [TopologicalSpace X] [Countable X]
    (h : ∀ x : X, (closure {x}).Finite) : DeltaSetSpace X := by
  cases isEmpty_or_nonempty X
  · exact of_finite
  obtain ⟨f, hf⟩ := exists_surjective_nat X
  refine of_closed_iUnion (fun n ↦ closure {f n}) (fun _ ↦ isClosed_closure)
    (fun n ↦ ?_) (eq_univ_of_forall ?_)
  · have := (h (f n)).to_subtype
    exact of_finite
  intro x
  obtain ⟨n, rfl⟩ := hf x
  exact mem_iUnion.mpr ⟨n, subset_closure (mem_singleton _)⟩

/-- The only nontrivial singleton closures in the graph consist of an edge and its endpoints. -/
theorem ThreeColourGraph.deltaSetSpace : DeltaSetSpace ThreeColourGraph.Space := by
  apply DeltaSetSpace.of_countable_finite_closures
  intro x
  rw [ThreeColourGraph.closure_singleton]
  cases x <;> simp [ThreeColourGraph.down]

end TopologyByExample
