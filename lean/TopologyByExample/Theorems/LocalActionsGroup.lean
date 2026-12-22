/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalActionsGroupComplete
public import TopologyByExample.Theorems.LocalActions
import TopologyByExample.Spaces.QuasicomponentPairs
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.StrongLocalConnected
import TopologyByExample.Theorems.TotallySeparatedInversion

/-!
# Complete metrizability from compact-open inversion

In a strongly locally homogeneous nowhere locally compact space, continuity
of inversion forces a compact set to separate two open sets in each open
component. For spaces admitting a compatible group structure this yields
complete metrizability in the metrizable case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X] [StronglyLocallyHomogeneousSpace X]

private def orbitOff (K : Set X) (z : X) : Set X :=
  {w | ∃ g : X ≃ₜ X, g z = w ∧ ∀ k ∈ K, g k = k}

private theorem orbit_open [T2Space X] {K : Set X} (hk : IsCompact K) {z : X} (hz : z ∉ K) :
    IsOpen (orbitOff K z) ∧ IsOpen (Kᶜ \ orbitOff K z) := by
  constructor
  · apply isOpen_iff_forall_mem_open.mpr
    rintro _ ⟨g, rfl, hg⟩
    have hg' : g z ∈ Kᶜ := fun h ↦ hz (g.injective (hg _ h) ▸ h)
    obtain ⟨V, hv, hgv, hs, hm⟩ :=
      StronglyLocallyHomogeneousSpace.out _ _ hk.isClosed.isOpen_compl hg'
    refine ⟨V, ?_, hv, hgv⟩
    intro y hy
    obtain ⟨h, he, hf⟩ := hm _ hgv y hy
    exact ⟨g.trans h, he, fun k h' ↦ by
      rw [Homeomorph.trans_apply, hg k h']
      exact hf _ (fun hkv ↦ hs hkv h')⟩
  · apply isOpen_iff_forall_mem_open.mpr
    rintro x ⟨hx, hn⟩
    obtain ⟨V, hv, hxv, hs, hm⟩ :=
      StronglyLocallyHomogeneousSpace.out _ _ hk.isClosed.isOpen_compl hx
    refine ⟨V, ?_, hv, hxv⟩
    intro y hy
    refine ⟨hs hy, ?_⟩
    rintro ⟨g, rfl, hg⟩
    obtain ⟨h, he, hf⟩ := hm _ hy x hxv
    exact hn ⟨g.trans h, he, fun k h' ↦ by
      rw [Homeomorph.trans_apply, hg k h']
      exact hf _ (fun hkv ↦ hs hkv h')⟩

variable [CompactOpenHomeoGroup X]

private theorem compact_separator [T2Space X] [NowhereLocallyCompactSpace X]
    {C : Set X} (hc : IsOpen C) {x y : X} (hx : x ∈ C) (hy : y ∈ C) (hne : x ≠ y) :
    ∃ K A B : Set X, IsCompact K ∧ IsOpen A ∧ IsOpen B ∧ Disjoint A B ∧
      Kᶜ ⊆ A ∪ B ∧ (C ∩ A).Nonempty ∧ (C ∩ B).Nonempty := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  obtain ⟨U, W, hu, hw, hxu, hyw, hd⟩ := t2_separation hne
  let D := Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f {x} U}
  have ho : IsOpen D :=
    (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton hu).preimage continuous_induced_dom
  obtain ⟨S, hs, he⟩ := isOpen_induced_iff.mp
    (ho.preimage (CompactOpenHomeoGroup.continuous_symm (X := X)))
  have hi : Homeomorph.refl X ∈ Homeomorph.symm ⁻¹' D := by simp [D, MapsTo, hxu]
  rw [← he] at hi
  obtain ⟨K, V, hk, hv, hxv, test⟩ := compactOpenControl x hs hi
  have escape (p : X) (T : Set X) (ht : IsOpen T) (hp : p ∈ T) : ∃ z ∈ T, z ∉ K := by
    apply not_subset.mp
    intro h
    exact nowhereLocallyCompactSpace_iff_no_compact_nhds.mp inferInstance p
      ⟨K, mem_of_superset (ht.mem_nhds hp) h, hk⟩
  obtain ⟨L, hl, hxl, hsub, hm⟩ :=
    StronglyLocallyHomogeneousSpace.out x _ (hv.inter hc) ⟨hxv, hx⟩
  obtain ⟨z, hzl, hz⟩ := escape x L hl hxl
  obtain ⟨g, hg, hfix⟩ := hm z hzl x hxl
  have hA : orbitOff K z ⊆ U := by
    rintro _ ⟨f, rfl, hf⟩
    have h : f.symm.trans g ∈ Homeomorph.symm ⁻¹' D := by
      rw [← he]
      apply test
      intro k hkk
      rw [Homeomorph.trans_apply, f.symm_apply_eq.mpr (hf k hkk).symm]
      by_cases hkl : k ∈ L
      · right
        refine ⟨(hsub hkl).1, (hsub ?_).1⟩
        by_contra hn
        exact hn ((g.injective (hfix (g k) hn)).symm ▸ hkl)
      exact Or.inl (hfix _ hkl)
    have h' : f (g.symm x) ∈ U := (show MapsTo (f.symm.trans g).symm {x} U from h) rfl
    rwa [g.symm_apply_eq.mpr hg.symm] at h'
  obtain ⟨w, ⟨hw', hwc⟩, hwk⟩ := escape y _ (hw.inter hc) ⟨hyw, hy⟩
  obtain ⟨ha, hb⟩ := orbit_open hk hz
  refine ⟨K, orbitOff K z, Kᶜ \ orbitOff K z, hk, ha, hb, disjoint_sdiff_self_right,
    fun t ht ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨ht, h⟩, ?_, ?_⟩
  · exact ⟨z, (hsub hzl).2, Homeomorph.refl _, rfl, fun _ _ ↦ rfl⟩
  · exact ⟨w, hwc, hwk, fun h ↦ disjoint_left.mp hd (hA h) hw'⟩

/-- A metrizable strongly locally homogeneous space with both a compatible
group structure and a compact-open topological homeomorphism group is
completely metrizable. -/
theorem completelyMetrizable_of_group_slh_compactOpen [MetrizableSpace X]
    [AdmitsTopologicalGroupStructure X] : IsCompletelyMetrizableSpace X := by
  have : HomogeneousSpace X := by
    constructor
    intro x y
    obtain ⟨g, h, _⟩ := PolishSpaces.admitsTopologicalGroupStructure_bihomogeneous.out x y
    exact ⟨g, h⟩
  by_cases h : LocallyCompactSpace X
  · exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace
  have : NowhereLocallyCompactSpace X :=
    PolishSpaces.homogeneous_t2_not_locallyCompact_nowhereLocallyCompact h
  have ht : ¬TotallyDisconnectedSpace X := by
    intro hd
    have : ConnectedQuasicomponents X := StronglyLocallyHomogeneousSpace.connectedQuasicomponents
    have : TotallySeparatedSpace X := ConnectedQuasicomponents.totallySeparated
    exact h locallyCompact_of_totallySeparated_homogeneous_compactOpenHomeoGroup
  have ho := openComponents_of_homogeneous_slh ht
  have : LocallyConnectedSpace X := StronglyLocallyHomogeneousSpace.locallyConnected ho
  rw [totallyDisconnectedSpace_iff_connectedComponent_subsingleton] at ht
  obtain ⟨p, hp⟩ := not_forall.mp ht
  obtain ⟨x, hx, y, hy, hne⟩ := Set.not_subsingleton_iff.mp hp
  obtain ⟨K, A, B, hk, ha, hb, hd, hs, hxa, hyb⟩ :=
    compact_separator (LocalHomotopy.components_iff.mp ho p) hx hy hne
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  let := g
  have := hg
  exact completelyMetrizable_of_compact_separator hk ha hb hd hs
    isPreconnected_connectedComponent hxa hyb

end TopologyByExample.HomeoGroups
