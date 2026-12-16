/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.PolishSmallContinuum
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Theorems.PolishHomogeneousDispersion`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PolishGroupDispersion
section _Consolidated_001

/-!
# Countable dispersion sets in Baire groups

A compact connected set in a nowhere locally compact Hausdorff Baire group can be
moved off any countable set by inversion followed by a translation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.PolishSpaces

/-- A nowhere locally compact Hausdorff Baire group with a countable dispersion set
is punctiform. -/
theorem group_baire_nowhereLocallyCompact_cds_punctiform {X : Type*} [TopologicalSpace X]
    [AdmitsTopologicalGroupStructure X] [T2Space X] [BaireSpace X]
    [NowhereLocallyCompactSpace X] [HasCountableDispersionSet X] : PunctiformSpace X := by
  obtain ⟨g, hg⟩ := AdmitsTopologicalGroupStructure.out (X := X)
  let _ : Group X := g
  have _ : IsTopologicalGroup X := hg
  obtain ⟨D, hD, ht⟩ := HasCountableDispersionSet.exists_set (X := X)
  have := hD.to_subtype
  refine ⟨fun K hK hc ↦ ?_⟩
  let F (d : D) := (fun x ↦ d.val * x) '' K
  have hF (d : D) : IsCompact (F d) := hK.image (continuous_const.mul continuous_id)
  have hd : Dense (⋂ d : D, (F d)ᶜ) :=
    dense_iInter_of_isOpen (fun d ↦ (hF d).isClosed.isOpen_compl) fun d ↦ by
      rw [← interior_eq_empty_iff_dense_compl]
      exact NowhereLocallyCompactSpace.out _ (hF d)
  obtain ⟨a, ha⟩ := hd.nonempty
  let f (x : X) := a * x⁻¹
  have hf : Continuous f := continuous_const.mul continuous_inv
  have hsub : f '' K ⊆ Dᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h
    exact mem_iInter.mp ha ⟨f x, h⟩ ⟨x, hx, inv_mul_cancel_right a x⟩
  have hs := ht _ hsub (hc.image f hf.continuousOn)
  intro x hx y hy
  exact inv_injective (mul_left_cancel (hs (mem_image_of_mem f hx) (mem_image_of_mem f hy)))

end TopologyByExample.PolishSpaces

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PolishHomogeneousDispersion
section _Consolidated_002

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

end
end _Consolidated_002
