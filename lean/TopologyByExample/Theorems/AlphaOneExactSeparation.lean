/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneExactCompact
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# Compact Hausdorff tests for one-point compactifications

A weak Hausdorff space has k₂-Hausdorff compactification. More generally
the k₂-Hausdorff property passes to the compactification whenever the
closure of each compact subset is compact.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open CompactTests

universe u

variable {X K : Type u} [TopologicalSpace X] [TopologicalSpace K]

/-- Weak Hausdorffness descends to the ordinary points. -/
theorem weak_of_onePoint [h : WeakHausdorffSpace (OnePoint X)] : WeakHausdorffSpace X := by
  constructor
  intro L _ _ _ f hf
  have hc := (h.out L _ (OnePoint.continuous_coe.comp hf)).preimage OnePoint.continuous_coe
  rwa [range_comp, preimage_image_eq _ OnePoint.coe_injective] at hc

/-- The coincidence test descends along the inclusion. -/
theorem two_of_onePoint [h : KTwoHausdorff (OnePoint X)] : KTwoHausdorff X := by
  constructor
  intro L _ _ _ f g hf hg
  simpa only [Function.comp_apply, OnePoint.coe_eq_coe] using
    h.out L _ _ (OnePoint.continuous_coe.comp hf) (OnePoint.continuous_coe.comp hg)

/-- Restrict a map to a part of its domain where it takes ordinary values. -/
private theorem ordinary {f : K → OnePoint X} (hf : Continuous f)
    {N : Set K} (hs : N ⊆ f ⁻¹' range ((↑) : X → OnePoint X)) :
    ∃ F : N → X, Continuous F ∧ ∀ z, (F z : OnePoint X) = f z := by
  choose F hF using fun z : N ↦ hs z.property
  refine ⟨F, isOpenEmbedding_coe.isInducing.continuous_iff.mpr ?_, hF⟩
  exact (hf.comp continuous_subtypeVal).congr fun z ↦ (hF z).symm

variable [CompactSpace K] [T2Space K] {f g : K → OnePoint X} {z : K}

private theorem weak_avoid [WeakHausdorffSpace X] (hf : Continuous f) (hg : Continuous g)
    (hz : f z ≠ ∞) (hne : f z ≠ g z) : {w | f w ≠ g w} ∈ 𝓝 z := by
  have : T1Space X := t1_of_weakHausdorff
  have ho := (OnePoint.isOpen_range_coe.preimage hf).mem_nhds
    (show f z ∈ range ((↑) : X → OnePoint X) from not_not.mp (hz ∘ notMem_range_coe_iff.mp))
  have hm := ((isClosed_singleton (x := g z)).preimage hf).isOpen_compl.mem_nhds hne
  obtain ⟨N, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset (inter_mem ho hm)
  obtain ⟨F, hF, he⟩ := ordinary hf (hs.trans inter_subset_left)
  have := isCompact_iff_compactSpace.mp hc.isCompact
  have hd := isClosed_image_coe.mpr ⟨WeakHausdorffSpace.isClosed_range hF, isCompact_range hF⟩
  have hx : g z ∉ ((↑) : X → OnePoint X) '' range F := by
    rintro ⟨_, ⟨w, rfl⟩, h⟩
    exact (hs w.property).2 ((he w).symm.trans h)
  refine mem_of_superset (inter_mem hn ((hd.preimage hg).isOpen_compl.mem_nhds hx)) ?_
  rintro w ⟨hw, hgw⟩ heq
  exact hgw ⟨F ⟨w, hw⟩, mem_range_self _, (he _).trans heq⟩

/-- Weak Hausdorffness suffices for closed coincidence sets on the compactification. -/
theorem two_of_weak [WeakHausdorffSpace X] : KTwoHausdorff (OnePoint X) := by
  constructor
  intro L _ _ _ f g hf hg
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  by_cases h : f z = ∞
  · have h' : g z ≠ ∞ := fun he ↦ hz (h.trans he.symm)
    exact mem_of_superset (weak_avoid hg hf h' (Ne.symm hz)) fun _ he ↦ Ne.symm he
  exact weak_avoid hf hg h hz

/-- A compact test domain mapping wholly into the ordinary points. -/
private theorem ordinary_closed [h : KTwoHausdorff X] (hf : Continuous f) (hg : Continuous g)
    {N : Set K} (hc : IsClosed N) (hs : N ⊆ f ⁻¹' range ((↑) : X → OnePoint X))
    (ht : N ⊆ g ⁻¹' range ((↑) : X → OnePoint X)) :
    IsClosed (N ∩ {w | f w = g w}) := by
  obtain ⟨F, hF, he⟩ := ordinary hf hs
  obtain ⟨G, hG, he'⟩ := ordinary hg ht
  have := isCompact_iff_compactSpace.mp hc.isCompact
  have hcl := hc.isClosedEmbedding_subtypeVal.isClosedMap _ (h.out N F G hF hG)
  convert hcl using 1
  ext w
  constructor
  · rintro ⟨hw, hw'⟩
    exact ⟨⟨w, hw⟩, OnePoint.coe_injective
      ((he ⟨w, hw⟩).trans (Eq.trans hw' (he' ⟨w, hw⟩).symm)), rfl⟩
  rintro ⟨u, hu, rfl⟩
  exact ⟨u.property, (he u).symm.trans ((congrArg ((↑) : X → OnePoint X) hu).trans (he' u))⟩

private theorem ordinary_avoid [KTwoHausdorff X]
    (h : ∀ C : Set X, IsCompact C → IsCompact (closure C))
    (hf : Continuous f) (hg : Continuous g) (hz : f z ≠ ∞) (hne : f z ≠ g z) :
    {w | f w ≠ g w} ∈ 𝓝 z := by
  have ho := (OnePoint.isOpen_range_coe.preimage hf).mem_nhds
    (show f z ∈ range ((↑) : X → OnePoint X) from not_not.mp (hz ∘ notMem_range_coe_iff.mp))
  obtain ⟨N, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset ho
  obtain ⟨F, hF, he⟩ := ordinary hf hs
  have := isCompact_iff_compactSpace.mp hc.isCompact
  let D := ((↑) : X → OnePoint X) '' closure (range F)
  have hd : IsClosed D := isClosed_image_coe.mpr ⟨isClosed_closure, h _ (isCompact_range hF)⟩
  have hcl := ordinary_closed hf hg (hc.inter (hd.preimage hg))
    (inter_subset_left.trans hs) (inter_subset_right.trans
      (preimage_mono (image_subset_range _ _)))
  refine mem_of_superset
    (inter_mem hn (hcl.isOpen_compl.mem_nhds (fun hw ↦ hne hw.2))) ?_
  rintro w ⟨hw, hm⟩ heq
  exact hm ⟨⟨hw, F ⟨w, hw⟩, subset_closure (mem_range_self _), (he _).trans heq⟩, heq⟩

/-- Compact closures of compact sets suffice to preserve the coincidence test. -/
theorem two_of_closure [KTwoHausdorff X]
    (h : ∀ C : Set X, IsCompact C → IsCompact (closure C)) :
    KTwoHausdorff (OnePoint X) := by
  constructor
  intro L _ _ _ f g hf hg
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  by_cases he : f z = ∞
  · have h' : g z ≠ ∞ := fun he' ↦ hz (he.trans he'.symm)
    exact mem_of_superset (ordinary_avoid h hg hf h' (Ne.symm hz)) fun _ hne ↦ Ne.symm hne
  exact ordinary_avoid h hf hg he hz

end TopologyByExample.OnePointTests
