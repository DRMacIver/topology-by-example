/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Compact-open inversion with locally Hausdorff charts

Inside a Hausdorff neighbourhood the image of a compact neighbourhood
is closed. By keeping its boundary away from a connected open set,
one forces this image to contain the whole connected set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem relative_complement (H : Set X) [T2Space H] {K : Set X}
    (hc : IsCompact K) (hs : K ⊆ H) :
    ∃ W : Set X, IsOpen W ∧ ∀ x ∈ H, x ∈ W ↔ x ∉ K := by
  have hk : IsCompact ((Subtype.val : H → X) ⁻¹' K) :=
    IsInducing.subtypeVal.isCompact_preimage' hc (by rwa [Subtype.range_val])
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp hk.isClosed.isOpen_compl
  exact ⟨W, hw, fun x hx ↦ Set.ext_iff.mp he ⟨x, hx⟩⟩

private theorem covers_connected {H K V W : Set X} [T2Space H]
    (f : X ≃ₜ X) (hc : IsCompact K) (hv : IsConnected V) (hs : V ⊆ H)
    (hd : ∀ x ∈ V, x ∉ W) (hm : MapsTo f K H)
    (hb : MapsTo f (K \ interior K) W) (hne : (V ∩ f '' interior K).Nonempty) :
    V ⊆ f '' interior K := by
  obtain ⟨O, ho, he⟩ := relative_complement H (hc.image f.continuous) hm.image_subset
  have hcov : V ⊆ (f '' interior K) ∪ O := by
    intro x hx
    by_cases hx' : x ∈ f '' K
    · obtain ⟨z, hz, rfl⟩ := hx'
      exact Or.inl ⟨z, by_contra fun h ↦ hd _ hx (hb ⟨hz, h⟩), rfl⟩
    exact Or.inr ((he x (hs hx)).mpr hx')
  have hdis : Disjoint (f '' interior K) O := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨z, hz, rfl⟩ hz'
    exact (he _ (hm (interior_subset hz))).mp hz' ⟨z, interior_subset hz, rfl⟩
  exact hv.2.subset_left_of_subset_union (f.isOpenMap _ isOpen_interior) ho hdis hcov hne

/-- Local Hausdorffness suffices for compact-open inversion on a locally connected,
locally compact space. -/
theorem compactOpen_of_locallyHausdorff [LocallyCompactSpace X] [LocallyConnectedSpace X]
    [LocallyHausdorffSpace X] : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  have basic {K U : Set X} (hc : IsCompact K) (ho : IsOpen U) :
      IsOpen {g : X ≃ₜ X | MapsTo g K U} :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hc ho).preimage
      (show Continuous (_root_.Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2)
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f, x⟩ hx
  let p := f.symm x
  have fp : f p = x := f.apply_symm_apply x
  obtain ⟨H, hh, ht⟩ := LocallyHausdorffSpace.out x
  have hp : p ∈ f ⁻¹' interior H := mem_interior_iff_mem_nhds.mpr (by rwa [fp])
  obtain ⟨K, hk, hku, hkc⟩ := LocallyCompactSpace.local_compact_nhds p _
    ((hu.inter (isOpen_interior.preimage f.continuous)).mem_nhds ⟨hx, hp⟩)
  have hkf : MapsTo f K (interior H) := fun _ h ↦ (hku h).2
  have hpf : x ∈ f '' interior K := ⟨p, mem_interior_iff_mem_nhds.mpr hk, fp⟩
  obtain ⟨J, hj, hjs, hjc⟩ := LocallyCompactSpace.local_compact_nhds x _
    ((f.isOpenMap _ isOpen_interior).mem_nhds hpf)
  have hjh : J ⊆ H := hjs.trans ((image_mono interior_subset).trans
    (hkf.image_subset.trans interior_subset))
  obtain ⟨W, hw, hwe⟩ := relative_complement H hjc hjh
  obtain ⟨V, ⟨hv, hxv, hvc⟩, hvj⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hj
  have hbd : IsCompact (K \ interior K) := hkc.inter_right isOpen_interior.isClosed_compl
  have hfw : MapsTo f (K \ interior K) W := by
    intro z hz
    apply (hwe _ (interior_subset (hkf hz.1))).mpr
    intro hm
    obtain ⟨w, hw', he⟩ := hjs hm
    exact hz.2 (f.injective he ▸ hw')
  let N := {g : X ≃ₜ X | MapsTo g K (interior H)} ∩
    {g : X ≃ₜ X | MapsTo g (K \ interior K) W} ∩ {g : X ≃ₜ X | MapsTo g {p} V}
  have hn : IsOpen N := ((basic hkc isOpen_interior).inter (basic hbd hw)).inter
    (basic isCompact_singleton hv)
  refine ⟨N ×ˢ V, ?_, hn.prod hv, ⟨⟨⟨hkf, hfw⟩, mapsTo_singleton.mpr (fp.symm ▸ hxv)⟩, hxv⟩⟩
  rintro ⟨g, y⟩ ⟨⟨⟨hgm, hgw⟩, hgv⟩, hy⟩
  have hs := covers_connected g hkc hvc (hvj.trans hjh)
    (fun z hz h ↦ ((hwe z (hjh (hvj hz))).mp h) (hvj hz))
    (fun _ hz ↦ interior_subset (hgm hz)) hgw
    ⟨g p, mapsTo_singleton.mp hgv, p, mem_interior_iff_mem_nhds.mpr hk, rfl⟩
  obtain ⟨z, hz, rfl⟩ := hs hy
  change g.symm (g z) ∈ U
  rw [g.symm_apply_apply]
  exact (hku (interior_subset hz)).1

end TopologyByExample
