/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedTails
public import TopologyByExample.Theorems.ArtinianAttachmentMarks
public import TopologyByExample.Theorems.ArtinianAlgebra
public import TopologyByExample.Theorems.ArtinianFiniteUnit
import TopologyByExample.Theorems.ArtinianDeformationUnit
import TopologyByExample.Theorems.SpecializationContractions
import all TopologyByExample.Theorems.ArtinianAttachmentProduct

/-!
# Upper tails preserve dimension and homotopy type

A finite cover of an ultraconnected tail has a member containing the
whole tail. Refine the cover of the old part only after removing the
attachment point from any set which does not contain its whole tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Function ContinuousMap

namespace TopologyByExample.UpperTails

universe u

variable {X ι T : Type u} {a : ι → X} [TopologicalSpace X] [TopologicalSpace T]

/-- Attaching ultraconnected tails at distinct closed points preserves every
covering dimension bound. -/
theorem dimension_iff [Finite ι] [Nonempty T] [UltraconnectedSpace T]
    (ha : Injective a) (hc : ∀ i, IsClosed ({a i} : Set X)) {d : ℕ} :
    CoveringDimLe (UpperTails a T) d ↔ CoveringDimLe X d := by
  classical
  constructor
  · intro h k U ho hu
    obtain ⟨V, hv, hs, he, hb⟩ := h k (fun l ↦ project ⁻¹' U l)
      (fun l ↦ (ho l).preimage continuous_project)
      (by rw [← preimage_iUnion, hu, preimage_univ])
    refine ⟨fun l ↦ old ⁻¹' V l, fun l ↦ (hv l).preimage old_open.continuous,
      fun l _ ht ↦ hs l ht, ?_, fun x ↦ hb (old x)⟩
    rw [← preimage_iUnion, he, preimage_univ]
  intro h k U ho hu
  let W (l : Fin k) := (old ⁻¹' U l) \ ⋃ i : ι, ⋃ _ : ¬∀ t, tip i t ∈ U l, ({a i} : Set X)
  have hw (l) : IsOpen (W l) :=
    ((ho l).preimage old_open.continuous).sdiff
      (isClosed_iUnion_of_finite fun i ↦ isClosed_iUnion_of_finite fun _ ↦ hc i)
  have he : ⋃ l, W l = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ range a
    · obtain ⟨i, rfl⟩ := hx
      obtain ⟨l, hl⟩ := UltraconnectedProduct.one_member
        (fun l ↦ tip i ⁻¹' U l) (fun l ↦ (ho l).2.1 _)
        (fun t ↦ mem_iUnion.mp (hu.symm ▸ mem_univ (tip i t)) : ∀ t, ∃ l, tip i t ∈ U l)
      refine ⟨l, (ho l).2.2 i _ (hl (Classical.arbitrary T)), ?_⟩
      intro hbad
      obtain ⟨j, hj⟩ := mem_iUnion.mp hbad
      obtain ⟨hmiss, heq⟩ := mem_iUnion.mp hj
      obtain rfl := ha (mem_singleton_iff.mp heq)
      exact hmiss hl
    obtain ⟨l, hl⟩ := mem_iUnion.mp (show old x ∈ ⋃ l, U l by rw [hu]; trivial)
    refine ⟨l, hl, fun hbad ↦ hx ?_⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hbad
    obtain ⟨_, heq⟩ := mem_iUnion.mp hj
    exact ⟨j, (mem_singleton_iff.mp heq).symm⟩
  obtain ⟨V, hv, hs, hcov, hb⟩ := h k W hw he
  refine ⟨fun l ↦ project ⁻¹' V l, fun l ↦ (hv l).preimage continuous_project,
    ?_, by rw [← preimage_iUnion, hcov, preimage_univ], fun z ↦ hb (project z)⟩
  rintro l (x | ⟨i, t⟩) hx
  · exact (hs l hx).1
  by_contra hn
  exact (hs l hx).2 (mem_iUnion.mpr ⟨i,
    mem_iUnion.mpr ⟨fun h ↦ hn (h t), mem_singleton _⟩⟩)

/-- The extension retracts by a homotopy equivalence. -/
theorem homotopy [ArtinianSpace X] [ArtinianSpace T] [Finite ι] :
    AlgebraicAgreement (UpperTails a T) X ∧
    (AdmitsHSpaceStructure (UpperTails a T) ↔ AdmitsHSpaceStructure X) := by
  let r : C(UpperTails a T, X) := ⟨project, continuous_project⟩
  let i : C(X, UpperTails a T) := ⟨old, old_open.continuous⟩
  have h : (i.comp r).Homotopic (ContinuousMap.id _) := by
    refine SpecializationContractions.homotopic_of_specializes ?_
    rintro (x | ⟨j, t⟩)
    · exact specializes_rfl
    exact across _ _
  let e : UpperTails a T ≃ₕ X := ⟨r, i, h, by
    rw [show r.comp i = ContinuousMap.id X from ContinuousMap.ext fun _ ↦ rfl]⟩
  exact ⟨AlgebraicAgreement.of_deformation r i (fun _ ↦ rfl) h.symm,
    ArtinianSpace.unit_iff_of_equiv e⟩

end TopologyByExample.UpperTails
