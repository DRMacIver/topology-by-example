/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.MaximalIdealSubmaximal
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.OmegaResolvable

/-!
# Refinements by intersections of maximal codense ideals

An intersection of maximal codense ideals yields a nodec refinement.
By choosing one ideal for each member of a disjoint family of dense sets,
we can keep them all dense. Maps into regular spaces are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

open IdealRefinement (Codense union_mem)
open LocalRefinement

variable {X : Type*} [TopologicalSpace X]

namespace LocalRefinement

variable {I : Order.Ideal (Set X)}

private theorem continuous_refinement :
    Continuous fun x : IdealRefinement I ↦
      (toBase.symm (IdealRefinement.toBase x) : LocalRefinement fun _ : X ↦ I) :=
  ⟨fun _ hW ↦ IdealRefinement.isOpen_iff.2 fun _ hx ↦
    have ⟨U, hU, hxU, E, hE, hUE⟩ := isOpen_iff.1 hW _ hx
    ⟨U, hU, hxU, E, hE, hUE⟩⟩

/-- A constant codense ideal preserves preconnectedness. -/
theorem preconnected_of_codense (h : Codense I) [PreconnectedSpace X] :
    PreconnectedSpace (LocalRefinement fun _ : X ↦ I) := by
  have hp := (IdealRefinement.isPreconnected isPreconnected_univ h.codenseOn_univ).image _
    continuous_refinement.continuousOn
  have hs : Function.Surjective (fun x : IdealRefinement I ↦
      (toBase.symm (IdealRefinement.toBase x) : LocalRefinement fun _ : X ↦ I)) :=
    fun x ↦ ⟨IdealRefinement.toBase.symm (toBase x), rfl⟩
  exact ⟨by simpa only [preimage_univ, image_univ, hs.range_eq] using hp⟩

/-- Regular targets cannot distinguish the refinement by a codense ideal from the base. -/
theorem continuous_of_codense (h : Codense I) {Y : Type*} [TopologicalSpace Y] [RegularSpace Y]
    {f : (LocalRefinement fun _ : X ↦ I) → Y} (hf : Continuous f) :
    Continuous (f ∘ toBase.symm) :=
  h.continuous_of_regularSpace (hf.comp continuous_refinement)

/-- A cozero complement in a codense refinement gives one in the original topology. -/
theorem cozeroComplemented_of_codense (h : Codense I)
    (hc : CozeroComplementedSpace (LocalRefinement fun _ : X ↦ I)) :
    CozeroComplementedSpace X := by
  let e : (LocalRefinement fun _ : X ↦ I) ≃ X := toBase
  constructor
  intro U hu
  obtain ⟨V, ⟨f, hf, hz⟩, hd, he⟩ := hc.out _ (hu.preimage continuous_toBase)
  refine ⟨e.symm ⁻¹' V, ⟨f ∘ e.symm, continuous_of_codense h hf, ?_⟩, ?_, ?_⟩
  · exact congrArg (fun s ↦ e.symm ⁻¹' s) hz
  · exact disjoint_left.mpr fun {_} hx hy ↦ disjoint_left.mp hd hx hy
  · refine dense_iff_inter_open.mpr ?_
    rintro W hw ⟨x, hx⟩
    obtain ⟨z, hz, hc'⟩ := he.inter_open_nonempty _ (hw.preimage continuous_toBase)
      ⟨e.symm x, hx⟩
    exact ⟨e z, hz, hc'⟩

/-- Refining by the intersection of maximal codense ideals makes nowhere dense sets closed. -/
theorem nodec_iInf {ι : Type*} {M : ι → Order.Ideal (Set X)} (h : ∀ i, IsMaxCodense (M i)) :
    NodecSpace (LocalRefinement fun _ : X ↦ ⨅ i, M i) := by
  let e : (LocalRefinement fun _ : X ↦ ⨅ i, M i) ≃ X := toBase
  intro A ha
  have hm : e.symm ⁻¹' A ∈ ⨅ i, M i := by
    apply Order.Ideal.mem_sInf.mpr
    rintro _ ⟨i, rfl⟩
    rcases (h i).mem_or (e.symm ⁻¹' A) with hn | ⟨E, hE, U, hu, ⟨x, hx⟩, hs⟩
    · exact hn
    have ht : e ⁻¹' U ⊆ closure A := by
      intro y hy
      refine mem_closure_iff.mpr ?_
      intro W hw hwy
      obtain ⟨V, hv, hyv, F, hF, hw'⟩ := hw _ hwy
      obtain ⟨z, hz, hn⟩ := (h i).codense _ (union_mem hE (iInf_le M i hF))
        (U ∩ V) (hu.inter hv) ⟨e y, hy, hyv⟩
      exact ⟨e.symm z, hw' ⟨hz.2, fun h ↦ hn (.inr h)⟩,
        (hs hz.1).resolve_left fun h ↦ hn (.inl h)⟩
    have hx' := interior_maximal ht (hu.preimage continuous_toBase) (a := e.symm x) hx
    exact (show e.symm x ∉ interior (closure A) from ha.symm ▸ notMem_empty _) hx' |>.elim
  exact isClosed_of_mem (E := e.symm ⁻¹' A) fun _ _ ↦ hm

end LocalRefinement

namespace OmegaRefinement

variable (h : OmegaResolvableSpace X)

/-- A maximal codense ideal concentrating on the indicated dense set. -/
def M (n : ℕ) : Order.Ideal (Set X) :=
  (exists_isMaxCodense_compl_mem (h.choose_spec.1 n)).choose

/-- Each of the selected ideals is maximal among codense ideals. -/
theorem maximal (n : ℕ) : IsMaxCodense (M h n) :=
  (exists_isMaxCodense_compl_mem (h.choose_spec.1 n)).choose_spec.1

private theorem compl_mem (n : ℕ) : (h.choose n)ᶜ ∈ M h n :=
  (exists_isMaxCodense_compl_mem (h.choose_spec.1 n)).choose_spec.2

/-- The intersection of all the selected ideals is codense. -/
theorem codense : Codense (⨅ n, M h n) :=
  fun _ hm ↦ (maximal h 0).codense _ (iInf_le (M h) 0 hm)

/-- The refinement keeping every selected set dense. -/
abbrev Space := LocalRefinement fun _ : X ↦ ⨅ n, M h n

/-- Nowhere dense sets are closed in the refinement. -/
theorem nodec : NodecSpace (Space h) := nodec_iInf (maximal h)

/-- The original disjoint dense sets stay dense. -/
theorem omegaResolvable : OmegaResolvableSpace (Space h) := by
  let e : Space h ≃ X := toBase
  refine ⟨fun n ↦ e ⁻¹' h.choose n, fun n ↦ dense_iff_inter_open.mpr ?_,
    fun _ _ hij ↦ (h.choose_spec.2 hij).preimage e⟩
  rintro W hw ⟨x, hx⟩
  obtain ⟨U, hu, hxu, A, ha, hs⟩ := hw _ hx
  obtain ⟨z, hz, hm⟩ := (maximal h n).codense _ (union_mem (iInf_le (M h) n ha)
    (compl_mem h n)) U hu ⟨_, hxu⟩
  exact ⟨e.symm z, hs ⟨hz, fun h ↦ hm (.inl h)⟩, by_contra fun h ↦ hm (.inr h)⟩

end OmegaRefinement

end TopologyByExample
