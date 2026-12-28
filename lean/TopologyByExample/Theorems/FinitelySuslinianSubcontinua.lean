/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FinitelySuslinianLocal
public import TopologyByExample.Theorems.SineResolutionSelectedSets
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Subcontinua and decomposability

A nondegenerate indecomposable continuum is never locally connected.
The local connectedness criterion for finitely Suslinian sets thus
implies hereditary decomposability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Local connectedness of all subcontinua implies hereditary
decomposability, with no connectedness assumption on the total space. -/
theorem hereditarilyDecomposableSpace_of_subcontinua {X : Type*}
    [TopologicalSpace X] [T2Space X]
    (h : ∀ K : Set X, IsCompact K → IsPreconnected K → LocallyConnectedSpace K) :
    HereditarilyDecomposableSpace X := by
  intro K hk hc hi
  by_contra hn
  let : CompactSpace K := isCompact_iff_compactSpace.mp hk
  let : PreconnectedSpace K := isPreconnected_iff_preconnectedSpace.mp hc
  let : Nontrivial K := nontrivial_coe_sort.mpr (not_subsingleton_iff.mp hn)
  exact hi.not_locallyConnectedSpace (h K hk hc)

variable {X : Type*} [MetricSpace X] {S : Set X}

/-- Every compact connected subspace of a finitely Suslinian set is
locally connected, expressed using the inherited topology twice. -/
theorem IsFinitelySuslinian.locallyConnectedSpace_subtype (h : IsFinitelySuslinian S)
    (K : Set S) (hk : IsCompact K) (hc : IsPreconnected K) : LocallyConnectedSpace K := by
  have ht : Subtype.val '' K ⊆ S := image_subset_iff.mpr fun x _ ↦ x.property
  have := (h.mono ht).locallyConnectedSpace (hk.image continuous_subtypeVal)
    (hc.image _ continuous_subtypeVal.continuousOn)
  exact (IsEmbedding.subtypeVal.homeomorphImage K).isOpenEmbedding.locallyConnectedSpace

/-- A finitely Suslinian set contains no nondegenerate indecomposable continuum. -/
theorem IsFinitelySuslinian.hereditarilyDecomposableSpace (h : IsFinitelySuslinian S) :
    HereditarilyDecomposableSpace S :=
  hereditarilyDecomposableSpace_of_subcontinua h.locallyConnectedSpace_subtype

end TopologyByExample
