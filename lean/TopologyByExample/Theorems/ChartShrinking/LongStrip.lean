/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Countable extent of an open long strip

The open long ray has countably many countably compact final
intervals covering it. Multiplication by a compact subspace preserves
this property, since each sequence lies in a bounded longitude band.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartShrinking

open TopologicalSpace

variable {Y : Type*} [TopologicalSpace Y]

/-- The product of a closed final interval of the open long ray and
a compact space is countably compact. -/
theorem tail_compact (a : OpenLongRay) {K : Set Y} (hk : IsCompact K) :
    IsCountablyCompact (Ici a ×ˢ K) := by
  refine isCountablyCompact_iff_seq_clusterPt.mpr fun u hu ↦ ?_
  obtain ⟨b, hb⟩ := OpenLongRay.bddAbove_of_countable (countable_range (Prod.fst ∘ u))
  have hk' : IsCompact (Icc a b ×ˢ K) := isCompact_Icc.prod hk
  obtain ⟨p, hp, hpt⟩ := isCountablyCompact_iff_seq_clusterPt.mp hk'.isCountablyCompact u
    (hu.mono fun n hn ↦ ⟨⟨hn.1, hb (mem_range_self n)⟩, hn.2⟩)
  exact ⟨p, ⟨hp.1.1, hp.2⟩, hpt⟩

/-- The open long ray times any σ-compact space has countable extent. -/
theorem strip_extent [SigmaCompactSpace Y] :
    ∀ A : Set (OpenLongRay × Y), ¬ A.Countable → ∃ x, AccPt x (𝓟 A) := by
  obtain ⟨K, hk, he⟩ := SigmaCompactSpace.exists_compact_covering (X := Y)
  refine countableExtent_iff.mpr fun A hc hd ↦ ?_
  let F (n m : ℕ) := A ∩ (Ici (OpenLongRay.r n) ×ˢ K m)
  have hf n m : (F n m).Countable := by
    suffices (F n m).Finite from this.countable
    by_contra hi
    obtain ⟨x, _, hx⟩ := (tail_compact _ (hk m)).exists_accPt_of_infinite
      inter_subset_right (show (F n m).Infinite from hi)
    exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x
      (hx.mono (principal_mono.mpr inter_subset_left))
  refine (countable_iUnion fun n ↦ countable_iUnion (hf n)).mono ?_
  intro p hp
  obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt p.1
  obtain ⟨m, hm⟩ := mem_iUnion.mp (he.symm ▸ mem_univ p.2 : p.2 ∈ ⋃ m, K m)
  exact mem_iUnion₂.mpr ⟨n, m, hp, hn.le, hm⟩

end TopologyByExample.ChartShrinking
