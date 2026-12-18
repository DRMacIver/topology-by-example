/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Theorems.LeafBundle028
import TopologyByExample.Theorems.MillerStageCurves
import TopologyByExample.Theorems.SparseTwin001
import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Theorems.SparseTwin012
import TopologyByExample.Theorems.SparseTwin023
import TopologyByExample.Theorems.TinyBundle002
import TopologyByExample.Theorems.TinyBundle004
import TopologyByExample.Theorems.TinyBundle008
public import TopologyByExample.Theorems.BernsteinGraphPaths
public import TopologyByExample.Spaces.SineContinuumNetwork

/-!
# A sine continuum network enlarged along one horizontal line

Adding a single horizontal section of the partial Bernstein graph destroys
σ-compactness while preserving meagreness and total path disconnectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.HorizontalSineNetwork

open SineContinuumNetwork (net E)

/-- The second coordinate of the ambient vector space. -/
abbrev Y := C(SineInsertionConstruction.Space, ℝ)

/-- Add one horizontal section of the partial Bernstein graph to the sine continuum network. -/
def carrier : Set E := net.carrier ∪ BernsteinGraph.horizontal (0 : Y)

/-- The subspace of the ambient vector space obtained by adding the graph. -/
abbrev Space := ↥carrier

instance : Nontrivial Space := net.nontrivial subset_union_left

instance : PreconnectedSpace Space := net.connected subset_union_left

instance : LocallyConnectedSpace Space := net.locallyConnected subset_union_left

instance : TotallyPathDisconnectedSpace Space := BernsteinGraph.pathless net inter_subset_left

/-- The first projection has at most one added point per level. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Space := by
  apply SineContinuumNetwork.dispersion _ subset_union_left
  intro t
  apply Set.Subsingleton.countable
  intro x hx y hy
  exact BernsteinGraph.graph_injOn (hx.1.resolve_left hx.2.1).1 (hy.1.resolve_left hy.2.1).1
    (hx.2.2.trans hy.2.2.symm)

open BernsteinGraph

private theorem pathless_subset {A : Set E} (h : A ⊆ carrier) :
    TotallyPathDisconnectedSpace A :=
  TotallyPathDisconnectedSpace.of_injective (Set.inclusion_injective h)
    (continuous_inclusion h)

/-- The enlarged network is dense in a countable union of nowhere dense sets. -/
theorem meagre : IsMeagre (univ : Set Space) := by
  have hm : IsMeagre net.carrier := by
    apply isMeagre_iUnion
    intro n
    have hsub : range (net.f n) ⊆ carrier :=
      (subset_iUnion (fun i ↦ range (net.f i)) n).trans subset_union_left
    apply IsNowhereDense.isMeagre
    rw [(isCompact_range (net.hf n).continuous).isClosed.isNowhereDense_iff,
      interior_eq_empty_iff_dense_compl]
    exact dense_compl_preimage continuous_id Function.injective_id (pathless_subset hsub)
  have h0 : IsMeagre ({0} : Set Y) := by
    apply IsNowhereDense.isMeagre
    change interior (closure {0}) = ∅
    rw [closure_singleton, interior_singleton]
  exact BernsteinMeagreReservoir.meagre_univ_of_dense_subset
    (net.dense_carrier.mono subset_union_left)
    (hm.union (h0.preimage_of_isOpenMap continuous_snd isOpenMap_snd))
    (union_subset_union_right _ inter_subset_right)

/-- Compact subsets miss a dense open subset of the horizontal axis. A countable
cover by them would therefore miss a point of the Bernstein section. -/
theorem not_sigmaCompact : ¬ SigmaCompactSpace Space := by
  intro h
  obtain ⟨K, hc, he⟩ := isSigmaCompact_iff_sigmaCompactSpace.mpr h
  have hk (n : ℕ) : K n ⊆ carrier := he ▸ subset_iUnion K n
  let f : ℝ → E := fun t ↦ (t, 0)
  have hf : Continuous f := continuous_id.prodMk continuous_const
  have hi : Function.Injective f := fun _ _ e ↦ congrArg Prod.fst e
  let U (n : ℕ) := (f ⁻¹' K n)ᶜ
  have ho (n : ℕ) : IsOpen (U n) := ((hc n).isClosed.preimage hf).isOpen_compl
  have hd : Dense (⋂ n, U n) :=
    dense_iInter_of_isOpen ho fun n ↦ dense_compl_preimage hf hi (pathless_subset (hk n))
  obtain ⟨x, hx, hg⟩ :=
    (VanMill.dense_inter_of_meets_closed (meets (0 : Y)) (IsGδ.iInter_of_isOpen ho) hd).nonempty
  have hx' : f x ∈ carrier := Or.inr ⟨hg, rfl⟩
  rw [← he] at hx'
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx'
  exact mem_iInter.mp hx n hn

end TopologyByExample.HorizontalSineNetwork
