/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SelectionPrinciples

/-!
# Bridges from catalogue covering properties to the library

The catalogue states meta-Lindelöfness (`TopologyByExample.OpenProblems.IsMetaLindelof`, with an
indexed point-countable refinement) and submetacompactness
(`TopologyByExample.OpenProblems.TkachukCpOpenProblems.IsSubmetacompact`) in forms that differ
from the library's `TopologyByExample.MetaLindelofSpace` and
`TopologyByExample.SubmetacompactSpace` up to an unfolding that is not definitional. This module
proves the equivalences, so that library results such as
`TopologyByExample.meta_of_metacompact` and `TopologyByExample.submeta_of_metacompact` apply to
the catalogue statements.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The catalogue's meta-Lindelöfness is the library's `MetaLindelofSpace`. -/
theorem isMetaLindelof_iff_metaLindelofSpace : IsMetaLindelof X ↔ MetaLindelofSpace X := by
  constructor
  · intro h
    constructor
    intro 𝒰 h𝒰 hcov
    obtain ⟨ι, V, hpc, hV, hcov'⟩ := h 𝒰 h𝒰 hcov
    refine ⟨fun _ ↦ range V, fun _ ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
    · rintro _ ⟨i, rfl⟩; exact (hV i).1
    · rw [sUnion_range, hcov']
    · rintro _ ⟨i, rfl⟩; exact (hV i).2
    · refine ((hpc x).image V).mono ?_
      rintro _ ⟨⟨i, rfl⟩, hx⟩
      exact ⟨i, hx, rfl⟩
  · intro h 𝒰 h𝒰 hcov
    obtain ⟨V, hV, hpc⟩ := h.refineCover 𝒰 h𝒰 hcov
    refine ⟨V 0, Subtype.val, fun x ↦ ?_, fun W ↦ ⟨(hV 0).isOpen W W.property,
      (hV 0).refines W W.property⟩, ?_⟩
    · refine ((hpc x).preimage Subtype.val_injective).mono ?_
      intro W hW
      exact ⟨W.property, hW⟩
    · rw [← sUnion_eq_iUnion, (hV 0).cover]

/-- The catalogue's submetacompactness is the library's `SubmetacompactSpace`. -/
theorem TkachukCpOpenProblems.isSubmetacompact_iff_submetacompactSpace :
    TkachukCpOpenProblems.IsSubmetacompact X ↔ SubmetacompactSpace X := by
  constructor
  · intro h
    constructor
    intro 𝒰 h𝒰 hcov
    obtain ⟨V, hV, hfin⟩ := h 𝒰 h𝒰 hcov
    exact ⟨V, fun n ↦ ⟨fun W hW ↦ ((hV n).1 W hW).1, (hV n).2,
      fun W hW ↦ ((hV n).1 W hW).2⟩, hfin⟩
  · intro h 𝒰 h𝒰 hcov
    obtain ⟨V, hV, hfin⟩ := h.refineCover 𝒰 h𝒰 hcov
    exact ⟨V, fun n ↦ ⟨fun W hW ↦ ⟨(hV n).isOpen W hW, (hV n).refines W hW⟩, (hV n).cover⟩,
      hfin⟩

/-- The catalogue's Menger property is the library's `SelectionPrinciples.Menger`. -/
theorem isMengerSpace_iff_menger : IsMengerSpace X ↔ SelectionPrinciples.Menger X := by
  classical
  constructor
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    refine ⟨fun n ↦ (hF n).1.toFinset, ?_, ?_⟩
    · simpa using fun n ↦ (hF n).2
    · simpa using hcover
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hcover⟩

end TopologyByExample.OpenProblems
