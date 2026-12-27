/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.DiscreteQuotients
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.OpenFamilyCriteria
import Mathlib.Tactic.TypeStar

/-!
# Small clopen algebras and compactness

Ultraparacompact spaces with countable clopen algebras are compact.
This applies in particular to zero-dimensional spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountablyManyClopenSets

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint open refinement gives a locally constant choice of cover members.
Countability of the clopen algebra reduces this choice to finitely many members. -/
theorem compact_of_ultra [CountablyManyClopenSets X] [h : UltraparacompactSpace X] :
    CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover ?_⟩
  intro ι U ho hu
  obtain ⟨V, hv, hd⟩ := h.refineCover (range U) (forall_mem_range.mpr ho)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hu)
  choose P hp hmem using Refinements.member (hv 0).cover
  have sub (v : V 0) : ∃ i, (v : Set X) ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hsub⟩ := (hv 0).refines _ v.property
    exact ⟨i, hsub⟩
  choose label hl using sub
  let f (x : X) : V 0 := ⟨P x, hp x⟩
  have hc : IsLocallyConstant f :=
    (IsLocallyConstant.iff_exists_open _).mpr fun x ↦
      ⟨_, (hv 0).isOpen _ (hp x), hmem x, fun y hy ↦ Subtype.ext (hd y ⟨hp y, hmem y⟩ ⟨hp x, hy⟩)⟩
  have hf := finite_range (hc.comp label)
  exact ⟨hf.toFinset, fun x _ ↦ mem_iUnion₂.mpr
    ⟨label (f x), hf.mem_toFinset.mpr (mem_range_self x), hl (f x) (hmem x)⟩⟩

/-- A zero-dimensional space with a countable clopen algebra is compact. -/
theorem compact_of_zero [CountablyManyClopenSets X] [ZeroDimensionalSpace X] :
    CompactSpace X := by
  have : SecondCountableTopology X := secondCountable
  have : UltraparacompactSpace X := ultra_of_zero_lindelof
  exact compact_of_ultra

end TopologyByExample.CountablyManyClopenSets
