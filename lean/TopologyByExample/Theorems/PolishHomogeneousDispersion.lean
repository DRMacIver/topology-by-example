/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishGroupDispersion
public import TopologyByExample.Theorems.PolishSmallContinuum

/-!
# Local connectedness from a countable dispersion set

In a homogeneous space containing a nondegenerate continuum, each point belongs to
a nondegenerate connected subset of every neighbourhood. A countable dispersion
set and a countable basis therefore give a countable network of connected sets.
The Baire property gives a point with a basis of connected neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishSpaces

/-- A homogeneous second-countable regular Hausdorff Baire space with a countable
dispersion set is locally connected if it contains a nondegenerate continuum. -/
theorem locallyConnected_of_homogeneous_cds_not_punctiform {X : Type*} [TopologicalSpace X]
    [T2Space X] [RegularSpace X] [SecondCountableTopology X] [BaireSpace X]
    [HomogeneousSpace X] [HasCountableDispersionSet X] (hn : ¬ PunctiformSpace X) :
    LocallyConnectedSpace X := by
  obtain ⟨K, hk, hc, hne⟩ : ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ ¬ K.Subsingleton := by
    by_contra! h
    exact hn ⟨h⟩
  obtain ⟨a, ha, b, hb, hab⟩ := not_subsingleton_iff.mp hne
  have : Nonempty X := ⟨a⟩
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  obtain ⟨B, hB, _, hbase⟩ := exists_countable_basis X
  have := hd.to_subtype
  have := hB.to_subtype
  let F (i : B × D) := closure (connectedComponentIn i.1.val i.2.val)
  have hdense : Dense (⋂ i, (frontier (F i))ᶜ) := by
    refine dense_iInter_of_isOpen (fun _ ↦ isClosed_frontier.isOpen_compl) fun i ↦ ?_
    rw [← interior_eq_empty_iff_dense_compl]
    exact interior_frontier isClosed_closure
  obtain ⟨x, hx⟩ := hdense.nonempty
  obtain ⟨e, he⟩ := HomogeneousSpace.out a x
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro y U hU
  obtain ⟨f, hf⟩ := HomogeneousSpace.out x y
  obtain ⟨V, hv, hxv, hsub⟩ := hbase.exists_closure_subset
    (show f ⁻¹' U ∈ 𝓝 x from f.continuous.continuousAt.preimage_mem_nhds (hf.symm ▸ hU))
  obtain ⟨S, hsv, hxs, hs, hsn⟩ := exists_small_preconnected (hk.image e.continuous)
    (IsConnected.image ⟨⟨a, ha⟩, hc⟩ e e.continuous.continuousOn)
    (fun h ↦ hab (e.injective (h (mem_image_of_mem e ha) (mem_image_of_mem e hb))))
    (show x ∈ e '' K from ⟨a, ha, he⟩) ((hbase.isOpen hv).mem_nhds hxv)
  obtain ⟨d, hds, hdd⟩ : (S ∩ D).Nonempty := by
    by_contra h
    exact hsn (ht S (fun z hz hz' ↦ h ⟨z, hz, hz'⟩) hs)
  let i : B × D := (⟨V, hv⟩, ⟨d, hdd⟩)
  have hxi : x ∈ F i := subset_closure (hs.subset_connectedComponentIn hds hsv hxs)
  have hmem : x ∈ interior (F i) := by
    by_contra h
    exact mem_iInter.mp hx i ⟨subset_closure hxi, h⟩
  refine ⟨f '' F i, ?_, isPreconnected_connectedComponentIn.closure.image f
    f.continuous.continuousOn, image_subset_iff.mpr ?_⟩
  · rw [← hf]
    exact f.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hmem)
  · exact (closure_mono (connectedComponentIn_subset V d)).trans hsub

end TopologyByExample.PolishSpaces
