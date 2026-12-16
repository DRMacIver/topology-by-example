/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Theorems.Connectedness

/-!
# `TopologyByExample.Theorems.SparseTwin073`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LocallyConnectedZeroDimensional
section _Consolidated_001

/-!
# Perfect normality of locally connected zero-dimensional spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X] [LocallyConnectedSpace X] [ZeroDimensionalSpace X]

/-- Every open set in a locally connected zero-dimensional space is closed. -/
theorem isClosed_of_isOpen_of_locallyConnected_zeroDimensional {U : Set X} (hU : IsOpen U) :
    IsClosed U := by
  rw [← isOpen_compl_iff]
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  refine ⟨connectedComponent x, ?_, isOpen_connectedComponent, mem_connectedComponent⟩
  intro y hy hyU
  have hsub := connectedComponent_subset_of_isOpen hU hyU
  rw [← connectedComponent_eq hy] at hsub
  exact hx (hsub mem_connectedComponent)

/-- Every closed set in a locally connected zero-dimensional space is open. -/
theorem isOpen_of_isClosed_of_locallyConnected_zeroDimensional {F : Set X} (hF : IsClosed F) :
    IsOpen F := by
  simpa only [compl_compl] using
    (isClosed_of_isOpen_of_locallyConnected_zeroDimensional hF.isOpen_compl).isOpen_compl

/-- A locally connected zero-dimensional space is perfectly normal. -/
theorem perfectlyNormalSpace_of_locallyConnected_zeroDimensional : PerfectlyNormalSpace X where
  normal s t hs ht hst :=
    ⟨s, t, isOpen_of_isClosed_of_locallyConnected_zeroDimensional hs,
      isOpen_of_isClosed_of_locallyConnected_zeroDimensional ht, subset_rfl, subset_rfl, hst⟩
  closed_gdelta _ hs := (isOpen_of_isClosed_of_locallyConnected_zeroDimensional hs).isGδ

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PathClasses
section _Consolidated_002

/-!
# Unique path classes, including in the empty space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A homeomorphism preserves emptiness. -/
theorem Homeomorph.isEmpty_iff (e : X ≃ₜ Y) : IsEmpty X ↔ IsEmpty Y :=
  e.toEquiv.isEmpty_congr

/-- Each pair of points has exactly one path class iff the space is empty or simply connected. -/
theorem uniquePathClass_iff :
    (∀ x y : X, Nonempty (Unique (Path.Homotopic.Quotient x y))) ↔
      IsEmpty X ∨ SimplyConnectedSpace X := by
  rw [simply_connected_iff_unique_homotopic]
  rcases isEmpty_or_nonempty X with h | h
  · exact ⟨fun _ ↦ .inl h, fun _ x ↦ isEmptyElim x⟩
  · exact ⟨fun hp ↦ .inr ⟨h, hp⟩, fun hp ↦ (hp.resolve_left (not_isEmpty_iff.mpr h)).2⟩

/-- A homeomorphism preserves the unique path class condition. -/
theorem Homeomorph.uniquePathClass_iff (e : X ≃ₜ Y) :
    (IsEmpty X ∨ SimplyConnectedSpace X) ↔ (IsEmpty Y ∨ SimplyConnectedSpace Y) :=
  or_congr e.toEquiv.isEmpty_congr e.toHomotopyEquiv.simplyConnectedSpace_iff

/-- A simply connected space is nonempty. -/
theorem not_isEmpty_of_simplyConnectedSpace [SimplyConnectedSpace X] : ¬ IsEmpty X :=
  not_isEmpty_iff.mpr inferInstance

/-- A simply connected space has a unique path class for each pair of points. -/
theorem uniquePathClass_of_simplyConnectedSpace [SimplyConnectedSpace X] :
    IsEmpty X ∨ SimplyConnectedSpace X :=
  .inr inferInstance

/-- The empty space has no pairs of points. -/
theorem uniquePathClass_of_isEmpty [IsEmpty X] : IsEmpty X ∨ SimplyConnectedSpace X :=
  .inl inferInstance

/-- The nonempty case of the unique path class condition is simple connectedness. -/
theorem simplyConnectedSpace_of_uniquePathClass
    (h : IsEmpty X ∨ SimplyConnectedSpace X) (hne : ¬ IsEmpty X) : SimplyConnectedSpace X :=
  h.resolve_left hne

/-- The unique path class condition entails path preconnectedness. -/
theorem pathPreconnectedSpace_of_uniquePathClass
    (h : IsEmpty X ∨ SimplyConnectedSpace X) : PathPreconnectedSpace X := by
  rcases h with h | h <;> infer_instance

end TopologyByExample

end
end _Consolidated_002
