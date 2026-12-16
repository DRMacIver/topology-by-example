/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.MetricSigmaBasis

/-!
# Pseudometrization from paracompactness and local pseudometrics

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Smirnov

variable {X : Type*} [TopologicalSpace X]

private theorem lift_layer {K V : Set X} (hk : IsClosed K)
    {B : Set (Set K)} (hb : LocallyFinite (fun b : B ↦ (b : Set K))) (x : X) :
    ∃ t ∈ 𝓝 x, {b : B | ((V ∩ (Subtype.val '' (b : Set K))) ∩ t).Nonempty}.Finite := by
  by_cases hx : x ∈ K
  · obtain ⟨t, ht, hf⟩ := hb ⟨x, hx⟩
    obtain ⟨s, hs, hst⟩ := (mem_nhds_subtype K ⟨x, hx⟩ t).mp ht
    refine ⟨s, hs, hf.subset ?_⟩
    rintro b ⟨_, ⟨_, y, hy, rfl⟩, hz⟩
    exact ⟨y, hy, hst hz⟩
  · refine ⟨Kᶜ, hk.isOpen_compl.mem_nhds hx, Set.finite_empty.subset ?_⟩
    rintro b ⟨_, ⟨_, y, _, rfl⟩, hz⟩
    exact (hz y.property).elim

/-- A locally finite refinement lets the bases of the closed charts be combined by level. -/
theorem pseudo [LocallyPseudoMetrizableSpace X] [R1Space X] [ParacompactSpace X] :
    PseudoMetrizableSpace X := by
  classical
  have charts (x : X) : ∃ K ∈ 𝓝 x, IsClosed K ∧ SigmaLocallyFiniteBase K := by
    obtain ⟨S, hs, hm⟩ := LocallyPseudoMetrizableSpace.out x
    obtain ⟨K, hk, hc, hks⟩ := exists_mem_nhds_isClosed_subset hs
    have : PseudoMetrizableSpace K := (IsEmbedding.inclusion hks).isInducing.pseudoMetrizableSpace
    let := pseudoMetrizableSpacePseudoMetric K
    exact ⟨K, hk, hc, sigmaLocallyFiniteBase_of_pseudoMetricSpace⟩
  choose K hm hc hb using charts
  obtain ⟨V, ho, hcov, hv, hsub⟩ := precise_refinement (fun x ↦ interior (K x))
    (fun _ ↦ isOpen_interior) (iUnion_eq_univ_iff.mpr fun x ↦
      ⟨x, mem_interior_iff_mem_nhds.mpr (hm x)⟩)
  choose B hB hf using fun i ↦ (hb i).exists_basis
  let W (n : ℕ) (i : X) (b : B i n) := V i ∩ (Subtype.val '' (b : Set (K i)))
  let D (n : ℕ) := ⋃ i, range (W n i)
  suffices SigmaLocallyFiniteBase X from pseudoMetrizableSpace_of_sigmaLocallyFiniteBase
  refine ⟨⟨D, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩⟩
  · intro U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    obtain ⟨i, b, rfl⟩ := mem_iUnion.mp hn
    obtain ⟨s, hs, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp
      ((hB i).isOpen (mem_iUnion.mpr ⟨n, b.property⟩))
    have eq : W n i b = V i ∩ s := by
      unfold W
      rw [← he, image_preimage_eq_inter_range, Subtype.range_val]
      exact Set.ext fun y ↦ ⟨fun h ↦ ⟨h.1, h.2.1⟩,
        fun h ↦ ⟨h.1, h.2, interior_subset (hsub i h.1)⟩⟩
    rw [eq]
    exact (ho i).inter hs
  · intro x U hx hu
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov x
    let z : K i := ⟨x, interior_subset (hsub i hi)⟩
    obtain ⟨b, hb', hz, hbu⟩ := (hB i).exists_subset_of_mem_open
      (show z ∈ Subtype.val ⁻¹' U from hx) (hu.preimage continuous_subtypeVal)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hb'
    refine ⟨W n i ⟨b, hn⟩, mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨i, mem_range_self _⟩⟩,
      ⟨hi, z, hz, rfl⟩, ?_⟩
    rintro _ ⟨_, y, hy, rfl⟩
    exact hbu hy
  · intro n x
    obtain ⟨s, hs, hi⟩ := hv x
    choose t ht htf using fun i ↦ lift_layer (V := V i) (hc i) (hf i n) x
    refine ⟨s ∩ ⋂ i ∈ {i | (V i ∩ s).Nonempty}, t i,
      inter_mem hs ((biInter_mem hi).mpr fun i _ ↦ ht i), ?_⟩
    apply Set.Finite.of_finite_image (f := fun b : D n ↦ (b : Set X)) _
      Subtype.val_injective.injOn
    refine (hi.biUnion fun i _ ↦ (htf i).image (W n i)).subset ?_
    rintro _ ⟨b, ⟨y, hy, hys, hyt⟩, rfl⟩
    obtain ⟨i, a, ha⟩ := mem_iUnion.mp b.property
    change y ∈ (b : Set X) at hy
    change (b : Set X) ∈ _
    rw [← ha] at hy ⊢
    have his : (V i ∩ s).Nonempty := ⟨y, hy.1, hys⟩
    exact mem_iUnion₂.mpr ⟨i, his, a, ⟨y, hy, mem_iInter₂.mp hyt i his⟩, rfl⟩

end TopologyByExample.Smirnov
