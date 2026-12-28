/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.JordanFrontier
import TopologyByExample.Theorems.PlaneTopology.MonotoneDomains
import TauCetiPlane.Analysis.Complex.PlaneSeparation.Inside
import TauCetiPlane.Analysis.Normed.Module.FilledHull
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# The interior components of a locally connected full compactum

Start with an interior component and fill the holes in its closure.
The resulting full compactum has locally connected boundary by
Torhorst's theorem, and its whole boundary is approached from the
original component. Its boundary is therefore a Jordan curve.
Its interior is connected and stays inside the original full
compactum, so no holes were added.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TauCeti

namespace TopologyByExample

variable {K U : Set ℂ} {x : ℂ}

/-- The frontier of each interior component is locally connected
if the original compactum is locally connected and full. -/
theorem locallyConnectedSpace_frontier_component_interior (hk : IsCompact K)
    (hu : IsPreconnected Kᶜ) [LocallyConnectedSpace K] (x : ℂ) :
    LocallyConnectedSpace (frontier (connectedComponentIn (interior K) x)) := by
  have hb := hk.isBounded.subset hk.isClosed.frontier_subset
  have hfe : frontier (closure Kᶜ) ⊆ frontier K :=
    frontier_closure_subset.trans (frontier_compl K).subset
  have := locallyConnectedSpace_frontier_of_isPreconnected_compl_of_bounded_frontier
    hk.isClosed hb hu
  have := locallyConnectedSpace_of_frontier_subset hfe
    (show frontier K ⊆ closure Kᶜ by rw [← frontier_compl]; exact frontier_subset_closure)
  have ht := locallyConnectedSpace_frontier_connectedComponentIn_compl_of_bounded_frontier
    isClosed_closure (hb.subset hfe) x
  rwa [← interior_eq_compl_closure_compl] at ht

/-- The filled closure of a bounded open domain with locally connected
boundary is bounded by a Jordan curve. -/
theorem isJordanCurve_frontier_filled_closure (ho : IsOpen U) (hc : IsConnected U)
    (hb : Bornology.IsBounded U) [LocallyConnectedSpace (frontier U)] :
    IsJordanCurve (frontier (filledHull (closure U))) := by
  have hK : IsCompact (filledHull (closure U)) := Metric.isCompact_of_isClosed_isBounded
    isClosed_closure.isClosed_filledHull (isBounded_filledHull.mpr hb.closure)
  have hU : U ⊆ filledHull (closure U) := subset_closure.trans subset_filledHull
  have : LocallyConnectedSpace (closure U) :=
    locallyConnectedSpace_of_frontier_subset frontier_closure_subset frontier_subset_closure
  have := locallyConnectedSpace_filledHull (isClosed_closure (s := U))
  have hn : U.Nontrivial := by
    obtain ⟨u, hu⟩ := hc.nonempty
    have hv : ∀ᶠ y in 𝓝[≠] u, y ∈ U := mem_nhdsWithin_of_mem_nhds (ho.mem_nhds hu)
    obtain ⟨y, hy, hyu⟩ := (hv.and self_mem_nhdsWithin).exists
    exact ⟨y, hy, u, hu, hyu⟩
  exact isJordanCurve_frontier_of_frontier_subset_closure hK
    (isPreconnected_filledHull isClosed_closure hc.isPreconnected.closure)
    (isConnected_compl_filledHull (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two)
      hb.closure).isPreconnected (hn.mono hU) hc.isPreconnected (interior_maximal hU ho)
    ((frontier_filledHull_subset_frontier isClosed_closure).trans isClosed_closure.frontier_subset)

/-- A compact set bounded by a Jordan curve and with nonempty interior
is the closure of its connected interior. -/
theorem connected_interior_of_isJordanCurve (hk : IsCompact K)
    (hi : (interior K).Nonempty) (hj : IsJordanCurve (frontier K)) :
    IsConnected (interior K) ∧ closure (interior K) = K := by
  have he := hj.filledHull_frontier_eq hk hi
  have h : interior K = filledHull (frontier K) \ frontier K := by
    rw [he, self_sdiff_frontier]
  rw [h, hj.closure_filledHull_sdiff]
  exact ⟨hj.isConnected_filledHull_sdiff, he⟩

/-- Every interior component of a full locally connected planar compactum
is a Jordan domain. Its closure adds exactly the bounding Jordan curve. -/
theorem jordan_component_interior (hk : IsCompact K) (hu : IsPreconnected Kᶜ)
    [LocallyConnectedSpace K] (hx : x ∈ interior K) :
    let U := connectedComponentIn (interior K) x
    IsJordanCurve (frontier U) ∧ closure U = filledHull (frontier U) ∧
      U = filledHull (frontier U) \ frontier U := by
  let U := connectedComponentIn (interior K) x
  let H := filledHull (closure U)
  have ho : IsOpen U := isOpen_interior.connectedComponentIn
  have hc : IsConnected U :=
    ⟨⟨x, mem_connectedComponentIn hx⟩, isPreconnected_connectedComponentIn⟩
  have hsub : U ⊆ K := (connectedComponentIn_subset _ _).trans interior_subset
  have hH : H ⊆ K := (filledHull_mono (closure_minimal hsub hk.isClosed)).trans
    (filledHull_eq_of_isPreconnected_compl hk.isBounded hu).subset
  have hK : IsCompact H := hk.of_isClosed_subset isClosed_closure.isClosed_filledHull hH
  have hU : U ⊆ interior H := interior_maximal (subset_closure.trans subset_filledHull) ho
  have := locallyConnectedSpace_frontier_component_interior hk hu x
  have hJ := isJordanCurve_frontier_filled_closure ho hc (hk.isBounded.subset hsub)
  have hxH := hU (mem_connectedComponentIn hx)
  obtain ⟨hci, he⟩ := connected_interior_of_isJordanCurve hK ⟨x, hxH⟩ hJ
  have heq : U = interior H :=
    Subset.antisymm hU (hci.isPreconnected.subset_connectedComponentIn hxH (interior_mono hH))
  have hcl : closure U = H := by rw [heq, he]
  have hf : frontier U = frontier H := by rw [ho.frontier_eq, hcl, heq, hK.isClosed.frontier_eq]
  change IsJordanCurve (frontier U) ∧ closure U = _ ∧ U = _
  rw [hf, hJ.filledHull_frontier_eq hK ⟨x, hxH⟩, self_sdiff_frontier]
  exact ⟨hJ, hcl, heq⟩

end TopologyByExample
