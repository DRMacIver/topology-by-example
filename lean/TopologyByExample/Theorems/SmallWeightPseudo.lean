/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Pseudoradiality at small weight

In a sequentially compact space a radially closed subset is countably compact.
Near a point in its closure it therefore meets every countable intersection of
closed neighbourhoods. A base indexed by countable ordinals now gives a
convergent transfinite sequence in the subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RadialMore

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem meet_closed_nhds {A : Set X} (ha : IsCountablyCompact A) {x : X}
    (hx : x ∈ closure A) {ι : Type u} {s : Set ι} (hs : s.Countable)
    (C : ι → Set X) (hn : ∀ i, C i ∈ 𝓝 x) (hc : ∀ i, IsClosed (C i)) :
    ∃ a ∈ A, ∀ i ∈ s, a ∈ C i := by
  by_contra! h
  have hcov : A ⊆ ⋃ i ∈ s, (C i)ᶜ := by
    intro a ha
    obtain ⟨i, hi, hm⟩ := h a ha
    exact mem_iUnion₂.mpr ⟨i, hi, hm⟩
  obtain ⟨t, _, ht, hcover⟩ := ha.elim_finite_subcover_image hs
    (fun i _ ↦ (hc i).isOpen_compl) hcov
  obtain ⟨a, hm, ha⟩ := mem_closure_iff_nhds.mp hx (⋂ i ∈ t, C i)
    ((biInter_mem ht).mpr fun i _ ↦ hn i)
  obtain ⟨i, hi, hna⟩ := mem_iUnion₂.mp (hcover ha)
  exact hna (mem_iInter₂.mp hm i hi)

/-- A regular sequentially compact space of weight at most aleph one is pseudoradial. -/
theorem pseudo_of_weight_le_aleph_one [RegularSpace X] [SeqCompactSpace X]
    {B : Set (Set X)} (hb : IsTopologicalBasis B) (hw : #B ≤ ℵ₁) : Pseudo X := by
  have emb : Nonempty (B ↪ OmegaOne) := by
    rw [← lift_mk_le', OrdinalCardinalities.omegaOne, lift_uzero, lift_aleph, Ordinal.lift_one]
    exact hw
  obtain ⟨e⟩ := emb
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  have hsc : IsSeqCompact A := by
    intro f hf
    obtain ⟨a, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq f
    exact ⟨a, ha.mem (fun i ↦ hf (φ i)) ht, φ, hφ, ht⟩
  let J := {U : B | x ∈ U.val}
  choose C hn hc hsub using fun i : J ↦
    exists_mem_nhds_isClosed_subset ((hb.isOpen i.val.property).mem_nhds i.property)
  let r (i : J) := e i.val
  have hr : Function.Injective r := e.injective.comp Subtype.val_injective
  choose f hf hm using fun a : OmegaOne ↦ meet_closed_nhds hsc.isCountablyCompact hx
    ((OmegaOne.countable_Iic a).preimage hr) C hn hc
  apply ha.mem hf
  apply tendsto_nhds.mpr
  intro U hu hU
  obtain ⟨V, hv, hxv, hs⟩ := hb.exists_subset_of_mem_open hU hu
  let i : J := ⟨⟨V, hv⟩, hxv⟩
  exact (eventually_ge_atTop (r i)).mono fun a h ↦ hs (hsub i (hm a i h))

/-- Under CH, weight at most the continuum suffices for pseudoradiality of a regular
sequentially compact space. -/
theorem pseudo_of_small_weight_ch [RegularSpace X] [SeqCompactSpace X] [WeightAtMostContinuum X]
    (h : Cardinal.continuum.{0} = Cardinal.aleph 1) : Pseudo X := by
  obtain ⟨B, hb, hw⟩ := WeightAtMostContinuum.out (X := X)
  have h' : continuum.{u} = aleph 1 := by
    simpa only [lift_continuum, lift_aleph, Ordinal.lift_one] using congrArg lift.{u, 0} h
  exact pseudo_of_weight_le_aleph_one hb (hw.trans_eq h')

end TopologyByExample.RadialMore
