/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveMADCompact
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CoverGames
import Mathlib.Topology.LocalAtTarget

/-!
# Compact Hausdorff tests in the compactification of the labelled family

In the space of injectively labelled almost disjoint blocks, closed subspaces
with compact neighbourhoods are compact. Thus the point at infinity is isolated
in every compact Hausdorff subspace containing it. The complement of each
neighbourhood of infinity is countable, giving a winning Rothberger strategy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.InjectiveMAD

/-- Every closed weakly locally compact subspace of the labelled space is compact. -/
theorem compact_of_closed_weaklyLocallyCompact {s : Set Space} (hs : IsClosed s)
    [WeaklyLocallyCompactSpace s] : IsCompact s := by
  suffices h : (support s).Finite by
    simpa only [hs.closure_eq] using compact_closure_of_finite_support h
  by_contra! hi
  have labels : label '' support s ⊆ s := by
    rintro _ ⟨B, hb, rfl⟩
    exact isClosed_iff_accPt.mp hs _ (label_accPt hb)
  obtain ⟨A, ha⟩ := meets_infinite (hi.image label_injective.injOn)
  have hm : label A ∈ s :=
    isClosed_iff_accPt.mp hs _ (label_accPt (ha.mono (inter_subset_inter_right _ labels)))
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds (⟨label A, hm⟩ : s)
  obtain ⟨U, hu, ho, hmem⟩ := mem_nhds_iff.mp hn
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  have hf := finite_support_of_compact (hk.image continuous_subtypeVal)
  apply ha
  refine ((hv A hmem).union (hf.image label)).subset ?_
  rintro _ ⟨hx, B, hb, rfl⟩
  by_cases hy : label B ∈ V
  · right
    refine ⟨B, ?_, rfl⟩
    apply ((show (B.val ∩ s).Infinite from hb).sdiff (hv B hy)).mono
    intro y h
    have hyv : y ∈ V := by_contra fun hn ↦ h.2 ⟨h.1.1, hn⟩
    exact ⟨h.1.1, ⟨⟨y, h.1.2⟩, hu hyv, rfl⟩⟩
  exact Or.inl ⟨hx, hy⟩

/-- The compactification is a compact KC space in which compact Hausdorff subspaces
do not detect closedness. -/
theorem not_kThree : ¬CompactTests.KThree Compactification := by
  intro h
  let i : Space → Compactification := (↑)
  have hc : IsClosed (i '' univ) := by
    apply h.out
    intro K hk ht
    have : CompactSpace K := isCompact_iff_compactSpace.mp hk
    have : LocallyCompactSpace (i ⁻¹' K) :=
      (OnePoint.isOpenEmbedding_coe.restrictPreimage K).locallyCompactSpace
    have hs : IsClosed (i ⁻¹' K) :=
      (kcSpace.isClosed_of_isCompact _ hk).preimage OnePoint.continuous_coe
    have hc : IsClosed (i '' (i ⁻¹' K)) :=
      OnePoint.isClosed_image_coe.mpr ⟨hs, compact_of_closed_weaklyLocallyCompact hs⟩
    rw [image_preimage_eq_inter_range] at hc
    simpa only [image_univ, Subtype.preimage_coe_self_inter] using
      hc.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ K))
  exact not_compactSpace (isCompact_univ_iff.mp (OnePoint.isClosed_image_coe.mp hc).2)

/-- A neighbourhood of infinity leaves only countably many points to cover. -/
theorem strategicallyRothberger : CoverGames.Wins .point .one .history Compactification := by
  apply CoverGames.strategic_of_cocountable OnePoint.infty
  intro U hu h
  have hc := countable_of_compact ((OnePoint.isOpen_iff_of_mem h).mp hu).2
  apply (hc.image ((↑) : Space → Compactification)).mono
  intro x hx
  cases x with
  | infty => exact (hx h).elim
  | coe y => exact ⟨y, hx, rfl⟩

end TopologyByExample.InjectiveMAD
