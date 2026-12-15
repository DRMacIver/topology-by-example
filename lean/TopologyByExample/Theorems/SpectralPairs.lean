/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Topology.Spectral.ConstructibleTopology

/-!
# Connected quasicomponents and compact generation

A basis of compact opens makes it possible to separate quasicomponents by
finite choices. The constructible topology gives compact Hausdorff tests
for the topology of a spectral space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

private def quasi (x : X) : Set X := {y | ∀ K : Set X, IsClopen K → x ∈ K → y ∈ K}

private theorem quasi_closed (x : X) : IsClosed (quasi x) := by
  have he : quasi x = ⋂ K : {K : Set X // IsClopen K ∧ x ∈ K}, K.val := by
    ext y
    exact ⟨fun h ↦ mem_iInter.mpr fun K ↦ h K.val K.property.1 K.property.2,
      fun h K hc hx ↦ mem_iInter.mp h ⟨K, hc, hx⟩⟩
  rw [he]
  exact isClosed_iInter fun K ↦ K.property.1.isClosed

private theorem quasi_avoid {x : X} {D : Set X} (hd : IsCompact D)
    (hn : ∀ y ∈ D, y ∉ quasi x) :
    ∃ K : Set X, IsClopen K ∧ x ∈ K ∧ D ⊆ Kᶜ := by
  refine hd.induction_on ⟨univ, isClopen_univ, trivial, empty_subset _⟩
    (fun _ _ hs ⟨K, hc, hx, ht⟩ ↦ ⟨K, hc, hx, hs.trans ht⟩) ?_ ?_
  · rintro _ _ ⟨K, hc, hx, ht⟩ ⟨L, hl, hx', ht'⟩
    exact ⟨_, hc.inter hl, ⟨hx, hx'⟩, fun _ hy hh ↦
      hy.elim (fun h ↦ ht h hh.1) (fun h ↦ ht' h hh.2)⟩
  intro y hy
  have h := hn y hy
  unfold quasi at h
  simp only [mem_ofPred_eq] at h
  push Not at h
  obtain ⟨K, hc, hx, hy'⟩ := h
  exact ⟨_, mem_nhdsWithin_of_mem_nhds (hc.isClosed.isOpen_compl.mem_nhds hy'),
    K, hc, hx, Subset.rfl⟩

/-- Compactness removes the points where a tentative separation of the
quasicomponent overlaps or fails to cover. -/
theorem ConnectedQuasicomponents.of_coherent [CompactSpace X] [CoherentSpace X]
    [PrespectralSpace X] : ConnectedQuasicomponents X := by
  constructor
  intro x y hy
  have hx : x ∈ quasi x := fun _ _ h ↦ h
  by_contra! hn
  apply hy
  refine IsPreconnected.subset_connectedComponent (s := quasi x) ?_ hx hn
  intro U V hu hv hcover hqu hqv
  by_contra h
  obtain ⟨P, hpc, hp, hqp, hpu⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
    ((quasi_closed x).inter hv.isClosed_compl).isCompact hu
    (fun _ hz ↦ (hcover hz.1).resolve_right hz.2)
  obtain ⟨Q, hqc, hq, hqq, hqv'⟩ := PrespectralSpace.exists_isCompact_and_isOpen_between
    ((quasi_closed x).inter hu.isClosed_compl).isCompact hv
    (fun _ hz ↦ (hcover hz.1).resolve_left hz.2)
  have hc : quasi x ⊆ P ∪ Q := by
    intro z hz
    by_cases hz' : z ∈ V
    · exact .inr (hqq ⟨hz, fun h' ↦ h ⟨z, hz, h', hz'⟩⟩)
    exact .inl (hqp ⟨hz, hz'⟩)
  have hd := ((hp.union hq).isClosed_compl.isCompact).union
    (CoherentSpace.isCompact_inter P Q hpc (IsOpen.isSaturated hp) hqc (IsOpen.isSaturated hq))
  obtain ⟨K, hk, hxk, hs⟩ := quasi_avoid (x := x) hd fun z hz hz' ↦ hz.elim
    (fun h ↦ h (hc hz')) (fun h' ↦ h ⟨z, hz', hpu h'.1, hqv' h'.2⟩)
  have hk' : IsClopen (K ∩ P) := by
    have he : (K ∩ P)ᶜ = Kᶜ ∪ Q := by
      ext z
      constructor
      · intro hz
        by_cases h' : z ∈ K
        · exact .inr ((show z ∈ P ∪ Q from by_contra fun h ↦ hs (.inl h) h').resolve_left
            fun hp ↦ hz ⟨h', hp⟩)
        exact .inl h'
      exact fun hz h ↦ hz.elim (fun h' ↦ h' h.1) (fun h' ↦ hs (.inr ⟨h.2, h'⟩) h.1)
    exact ⟨isOpen_compl_iff.mp (he ▸ (hk.isClosed.isOpen_compl.union hq)), hk.isOpen.inter hp⟩
  rcases hqu with ⟨a, ha, hau⟩
  rcases hqv with ⟨b, hb, hbv⟩
  by_cases hxp : x ∈ K ∩ P
  · exact h ⟨b, hb, hpu (hb _ hk' hxp).2, hbv⟩
  exact ha _ hk'.compl hxp ⟨ha _ hk hxk, hqp ⟨ha, fun hav ↦ h ⟨a, ha, hau, hav⟩⟩⟩

namespace Spectral

private abbrev forget (X : Type*) [TopologicalSpace X] : WithConstructibleTopology X → X :=
  WithTopology.ofTopology

private theorem patch_clopen {U : Set X} (hu : IsOpen U) (hc : IsCompact U) :
    IsClopen (forget X ⁻¹' U) :=
  ⟨WithConstructibleTopology.isClosed_iff.mpr (hc.isClosed_constructibleTopology_of_isOpen hu),
   WithConstructibleTopology.isOpen_iff.mpr (hc.isOpen_constructibleTopology_of_isOpen hu)⟩

private theorem patch_t2 [T0Space X] [PrespectralSpace X] :
    T2Space (WithConstructibleTopology X) := by
  suffices h : TotallySeparatedSpace (WithConstructibleTopology X) from inferInstance
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y hxy
  obtain ⟨U, hu, (⟨hx, hy⟩ | ⟨hy, hx⟩)⟩ :=
    exists_isOpen_xor_mem ((WithTopology.ofTopology_injective (constructibleTopology X)).ne hxy)
  · obtain ⟨V, ⟨hv, hc⟩, hx', hs⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hu
    exact ⟨_, patch_clopen hv hc, hx', fun h ↦ hy (hs h)⟩
  obtain ⟨V, ⟨hv, hc⟩, hy', hs⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hy hu
  exact ⟨_, (patch_clopen hv hc).compl, fun h ↦ hx (hs h), fun h ↦ h hy'⟩

private theorem patch_continuous [PrespectralSpace X] : Continuous (forget X) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨V, ⟨hv, hc⟩, hx', hs⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show forget X x ∈ U from hx) hu
  exact mem_of_superset ((patch_clopen hv hc).isOpen.mem_nhds hx') (preimage_mono hs)

private theorem test_specializes {s : Set X} {x y : X} (hy : y ⤳ x) (hx : x ∈ s)
    (h : ∀ f : ULift.{u} unitInterval → X, Continuous f → IsOpen (f ⁻¹' s)) : y ∈ s := by
  classical
  by_contra hn
  let f : ULift.{u} unitInterval → X := fun t ↦ if t.down = 0 then x else y
  have hf : Continuous f := by
    refine continuous_def.mpr fun U hu ↦ ?_
    by_cases hxu : x ∈ U
    · have he : f ⁻¹' U = univ := eq_univ_of_forall fun t ↦ by
        simp only [mem_preimage, f]
        split
        · exact hxu
        exact hy.mem_open hu hxu
      rw [he]
      exact isOpen_univ
    by_cases hyu : y ∈ U
    · have he : f ⁻¹' U = ULift.down ⁻¹' ({0}ᶜ : Set unitInterval) := by
        ext t
        by_cases he : t.down = 0 <;> simp [f, he, hxu, hyu]
      rw [he]
      exact isOpen_compl_singleton.preimage continuous_uliftDown
    have he : f ⁻¹' U = ∅ := by
      ext t
      by_cases he : t.down = 0 <;> simp [f, he, hxu, hyu]
    rw [he]
    exact isOpen_empty
  have ht : IsOpen ({0} : Set unitInterval) := by
    have he : ULift.up ⁻¹' (f ⁻¹' s) = ({0} : Set unitInterval) := by
      ext t
      by_cases he : t = 0 <;> simp [f, he, hx, hn]
    rw [← he]
    exact (h f hf).preimage continuous_uliftUp
  exact one_ne_zero (show (1 : unitInterval) ∈ ({0} : Set unitInterval) from
    (IsClopen.eq_univ ⟨isClosed_singleton, ht⟩ (singleton_nonempty 0)).symm ▸ trivial)

/-- The constructible topology and single specialization pairs give enough
compact Hausdorff tests to detect every open subset of a spectral space. -/
theorem k2 [SpectralSpace X] : CompactlyGeneratedSpace X := by
  apply compactlyGeneratedSpace_of_isOpen
  intro s h
  have : T2Space (WithConstructibleTopology X) := patch_t2
  have hc := (h _ _ patch_continuous).isClosed_compl.isCompact
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  suffices ∃ U ∈ 𝓝 x, ∀ y ∈ (forget X ⁻¹' s)ᶜ, forget X y ∉ U by
    obtain ⟨U, hu, hh⟩ := this
    exact mem_of_superset hu fun y hy ↦ by_contra fun hn ↦
      hh (WithTopology.toTopology _ y) hn hy
  refine hc.induction_on ⟨univ, univ_mem, fun _ h ↦ h.elim⟩
    (fun _ _ hs ⟨U, hu, he⟩ ↦ ⟨U, hu, fun _ h ↦ he _ (hs h)⟩) ?_ ?_
  · rintro _ _ ⟨U, hu, he⟩ ⟨V, hv, he'⟩
    exact ⟨_, inter_mem hu hv, fun _ h hm ↦
      h.elim (fun h' ↦ he _ h' hm.1) (fun h' ↦ he' _ h' hm.2)⟩
  intro y hy
  have hn : ¬ forget X y ⤳ x :=
    fun h' ↦ hy (test_specializes (s := s) (y := forget X y) h' hx (h _))
  rw [specializes_iff_forall_open] at hn
  push Not at hn
  obtain ⟨U, hu, hxu, hyu⟩ := hn
  obtain ⟨V, ⟨hv, hc⟩, hxv, hs⟩ :=
    PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxu hu
  exact ⟨(forget X ⁻¹' V)ᶜ, mem_nhdsWithin_of_mem_nhds
    ((patch_clopen hv hc).isClosed.isOpen_compl.mem_nhds (fun h ↦ hyu (hs h))),
    V, hv.mem_nhds hxv, fun _ h ↦ h⟩

end Spectral

end TopologyByExample
