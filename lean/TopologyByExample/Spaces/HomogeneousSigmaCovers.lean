/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaNormal
public import TopologyByExample.Theorems.Paracompactness

/-!
# Refining countable open covers

A retraction preserving the complements of a countable open cover
lets us refine that cover in a countable power of the factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {X A : Type*} [TopologicalSpace X] [SecondCountableTopology X] {b : A → X}

/-- Each open member of the cover contains the inverse image of itself
under some common retraction. -/
theorem cover_retraction (U : Set (Set (sigmaSet b))) (hc : U.Countable)
    (ho : ∀ u ∈ U, IsOpen u) :
    ∃ E : Set A, ∃ he : E.Countable, ∀ u ∈ U, read E ⁻¹' (fill b he ⁻¹' u) ⊆ u := by
  have := hc.to_subtype
  obtain ⟨E, he, hr⟩ := preserves (fun u : U ↦ u.valᶜ)
    (fun u ↦ (ho u.val u.property).isClosed_compl)
  exact ⟨E, he, fun u hu x hx ↦ not_not.mp fun hn ↦ hr ⟨u, hu⟩ hn hx⟩

/-- A locally finite open refinement can be pulled back from a countable power. -/
theorem countablyParacompact [MetrizableSpace X] :
    CountablyParacompactSpace (sigmaSet b) := by
  constructor
  intro U hc ho h
  obtain ⟨E, he, hr⟩ := cover_retraction U hc ho
  have := he.to_subtype
  let f := fill b he
  have hf := continuous_fill b he
  obtain ⟨V, hv, hV, hl, hs⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (preimage f '' U) (hc.image _)
    (forall_mem_image.mpr fun u hu ↦ (ho u hu).preimage hf)
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (h.symm ▸ mem_univ (f x) : f x ∈ ⋃₀ U)
      exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hu, hxu⟩)
  have hp := continuous_read (b := b) E
  refine ⟨range fun v : V ↦ read E ⁻¹' v.val, ?_, ?_, (hl.preimage_continuous hp).on_range, ?_⟩
  · rintro _ ⟨v, rfl⟩
    exact (hv _ v.property).preimage hp
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨v, hv', hx⟩ := mem_sUnion.mp (hV.symm ▸ mem_univ (read E x) : read E x ∈ ⋃₀ V)
    exact mem_sUnion.mpr ⟨_, mem_range_self (⟨v, hv'⟩ : V), hx⟩
  rintro _ ⟨v, rfl⟩
  obtain ⟨_, ⟨u, hu, rfl⟩, hs'⟩ := hs _ v.property
  exact ⟨u, hu, (preimage_mono hs').trans (hr u hu)⟩

end TopologyByExample.HomogeneousSigma
