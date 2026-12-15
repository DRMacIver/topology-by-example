/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SumWeakSeparationTransfers
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.LocalOrder

/-!
# Properties reflected to the summands of a disjoint sum

A summand of a disjoint sum is clopen. Several properties pass to a clopen summand:

* being a `k₁`-space (`CompactlyCoherentSpace`), and being a `k_{ω,1}`-space;
* having a σ-locally finite `k`-network;
* being locally orderable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Compact coherence -/

/-- If the trace of `A` on the preimage of a set `K'` of the sum is closed, then the trace of the
image of `A` on `K'` is closed. -/
theorem isClosed_trace_inl {K' : Set (X ⊕ Y)} {A : Set X}
    (hA : IsClosed ((Subtype.val : (Sum.inl ⁻¹' K' : Set X) → X) ⁻¹' A)) :
    IsClosed ((Subtype.val : K' → X ⊕ Y) ⁻¹' (Sum.inl '' A)) := by
  set C : Set K' := (Subtype.val : K' → X ⊕ Y) ⁻¹' range Sum.inl with hC
  have hCc : IsClosed C := isClosed_preimage_range_inl continuous_subtypeVal
  obtain ⟨fX, hfX, hfe⟩ := exists_lift_left (X := X) (Y := Y)
    (continuous_subtypeVal : Continuous (Subtype.val : K' → X ⊕ Y)) C
    (fun k hk ↦ by obtain ⟨x, hx⟩ := hk; exact ⟨x, hx.symm⟩)
  let θ : C → (Sum.inl ⁻¹' K' : Set X) := fun c ↦ ⟨fX c, by
    change Sum.inl (fX c) ∈ K'
    rw [← hfe c]; exact c.val.property⟩
  have hθ : Continuous θ := hfX.subtype_mk _
  have : (Subtype.val : K' → X ⊕ Y) ⁻¹' (Sum.inl '' A) =
      Subtype.val '' (θ ⁻¹' ((Subtype.val : (Sum.inl ⁻¹' K' : Set X) → X) ⁻¹' A)) := by
    ext z
    constructor
    · rintro ⟨a, ha, haz⟩
      have hzC : z ∈ C := ⟨a, haz⟩
      refine ⟨⟨z, hzC⟩, ?_, rfl⟩
      have h1 := hfe ⟨z, hzC⟩
      have h2 : fX ⟨z, hzC⟩ = a := Sum.inl_injective (h1.symm.trans haz.symm)
      change fX ⟨z, hzC⟩ ∈ A
      rw [h2]; exact ha
    · rintro ⟨c, hc, rfl⟩
      refine ⟨fX c, hc, ?_⟩
      exact (hfe c).symm
  rw [this]
  exact hCc.isClosedEmbedding_subtypeVal.isClosedMap _ (hA.preimage hθ)

/-- A summand of a `k₁`-space sum is a `k₁`-space. -/
theorem compactlyCoherent_left_of_sum [CompactlyCoherentSpace (X ⊕ Y)] :
    CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A hA ↦ ?_
  have : IsClosed (Sum.inl '' A : Set (X ⊕ Y)) := by
    rw [CompactlyCoherentSpace.isClosed_iff]
    intro K' hK'
    exact isClosed_trace_inl
      (hA _ ((IsClosedEmbedding.inl (X := X) (Y := Y)).isCompact_preimage hK'))
  have h2 := this.preimage (continuous_inl (X := X) (Y := Y))
  rwa [Sum.inl_injective.preimage_image] at h2

/-- A summand of a `k_{ω,1}`-space sum is a `k_{ω,1}`-space. -/
theorem kOmega_left_of_sum [CompactTests.KOmega false (X ⊕ Y)] :
    CompactTests.KOmega false X := by
  obtain ⟨K, hmono, hcomp, -, hcover, hcoh⟩ := CompactTests.KOmega.out (haus := false) (X := X ⊕ Y)
  refine ⟨fun n ↦ Sum.inl ⁻¹' K n, fun m n hmn ↦ preimage_mono (hmono hmn),
    fun n ↦ (IsClosedEmbedding.inl (X := X) (Y := Y)).isCompact_preimage (hcomp n),
    fun h ↦ by simp at h, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    have : (Sum.inl x : X ⊕ Y) ∈ ⋃ n, K n := by rw [hcover]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp this
    exact mem_iUnion.mpr ⟨n, hn⟩
  · intro A hA
    have : IsClosed (Sum.inl '' A : Set (X ⊕ Y)) :=
      hcoh _ fun n ↦ isClosed_trace_inl (hA n)
    have h2 := this.preimage (continuous_inl (X := X) (Y := Y))
    rwa [Sum.inl_injective.preimage_image] at h2

/-- A summand of a `k₁`-space sum is a `k₁`-space. -/
theorem compactlyCoherent_right_of_sum [CompactlyCoherentSpace (X ⊕ Y)] :
    CompactlyCoherentSpace Y := by
  have : CompactlyCoherentSpace (Y ⊕ X) :=
    (CompactTests.coherent_iff (Homeomorph.sumComm X Y)).mp ‹_›
  exact compactlyCoherent_left_of_sum (X := Y) (Y := X)

/-- A summand of a `k_{ω,1}`-space sum is a `k_{ω,1}`-space. -/
theorem kOmega_right_of_sum [CompactTests.KOmega false (X ⊕ Y)] :
    CompactTests.KOmega false Y := by
  have : CompactTests.KOmega false (Y ⊕ X) :=
    (CompactTests.omega_iff (Homeomorph.sumComm X Y)).mp ‹_›
  exact kOmega_left_of_sum (X := Y) (Y := X)

/-! ### Local orderability -/

/-- A summand of a locally orderable sum is locally orderable. -/
theorem locallyOrderable_left_of_sum [h : LocallyOrderableSpace (X ⊕ Y)] :
    LocallyOrderableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU, o, ho⟩ := h.out (Sum.inl x)
  let : LinearOrder U := o
  have : OrderTopology U := ho
  let p : U := ⟨Sum.inl x, mem_of_mem_nhds hU⟩
  let W : Set U := Subtype.val ⁻¹' range Sum.inl
  have hW : IsOpen W := isOpen_range_inl.preimage continuous_subtypeVal
  have hpW : p ∈ W := ⟨x, rfl⟩
  let C : Set U := ordConnectedComponent W p
  have hCp : C ∈ 𝓝 p := ordConnectedComponent_mem_nhds.2 (hW.mem_nhds hpW)
  have hCW : C ⊆ W := ordConnectedComponent_subset
  let S : Set (X ⊕ Y) := Subtype.val '' C
  have hS : S ∈ 𝓝 (Sum.inl x) := by
    obtain ⟨u, hu, huC⟩ := (mem_nhds_subtype _ p C).mp hCp
    refine mem_of_superset (inter_mem hu hU) ?_
    rintro z ⟨hz1, hz2⟩
    exact ⟨⟨z, hz2⟩, huC hz1, rfl⟩
  have hSr : S ⊆ range Sum.inl := by
    rintro _ ⟨c, hc, rfl⟩
    exact hCW hc
  refine ⟨Sum.inl ⁻¹' S, continuous_inl.continuousAt.preimage_mem_nhds hS, ?_⟩
  have himg : Sum.inl '' (Sum.inl ⁻¹' S) = S := image_preimage_eq_of_subset hSr
  let e : ↥(Sum.inl ⁻¹' S : Set X) ≃ₜ ↥C :=
    (((IsEmbedding.inl (X := X) (Y := Y)).homeomorphImage _).trans
      (Homeomorph.setCongr himg)).trans
      ((IsEmbedding.subtypeVal (p := fun u : (X ⊕ Y) ↦ u ∈ U)).homeomorphImage C).symm
  exact (Homeomorph.linearlyOrderable_iff e).mpr ⟨inferInstance, inferInstance⟩

/-- A summand of a locally orderable sum is locally orderable. -/
theorem locallyOrderable_right_of_sum [LocallyOrderableSpace (X ⊕ Y)] :
    LocallyOrderableSpace Y := by
  have : LocallyOrderableSpace (Y ⊕ X) :=
    (Homeomorph.locallyOrderableSpace_iff (Homeomorph.sumComm X Y)).mp ‹_›
  exact locallyOrderable_left_of_sum (X := Y) (Y := X)

/-! ### σ-locally finite `k`-networks -/

/-- A summand of a sum with a σ-locally finite `k`-network has one. -/
theorem sigmaLocallyFiniteKNetwork_left_of_sum [SigmaLocallyFiniteKNetwork (X ⊕ Y)] :
    SigmaLocallyFiniteKNetwork X :=
  SigmaLocallyFiniteKNetwork.of_isInducing (IsEmbedding.inl (X := X) (Y := Y)).isInducing

/-- A summand of a sum with a σ-locally finite `k`-network has one. -/
theorem sigmaLocallyFiniteKNetwork_right_of_sum [SigmaLocallyFiniteKNetwork (X ⊕ Y)] :
    SigmaLocallyFiniteKNetwork Y :=
  SigmaLocallyFiniteKNetwork.of_isInducing (IsEmbedding.inr (X := X) (Y := Y)).isInducing

end TopologyByExample.SatX2
