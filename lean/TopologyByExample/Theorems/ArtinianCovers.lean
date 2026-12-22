/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCoversBase
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Tactic.TypeStar

/-!
# Covering properties of Artinian spaces

An Artinian space is a finite union of singleton closures. Compactness and
countable compactness can therefore be tested on the individual closures.
Applying the compactness test to all subspaces gives the Noetherian condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X] [ArtinianSpace X]

/-- The closures of finitely many points cover an Artinian space. -/
theorem finite_point_cover (X : Type*) [TopologicalSpace X] [ArtinianSpace X] :
    ∃ F : Set X, F.Finite ∧ (⋃ x ∈ F, closure ({x} : Set X)) = univ := by
  obtain ⟨F, _, hf, hd⟩ := finite_dense (univ : Set X)
  refine ⟨F, hf, ?_⟩
  rw [← hf.closure_biUnion, biUnion_of_singleton]
  exact univ_subset_iff.mp hd

/-- Compactness of singleton closures suffices for compactness of an Artinian space. -/
theorem compact_of_point_closures (hc : ∀ x : X, IsCompact (closure {x})) : CompactSpace X := by
  obtain ⟨F, hf, hd⟩ := finite_point_cover X
  constructor
  rw [← hd]
  exact hf.isCompact_biUnion fun x _ ↦ hc x

/-- Submetacompact Artinian spaces are compact. -/
theorem compact_of_submetacompact [SubmetacompactSpace X] : CompactSpace X :=
  compact_of_point_closures isCompact_closure_singleton_of_submetacompact

/-- Countably metacompact Artinian spaces are countably compact. -/
theorem countablyCompact_of_countablyMetacompact [CountablyMetacompactSpace X] :
    CountablyCompactSpace X := by
  obtain ⟨F, hf, hd⟩ := finite_point_cover X
  constructor
  rw [← hd]
  exact hf.isCountablyCompact_biUnion fun x _ ↦
    isCountablyCompact_closure_singleton_of_countablyMetacompact x

/-- A compact closed neighbourhood at each point of an Artinian space ensures compactness. -/
theorem compact_of_locallyRelativelyCompact [LocallyRelativelyCompactSpace X] : CompactSpace X :=
  compact_of_point_closures isCompact_closure_singleton_of_locallyRelativelyCompact

/-- In a hereditarily paracompact Artinian space, every subspace is compact. -/
theorem noetherian_of_hereditarilyParacompact [HereditarilyParacompactSpace X] :
    NoetherianSpace X := by
  refine noetherianSpace_iff_isCompact.mpr fun S ↦ isCompact_iff_compactSpace.mpr ?_
  have : ArtinianSpace S := of_isInducing IsInducing.subtypeVal
  have : ParacompactSpace S := HereditarilyParacompactSpace.out S
  have : SubmetacompactSpace S := submeta_of_metacompact
  exact compact_of_submetacompact

end TopologyByExample.ArtinianSpace
