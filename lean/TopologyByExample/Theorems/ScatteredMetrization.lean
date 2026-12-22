/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.LeafBundle023
public import TopologyByExample.Theorems.LeafBundle024
public import TopologyByExample.Theorems.LeafBundle025
public import TopologyByExample.Theorems.LeafBundle026
public import TopologyByExample.Theorems.LeafBundle027
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Metrization of first-countable scattered paracompact Hausdorff spaces

Scatteredness isolates one possible obstruction to local metrizability.
First countability then lets us combine countably many bases around it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

namespace ScatteredMetrization

variable {X : Type*} [TopologicalSpace X]

private def Good (x : X) := ∃ s ∈ 𝓝 x, PseudoMetrizableSpace s

private lemma restrict {s : Set X} {x : s} (h : Good x.val) : Good x := by
  obtain ⟨U, hu, hm⟩ := h
  exact ⟨Subtype.val ⁻¹' U, continuous_subtypeVal.continuousAt hu,
    (IsInducing.subtypeVal.restrictPreimage U).pseudoMetrizableSpace⟩

private lemma layer {K : Set X} (hk : IsClosed K)
    {B : Set (Set K)} (hb : LocallyFinite (fun b : B ↦ (b : Set K))) :
    LocallyFinite (fun b : B ↦ interior K ∩ (Subtype.val '' (b : Set K))) := by
  intro x
  by_cases hx : x ∈ K
  · obtain ⟨t, ht, hf⟩ := hb ⟨x, hx⟩
    obtain ⟨s, hs, hst⟩ := (mem_nhds_subtype K ⟨x, hx⟩ t).mp ht
    refine ⟨s, hs, hf.subset ?_⟩
    rintro b ⟨_, ⟨_, y, hy, rfl⟩, hz⟩
    exact ⟨y, hy, hst hz⟩
  · refine ⟨Kᶜ, hk.isOpen_compl.mem_nhds hx, Set.finite_empty.subset ?_⟩
    rintro b ⟨_, ⟨_, y, _, rfl⟩, hz⟩
    exact (hz y.property).elim

variable [ParacompactSpace X] [T2Space X] [FirstCountableTopology X]

