/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Sum
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Theorems.PolishSpacesAtlasV3
public import TopologyByExample.Theorems.PolishSpacesSmallStrata

/-!
# Zero-dimensional Polish closure and crowded wedge CDH transfers

This file proves the small set of sum and closed-point wedge transfer laws that complete the
classification of zero-dimensional Polish spaces (`20/20` patterns resolved with zero unresolved
candidates) and allow crowded locally compact summands to trigger wedge obstructions without an
explicit `Nontrivial` condition:

* `TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_left`,
  `TopologyByExample.PolishSpaces.sum_not_cdh_of_scattered_not_discrete_right`: disjoint sums with
  a non-discrete scattered summand are not countable dense homogeneous.
* `TopologyByExample.PolishSpaces.wedge_not_nowhereLocallyCompact_of_lc_crowded_left`,
  `TopologyByExample.PolishSpaces.wedge_not_homogeneous_of_lc_crowded_nlc`:
  crowded locally compact summands in a closed-point wedge witness failure of nowhere local
  compactness and homogeneity.
* `TopologyByExample.PolishSpaces.wedge_not_cdh_of_lc_crowded_nlc`:
  a closed-point wedge of a crowded locally compact Hausdorff space with a nowhere locally compact
  space has a non-closed invariant open locally compact locus and therefore fails countable dense
  homogeneity.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

private lemma nontrivial_of_hasClosedPoint_noIsolated {X : Type*} [TopologicalSpace X]
    [hX : HasClosedPoint X] (hno : ¬HasIsolatedPoint X) : Nontrivial X := by
  let x := ClosedPointWedge.canonicalBasepoint hX
  by_contra hnt
  rw [not_nontrivial_iff_subsingleton] at hnt
  have hopen : IsOpen ({x} : Set X) := by
    have : ({x} : Set X) = univ := eq_univ_of_forall fun y ↦ Subsingleton.elim y x
    rw [this]
    exact isOpen_univ
  exact hno ⟨x, hopen⟩

