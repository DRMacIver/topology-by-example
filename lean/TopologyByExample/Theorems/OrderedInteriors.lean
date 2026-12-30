/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.DenseSets
import TopologyByExample.Theorems.SparseTwin006
import Mathlib.Tactic.TypeStar

/-!
# Interior points of connected sets in generalized ordered spaces

A nondegenerate connected subset contains an open interval. This gives a
compact neighbourhood somewhere in the space and rules out dense isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GeneralizedOrderedSpace

variable {X : Type*} [TopologicalSpace X] [h : GeneralizedOrderedSpace X]

/-- A gap between two points of a connected subset would separate the subset. -/
theorem nonempty_interior {S : Set X} (hc : IsPreconnected S) (hn : S.Nontrivial) :
    (interior S).Nonempty := by
  obtain ⟨o, ho⟩ := h.out
  obtain ⟨a, ha, b, hb, hab⟩ := hn.exists_lt
  have hl := SatV1.isOpen_Iio_of_convex_nhds ho
  have hr := SatV1.isOpen_Ioi_of_convex_nhds ho
  obtain ⟨c, _, hcb, hac⟩ := hc (Iio b) (Ioi a) (hl b) (hr a)
    (fun y _ ↦ (lt_or_ge y b).imp_right (fun hy ↦ hab.trans_le hy))
    ⟨a, ha, hab⟩ ⟨b, hb, hab⟩
  refine ⟨c, mem_interior_iff_mem_nhds.mpr (mem_of_superset
    (((hr a).inter (hl b)).mem_nhds ⟨hac, hcb⟩) ?_)⟩
  intro x hx
  by_contra he
  obtain ⟨y, _, hy, hy'⟩ := hc (Iio x) (Ioi x) (hl x) (hr x)
    (fun z hz ↦ lt_or_gt_of_ne (ne_of_mem_of_not_mem hz he)) ⟨a, ha, hx.1⟩ ⟨b, hb, hx.2⟩
  exact lt_asymm (show y < x from hy) hy'

/-- An interior point of a nontrivial connected set has a compact neighbourhood. -/
theorem totallyDisconnected_of_nowhereLocallyCompact [hn : NowhereLocallyCompactSpace X] :
    TotallyDisconnectedSpace X := by
  constructor
  intro S _ hc
  by_contra hs
  obtain ⟨x, hx⟩ := nonempty_interior hc (Set.not_subsingleton_iff.mp hs)
  have : GeneralizedOrderedSpace S := generalizedOrdered_of_embedding IsEmbedding.subtypeVal
  have := Subtype.preconnectedSpace hc
  obtain ⟨o, ht⟩ := orderable_of_connected (X := S)
  have := locallyCompactSpace_of_preconnectedSpace_orderTopology (X := S)
  let y : S := ⟨x, interior_subset hx⟩
  obtain ⟨K, hk, hK⟩ := exists_compact_mem_nhds y
  have hx' : x ∈ interior (Subtype.val '' K) := by
    rw [mem_interior_iff_mem_nhds, ← nhdsWithin_eq_nhds.mpr (mem_interior_iff_mem_nhds.mp hx),
      ← map_nhds_subtypeVal y]
    exact image_mem_map hK
  rw [hn.out _ (hk.image continuous_subtypeVal)] at hx'
  exact hx'

/-- A nontrivial connected set contains no isolated point, but has nonempty interior. -/
theorem totallyDisconnected_of_denseIsolatedPoints (hd : DenseIsolatedPoints X) :
    TotallyDisconnectedSpace X := by
  constructor
  intro S _ hc
  by_contra hs
  obtain ⟨x, hx, ho⟩ := hd.inter_open_nonempty _ isOpen_interior
    (nonempty_interior hc (Set.not_subsingleton_iff.mp hs))
  have he : S ⊆ {x} := hc.subset_isClopen ⟨isClosed_singleton, ho⟩ ⟨x, interior_subset hx, rfl⟩
  exact hs (subsingleton_singleton.anti he)

end TopologyByExample.GeneralizedOrderedSpace