private theorem one_point (x : X) (h : ∀ y, y ≠ x → Good y) :
    PseudoMetrizableSpace X := by
  classical
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  let K (n : ℕ) := (U n)ᶜ
  have hc (n) : IsClosed (K n) := (hu n).2.isClosed_compl
  have bases (n) : SigmaLocallyFiniteBase (K n) := by
    have : ParacompactSpace (K n) := (hc n).isClosedEmbedding_subtypeVal.paracompactSpace
    have : LocallyPseudoMetrizableSpace (K n) :=
      ⟨fun y ↦ restrict (h y.val fun he ↦ y.property (he ▸ (hu n).1))⟩
    have : PseudoMetrizableSpace (K n) := Smirnov.pseudo
    let := pseudoMetrizableSpacePseudoMetric (K n)
    exact sigmaLocallyFiniteBase_of_pseudoMetricSpace
  choose B hB hf using fun n ↦ (bases n).exists_basis
  let W (n m : ℕ) (b : B n m) := interior (K n) ∩ (Subtype.val '' (b : Set (K n)))
  let D : ℕ ⊕ (ℕ × ℕ) → Set (Set X) := Sum.elim (fun n ↦ {U n})
    (fun p ↦ range (W p.1 p.2))
  obtain ⟨e, he⟩ := exists_surjective_nat (ℕ ⊕ (ℕ × ℕ))
  suffices SigmaLocallyFiniteBase X from pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
  refine ⟨⟨D ∘ e, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩⟩
  · intro V hV
    obtain ⟨i, hi⟩ := mem_iUnion.mp hV
    change V ∈ D (e i) at hi
    revert hi
    cases e i with
    | inl n =>
      intro h
      exact (show V = U n from h) ▸ (hu n).2
    | inr p =>
      rintro ⟨b, rfl⟩
      obtain ⟨s, hs, heq⟩ := IsInducing.subtypeVal.isOpen_iff.mp
        ((hB p.1).isOpen (mem_iUnion.mpr ⟨p.2, b.property⟩))
      have eq : W p.1 p.2 b = interior (K p.1) ∩ s := by
        unfold W
        rw [← heq, image_preimage_eq_inter_range, Subtype.range_val]
        exact Set.ext fun y ↦ ⟨fun h ↦ ⟨h.1, h.2.1⟩,
          fun h ↦ ⟨h.1, h.2, interior_subset h.1⟩⟩
      rw [eq]
      exact isOpen_interior.inter hs
  · intro y V hy hv
    by_cases heq : y = x
    · subst y
      obtain ⟨n, hn⟩ := hb.mem_iff.mp (hv.mem_nhds hy)
      obtain ⟨i, hi⟩ := he (.inl n)
      exact ⟨U n, mem_iUnion.mpr ⟨i, by rw [Function.comp_apply, hi]; exact rfl⟩,
        (hu n).1, hn⟩
    obtain ⟨S, T, hs, ht, hys, hxt, hd⟩ := t2_separation heq
    obtain ⟨n, hn⟩ := hb.mem_iff.mp (ht.mem_nhds hxt)
    have hyi : y ∈ interior (K n) := mem_interior_iff_mem_nhds.mpr
      (mem_of_superset (hs.mem_nhds hys) (fun _ hz hzu ↦ Set.disjoint_left.mp hd hz (hn hzu)))
    let z : K n := ⟨y, interior_subset hyi⟩
    obtain ⟨b, hb', hz, hbu⟩ := (hB n).exists_subset_of_mem_open
      (show z ∈ Subtype.val ⁻¹' V from hy) (hv.preimage continuous_subtypeVal)
    obtain ⟨m, hm⟩ := mem_iUnion.mp hb'
    obtain ⟨i, hi⟩ := he (.inr (n, m))
    refine ⟨W n m ⟨b, hm⟩, mem_iUnion.mpr ⟨i, ?_⟩, ⟨hyi, z, hz, rfl⟩, ?_⟩
    · rw [Function.comp_apply, hi]
      exact mem_range_self _
    · rintro _ ⟨_, a, ha, rfl⟩
      exact hbu ha
  · intro i
    rw [Function.comp_apply]
    cases e i with
    | inl n => exact locallyFinite_of_finite (fun b : ({U n} : Set (Set X)) ↦ (b : Set X))
    | inr p => exact (layer (hc p.1) (hf p.1 p.2)).on_range

end ScatteredMetrization

open ScatteredMetrization

/-- A first-countable scattered paracompact Hausdorff space is metrizable. -/
theorem metrizableSpace_of_firstCountable_scattered_paracompact {X : Type*} [TopologicalSpace X]
    [FirstCountableTopology X] [ScatteredSpace X] [ParacompactSpace X] [T2Space X] :
    MetrizableSpace X := by
  have : LocallyPseudoMetrizableSpace X := by
    constructor
    intro y
    change Good y
    by_contra hy
    obtain ⟨x, hx, U, hu, hiso⟩ := scatteredSpace_iff_exists_isolated.mp
      (inferInstance : ScatteredSpace X) {z | ¬ Good z} ⟨y, hy⟩
    obtain ⟨K, hk, hc, hku⟩ := exists_mem_nhds_isClosed_subset hu
    have : ParacompactSpace K := hc.isClosedEmbedding_subtypeVal.paracompactSpace
    apply hx
    refine ⟨K, hk, one_point ⟨x, mem_of_mem_nhds hk⟩ ?_⟩
    intro z hz
    apply ScatteredMetrization.restrict
    by_contra hn
    exact hz (Subtype.ext (hiso ⟨hku z.property, hn⟩))
  have : PseudoMetrizableSpace X := Smirnov.pseudo
  infer_instance

end TopologyByExample
