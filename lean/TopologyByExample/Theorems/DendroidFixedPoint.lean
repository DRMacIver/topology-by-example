/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendroidHulls
import TopologyByExample.Theorems.PathToArc

/-!
# Fixed points in subcontinua of a dendroid

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

open TopologicalSpace TopologyByExample.Dendroids

variable {X : Type} [TopologicalSpace X]

/-- A closed connected subset of a dendroid contains the whole arc
joining any two of its points. -/
theorem dendroid_paths (h : Dendroid X) {K : Set X} (hk : IsCompact K)
    (hc : IsPreconnected K) (x y : K) : Joined x y := by
  let : T2Space X := h.1.1.2.2.2
  by_cases he : x.val = y.val
  · rw [Subtype.ext he]
  obtain ⟨γ, hγ, hi, h0, h1⟩ := Dendroids.exists_arc h he
  have hs : range γ ⊆ K := by
    rw [← hull_eq_range h hγ hi, h0, h1]
    exact hull_subset hk.isClosed hc x.property y.property
  exact ⟨⟨⟨fun t ↦ ⟨γ t, hs (mem_range_self t)⟩, hγ.subtype_mk _⟩,
    Subtype.ext h0, Subtype.ext h1⟩⟩

/-- Every continuous self-map of a dendroid has a fixed point. -/
theorem dendroid_property (h : Dendroid X) : FixedPointProperty X := by
  let : CompactSpace X := h.1.1.2.1
  let : ConnectedSpace X := h.1.1.2.2.1
  let : MetrizableSpace X := h.1.2
  let : MetricSpace X := metrizableSpaceMetric X
  have hu : HereditarilyUnicoherentSpace X := by
    intro A B ha hca hb hcb
    rcases A.eq_empty_or_nonempty with rfl | hA
    · simpa using isPreconnected_empty
    rcases B.eq_empty_or_nonempty with rfl | hB
    · simpa using isPreconnected_empty
    exact h.2.2.2 _ _ ⟨ha, hA, hca⟩ ⟨hb, hB, hcb⟩
  refine ⟨fun f hf ↦ ?_⟩
  rcases SubcontinuumMaps.exists_fixed_or_indecomposable hu hf with hf | ⟨K, hk, hc, hn, hi, -⟩
  · exact hf
  let : Nontrivial K := hn.coe_sort
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : ConnectedSpace K := isConnected_iff_connectedSpace.mp hc
  exact absurd hi (not_indecomposableSpace_of_joined (dendroid_paths h hk hc.isPreconnected))

/-- Every nondegenerate subcontinuum of a dendroid is itself a dendroid. -/
theorem dendroid_subcontinuum (h : Dendroid X) {K : Set X} (hk : IsCompact K)
    (hc : IsConnected K) (hn : K.Nontrivial) : Dendroid K := by
  let : MetrizableSpace X := h.1.2
  let : T2Space X := h.1.1.2.2.2
  let : Nontrivial K := hn.coe_sort
  let : PathPreconnectedSpace K := ⟨dendroid_paths h hk hc.isPreconnected⟩
  have hK : Dendroids.Continuum K := ⟨inferInstance, isCompact_iff_compactSpace.mp hk,
    isConnected_iff_connectedSpace.mp hc, inferInstance⟩
  refine ⟨⟨hK, inferInstance⟩, arcConnectedSpace_iff_injectivelyPathConnectedSpace.mpr
    injectivelyPathConnectedSpace_of_t2_pathPreconnected, hK, ?_⟩
  intro A B hA hB
  apply IsInducing.subtypeVal.isPreconnected_image.mp
  rw [image_inter Subtype.val_injective]
  exact h.2.2.2 _ _
    ⟨hA.1.image continuous_subtypeVal, hA.2.image _ continuous_subtypeVal.continuousOn⟩
    ⟨hB.1.image continuous_subtypeVal, hB.2.image _ continuous_subtypeVal.continuousOn⟩

/-- Fixed points on all subcontinua, including singletons. -/
theorem dendroid_subproperty (h : Dendroid X) {K : Set X} (hk : IsCompact K)
    (hc : IsConnected K) : FixedPointProperty K := by
  rcases K.subsingleton_or_nontrivial with hs | hn
  · obtain ⟨x, hx⟩ := hc.nonempty
    exact ⟨fun f _ ↦ ⟨⟨x, hx⟩, Subtype.ext (hs (f _).property hx)⟩⟩
  exact dendroid_property (dendroid_subcontinuum h hk hc hn)

end TopologyByExample.PlanarLipschitz
