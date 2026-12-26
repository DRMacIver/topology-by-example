/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.MarkerGroup
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Countable tightness of the group from an open cover

At the identity the closure test amounts to covering every finite tuple
of points by an intersection determined by a support. A countable
subcover in each finite power gives countably many witnesses for the
same closure test.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Marker

variable {X I : Type} [TopologicalSpace X] (U : I → Set X)

private theorem tight_one (ho : ∀ i, IsOpen (U i))
    (hL : ∀ n : ℕ, LindelofSpace (Fin n → X))
    (A : Set (G U)) (ha : (1 : G U) ∈ closure A) :
    ∃ B ⊆ A, B.Countable ∧ (1 : G U) ∈ closure B := by
  classical
  have test := (closure_one A).mp ha
  let D (n : ℕ) (a : A) : Set (Fin n → X) :=
    ⋂ i ∈ supp a.val, ⋂ k : Fin n, (fun f : Fin n → X ↦ f k) ⁻¹' U i
  have small (n : ℕ) : ∃ C : Set A, C.Countable ∧
      (univ : Set (Fin n → X)) ⊆ ⋃ a ∈ C, D n a := by
    have := hL n
    apply isLindelof_univ.elim_countable_subcover
    · intro a
      exact isOpen_biInter_finset fun i _ ↦ isOpen_iInter_of_finite fun k ↦
        (ho i).preimage (continuous_apply k)
    · intro f _
      obtain ⟨a, hmem, h⟩ := test (Finset.univ.image f)
      refine mem_iUnion.mpr ⟨⟨a, hmem⟩, mem_iInter₂.mpr fun i hi ↦ mem_iInter.mpr fun k ↦ ?_⟩
      exact h i hi (show f k ∈ Finset.univ.image f from
        Finset.mem_image.mpr ⟨k, Finset.mem_univ _, rfl⟩)
  choose C hc cov using small
  refine ⟨Subtype.val '' (⋃ n, C n), ?_, (countable_iUnion hc).image _, (closure_one _).mpr ?_⟩
  · rintro _ ⟨a, _, rfl⟩
    exact a.property
  · intro F
    let f : Fin F.card → X := fun k ↦ (F.equivFin.symm k).val
    obtain ⟨a, haC, h⟩ := mem_iUnion₂.mp (cov F.card (mem_univ f))
    refine ⟨a.val, ⟨a, mem_iUnion.mpr ⟨F.card, haC⟩, rfl⟩, ?_⟩
    intro i hi x hx
    have he : f (F.equivFin ⟨x, hx⟩) ∈ U i :=
      mem_iInter.mp (mem_iInter₂.mp h i hi) (F.equivFin ⟨x, hx⟩)
    simpa [f] using he

/-- Lindelöf finite powers suffice for countable tightness of the group. -/
public theorem tight (ho : ∀ i, IsOpen (U i))
    (hL : ∀ n : ℕ, LindelofSpace (Fin n → X)) : CountablyTightSpace (G U) := by
  refine ⟨fun A x hx ↦ ?_⟩
  let f (y : G U) := x⁻¹ * y
  let g (y : G U) := x * y
  have hf : Continuous f := continuous_const.mul continuous_id
  have hg : Continuous g := continuous_const.mul continuous_id
  have h : (1 : G U) ∈ closure (f '' A) := by
    simpa [f] using mem_closure_image hf.continuousAt hx
  obtain ⟨B, hb, hc, h1⟩ := tight_one U ho hL _ h
  refine ⟨g '' B, ?_, hc.image g, ?_⟩
  · rintro _ ⟨b, hmem, rfl⟩
    obtain ⟨a, ha, rfl⟩ := hb hmem
    simpa [g, f] using ha
  · simpa [g] using mem_closure_image hg.continuousAt h1

end TopologyByExample.OpenProblems.Resolved.Marker
