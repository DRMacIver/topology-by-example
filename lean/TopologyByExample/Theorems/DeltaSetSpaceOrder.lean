/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Theorems.BasisMultiplicityFinite
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.DistinguishedPoints
import Mathlib.Tactic.TypeStar

/-!
# Δ-spaces, specialization and finite multiplicity

A point closure in a Δ-space is finite. In the presence of T₀ this
makes the point locally closed, and on Alexandrov spaces the condition
connects directly to point-finite bases.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

namespace DeltaSetSpace

/-- A Δ-space with a generic point is finite. -/
theorem finite [h : HasGenericPoint X] (hd : DeltaSetSpace X) : Finite X := by
  obtain ⟨x, hx⟩ := h.out
  exact finite_univ_iff.mp ((hd.finite_closure x).subset fun y _ ↦ (hx y).mem_closure)

/-- In a T₀ Δ-space every singleton is locally closed. -/
theorem tD [T0Space X] (hd : DeltaSetSpace X) : TDSpace X := by
  constructor
  intro x
  let S := closure ({x} : Set X)
  let T := ⋃ y ∈ S \ {x}, closure ({y} : Set X)
  have ht : IsClosed T := (hd.finite_closure x).sdiff.isClosed_biUnion
    (f := fun y ↦ closure {y}) fun _ _ ↦ isClosed_closure
  have hx : x ∉ T := by
    intro h
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
    exact hy.2 (SpecLE.antisymm hy.1 hxy)
  refine ⟨Tᶜ, S, ht.isOpen_compl, isClosed_closure,
    Subset.antisymm (singleton_subset_iff.mpr ⟨hx, subset_closure rfl⟩) ?_⟩
  intro y hy
  exact by_contra fun h ↦ hy.1 (mem_iUnion₂.mpr ⟨y, ⟨hy.2, h⟩, subset_closure rfl⟩)

/-- The least neighbourhoods form a point-finite basis on an Alexandrov Δ-space. -/
theorem pointFiniteBase [AlexandrovDiscrete X] (hd : DeltaSetSpace X) : HasPointFiniteBase X :=
  HasPointFiniteBase.of_finite_closure hd.finite_closure

end DeltaSetSpace

/-- For T₀ spaces a point-finite basis ensures the Δ property. -/
theorem HasPointFiniteBase.deltaSet [T0Space X] (h : HasPointFiniteBase X) : DeltaSetSpace X := by
  have := h.alexandrov
  exact DeltaSetSpace.of_finite_closure h.finite_closure

end TopologyByExample
