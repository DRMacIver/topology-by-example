/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionInterior
public import TopologyByExample.Spaces.ThinDeletionComparison
public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
public import TopologyByExample.Operators.NowhereDenseRefinementCovers

/-!
# Covering the refinement by closures

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open IdealRefinement Cardinal

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

/-- The unrestricted refinement maps continuously onto every bounded one. -/
theorem from_alpha : Continuous (fun x : NowhereDenseRefinement X ↦
    (toBase.symm (NowhereDenseRefinement.forget x) : Space X κ)) := by
  refine continuous_def.mpr fun V hv ↦ ?_
  exact into_alpha (κ := κ) (A := toBase.symm ⁻¹' V) hv

/-- For compact original spaces the closure covering property survives. -/
theorem quasi_closed [CompactSpace X] : QuasiHClosedSpace (Space X κ) :=
  (NowhereDenseRefinement.quasiHClosed_iff.mpr QuasiHClosedSpace.of_compact).image
    from_alpha (toBase.symm.surjective.comp NowhereDenseRefinement.forget.surjective)

/-- Arbitrary families of open sets admit a countable selection of closures. -/
theorem almost_hereditary [HereditarilyLindelofSpace X] :
    AlmostHereditarilyLindelof (Space X κ) := by
  intro U ho
  let A (i : U) : Set X := toBase.symm ⁻¹' i.val
  let V (i : U) := interior (closure (interior (A i)))
  have h : AlmostHereditarilyLindelof X := AlmostHereditarilyLindelof.of_hereditarilyLindelof
  obtain ⟨S, hs, hc⟩ := h.elim V (fun _ ↦ isOpen_interior)
  refine ⟨Subtype.val '' S, image_subset_iff.mpr (fun i _ ↦ i.property), hs.image _, ?_⟩
  rintro x ⟨W, hw, hx⟩
  have he : toBase x ∈ V ⟨W, hw⟩ :=
    alpha (κ := κ) (A := A ⟨W, hw⟩) (ho W hw) hx
  obtain ⟨i, hi, hy⟩ := mem_iUnion₂.mp (hc (mem_iUnion.mpr ⟨_, he⟩))
  refine mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, ?_⟩
  have ha := closure_interior (A := A i) (κ := κ)
  change closure (interior i.val) = _ at ha
  rw [(ho _ i.property).interior_eq] at ha
  rw [ha]
  exact closure_minimal interior_subset isClosed_closure hy

/-- In particular the refinement is almost Lindelöf. -/
theorem almost [HereditarilyLindelofSpace X] : AlmostLindelofSpace (Space X κ) :=
  almost_hereditary.almostLindelof

end TopologyByExample.ThinDeletion
