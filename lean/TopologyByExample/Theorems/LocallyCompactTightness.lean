/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocallyCompactMA
public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions

/-!
# Countable tightness in locally compact hereditarily normal spaces

Apply the compact theorem to the closures of relatively compact open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- When the power set of the first uncountable cardinal is larger than the continuum,
a locally compact Hausdorff completely normal ccc space has countable tightness. -/
theorem locallyCompact_ccc_completelyNormal_countablyTight
    {X : Type*} [TopologicalSpace X] (h : ¬(2 ^ (Cardinal.aleph 1 : Cardinal.{0}) =
      Cardinal.continuum)) [LocallyCompactSpace X] [T2Space X] [CompletelyNormalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : CountablyTightSpace X := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨K, hk, hxK⟩ := exists_compact_mem_nhds x
  let L := closure (interior K)
  have hc : IsCompact L := hk.of_isClosed_subset isClosed_closure
    (closure_minimal interior_subset hk.isClosed)
  have : CompactSpace L := isCompact_iff_compactSpace.mp hc
  have ht : CountablyTightSpace L :=
    CompactHausdorff.not_two_pow_aleph_one_eq_c_compact_t2_ccc_completelyNormal_countablyTight
      (ccc_closure_of_isOpen isOpen_interior hccc) h
  have hx' := mem_interior_iff_mem_nhds.mpr hxK
  let y : L := ⟨x, subset_closure hx'⟩
  have hy : y ∈ closure (Subtype.val ⁻¹' A : Set L) := by
    rw [closure_subtype]
    refine mem_closure_iff.mpr fun U hu hxy ↦ ?_
    obtain ⟨z, ⟨hz, hzK⟩, hzA⟩ := mem_closure_iff.mp hx _ (hu.inter isOpen_interior) ⟨hxy, hx'⟩
    exact ⟨z, hz, ⟨z, subset_closure hzK⟩, hzA, rfl⟩
  obtain ⟨C, hs, hC, hyC⟩ := ht.out _ _ hy
  rw [closure_subtype] at hyC
  exact ⟨Subtype.val '' C, image_subset_iff.mpr hs, hC.image _, hyC⟩

end TopologyByExample