/-- A disjoint sum whose left summand is scattered and not discrete fails countable dense
homogeneity (the isolated points are not closed). -/
theorem sum_not_cdh_of_scattered_not_discrete_left {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology X] [SecondCountableTopology Y]
    [ScatteredSpace X] (hnd : ¬DiscreteTopology X) :
    ¬CountableDenseHomogeneousSpace (X ⊕ Y) := by
  intro _
  have hcl : IsClosed {z : X ⊕ Y | IsOpen ({z} : Set (X ⊕ Y))} :=
    (cdh_isClopen_isolatedPoints (X := X ⊕ Y)).isClosed
  have hnotall : ∃ x : X, ¬IsOpen ({x} : Set X) := by
    by_contra hall
    push Not at hall
    exact hnd (discreteTopology_iff_forall_isOpen.2 fun s ↦ by
      rw [← biUnion_of_singleton s]
      exact isOpen_biUnion fun x _ ↦ hall x)
  obtain ⟨x, hx⟩ := hnotall
  have hmem : Sum.inl x ∈ closure {z : X ⊕ Y | IsOpen ({z} : Set (X ⊕ Y))} := by
    rw [mem_closure_iff]
    intro U hUo hxU
    have hpre : IsOpen (Sum.inl ⁻¹' U : Set X) := hUo.preimage continuous_inl
    obtain ⟨u, huU, V, hVn, hVsub⟩ :=
      ScatteredSpace.exists_isolated (s := (Sum.inl ⁻¹' U : Set X)) ⟨x, hxU⟩
    obtain ⟨W, hWV, hWo, huW⟩ := mem_nhds_iff.1 hVn
    have huOpenX : IsOpen ({u} : Set X) := by
      have heq : ({u} : Set X) = W ∩ (Sum.inl ⁻¹' U) := by
        refine Subset.antisymm (singleton_subset_iff.2 ⟨huW, huU⟩) ?_
        rintro a ⟨haW, haU⟩
        exact hVsub ⟨hWV haW, haU⟩
      rw [heq]
      exact hWo.inter hpre
    refine ⟨Sum.inl u, huU, ?_⟩
    change IsOpen ({Sum.inl u} : Set (X ⊕ Y))
    rw [← image_singleton (f := Sum.inl)]
    exact Topology.IsOpenEmbedding.inl.isOpenMap _ huOpenX
  rw [hcl.closure_eq] at hmem
  have hxOpen : IsOpen ({x} : Set X) := by
    have : ({x} : Set X) = Sum.inl ⁻¹' ({Sum.inl x} : Set (X ⊕ Y)) := by
      ext y; simp
    rw [this]
    exact hmem.preimage continuous_inl
  exact hx hxOpen

/-- A disjoint sum whose right summand is scattered and not discrete fails countable dense
homogeneity. -/
theorem sum_not_cdh_of_scattered_not_discrete_right {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [SecondCountableTopology X] [SecondCountableTopology Y]
    [ScatteredSpace Y] (hnd : ¬DiscreteTopology Y) :
    ¬CountableDenseHomogeneousSpace (X ⊕ Y) := fun _ ↦
  sum_not_cdh_of_scattered_not_discrete_left (X := Y) (Y := X) hnd
    ((Homeomorph.countableDenseHomogeneousSpace_iff (Homeomorph.sumComm X Y)).1 inferInstance)

/-- A closed-point wedge with a crowded locally compact Hausdorff left summand is not nowhere
locally compact. -/
theorem wedge_not_nowhereLocallyCompact_of_lc_crowded_left {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [HasClosedPoint X] [HasClosedPoint Y]
    [LocallyCompactSpace X] (hno : ¬HasIsolatedPoint X) :
    ¬NowhereLocallyCompactSpace (ClosedPointWedge X Y) := by
  have _ : Nontrivial X := nontrivial_of_hasClosedPoint_noIsolated hno
  exact wedge_not_nowhereLocallyCompact_of_locallyCompact_left

/-- A closed-point wedge mixing a crowded locally compact Hausdorff left summand with a nowhere
locally compact right summand is not homogeneous. -/
theorem wedge_not_homogeneous_of_lc_crowded_nlc {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [HasClosedPoint X] [HasClosedPoint Y]
    [LocallyCompactSpace X] (hno : ¬HasIsolatedPoint X)
    [NowhereLocallyCompactSpace Y] :
    ¬HomogeneousSpace (ClosedPointWedge X Y) := by
  have _ : Nontrivial X := nontrivial_of_hasClosedPoint_noIsolated hno
  exact wedge_not_homogeneous_of_locallyCompact_nowhereLocallyCompact

/-- A closed-point wedge mixing a crowded locally compact Hausdorff left summand with a nowhere
locally compact right summand fails countable dense homogeneity, since its locally compact locus
is a non-closed invariant open set. -/
theorem wedge_not_cdh_of_lc_crowded_nlc {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [hX : HasClosedPoint X] [hY : HasClosedPoint Y]
    [SecondCountableTopology (ClosedPointWedge X Y)]
    [LocallyCompactSpace X] (hno : ¬HasIsolatedPoint X)
    [NowhereLocallyCompactSpace Y] :
    ¬CountableDenseHomogeneousSpace (ClosedPointWedge X Y) := by
  intro hcdh
  let x₀ := ClosedPointWedge.canonicalBasepoint hX
  let y₀ := ClosedPointWedge.canonicalBasepoint hY
  have hx₀ := ClosedPointWedge.isClosed_canonicalBasepoint hX
  have _ : CountableDenseHomogeneousSpace (WedgeAt X Y x₀ y₀) :=
    (Homeomorph.countableDenseHomogeneousSpace_iff
      (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y))).1 hcdh
  have _ : SecondCountableTopology (WedgeAt X Y x₀ y₀) :=
    (ClosedPointWedge.equivWedgeAt (X := X) (Y := Y)).symm.isInducing.secondCountableTopology
  let U : Set (WedgeAt X Y x₀ y₀) :=
    {z | ∃ K : Set (WedgeAt X Y x₀ y₀), IsCompact K ∧ K ∈ 𝓝 z}
  have hUo : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    rintro z ⟨K, hKc, hKz⟩
    exact Filter.mem_of_superset (interior_mem_nhds.2 hKz) fun w hw ↦
      ⟨K, hKc, mem_nhds_iff.2 ⟨interior K, interior_subset, isOpen_interior, hw⟩⟩
  have hUinv : ∀ h : WedgeAt X Y x₀ y₀ ≃ₜ WedgeAt X Y x₀ y₀, h '' U = U := fun h ↦ by
    ext w
    constructor
    · rintro ⟨z, ⟨K, hKc, hKz⟩, rfl⟩
      exact ⟨h '' K, hKc.image h.continuous, h.isOpenMap.image_mem_nhds hKz⟩
    · intro ⟨K, hKc, hKw⟩
      refine ⟨h.symm w, ⟨h.symm '' K, hKc.image h.symm.continuous, ?_⟩, h.apply_symm_apply w⟩
      exact h.symm.isOpenMap.image_mem_nhds hKw
  have hUcl : IsClosed U := (cdh_secondCountable_invariant_open_isClopen hUo hUinv).isClosed
  have hg_notU : (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∉ U := by
    rintro ⟨K, hKc, hKg⟩
    have hclR := WedgeAt.isClosedEmbedding_inr (Y := Y) (y₀ := y₀) hx₀
    exact (nowhereLocallyCompactSpace_iff_no_compact_nhds.1 inferInstance) y₀
      ⟨WedgeAt.inr ⁻¹' K,
        WedgeAt.continuous_inr.continuousAt.preimage_mem_nhds
          (by rw [WedgeAt.inr_base]; exact hKg),
        hclR.isCompact_preimage hKc⟩
  have hg_cl : (WedgeAt.glue : WedgeAt X Y x₀ y₀) ∈ closure U := by
    rw [mem_closure_iff]
    intro V hVo hgV
    have hVpre : IsOpen (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V) :=
      hVo.preimage WedgeAt.continuous_inl
    have hx₀V : x₀ ∈ WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V := by
      change WedgeAt.inl x₀ ∈ V
      rwa [WedgeAt.inl_base]
    have hne : ((WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V) \ {x₀}).Nonempty := by
      by_contra hempty
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
      have heq : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) ⁻¹' V = {x₀} :=
        Subset.antisymm hempty (singleton_subset_iff.2 hx₀V)
      exact hno ⟨x₀, heq ▸ hVpre⟩
    obtain ⟨x, hxV, hxx₀⟩ := hne
    obtain ⟨K, hKn, hKsub, hKc⟩ := LocallyCompactSpace.local_compact_nhds x ({x₀}ᶜ)
      (hx₀.isOpen_compl.mem_nhds hxx₀)
    obtain ⟨W, hWK, hWo, hxW⟩ := mem_nhds_iff.1 hKn
    have hWo' : IsOpen (WedgeAt.inl (x₀ := x₀) (y₀ := y₀) '' W) :=
      WedgeAt.isOpen_image_inl_of_notMem hWo (fun h ↦ hKsub (hWK h) rfl)
    have hxU : WedgeAt.inl (x₀ := x₀) (y₀ := y₀) x ∈ U :=
      ⟨WedgeAt.inl '' K, hKc.image WedgeAt.continuous_inl,
        mem_nhds_iff.2 ⟨WedgeAt.inl '' W, image_mono hWK, hWo', ⟨x, hxW, rfl⟩⟩⟩
    exact ⟨WedgeAt.inl x, hxV, hxU⟩
  exact hg_notU (hUcl.closure_eq ▸ hg_cl)

end TopologyByExample.PolishSpaces
