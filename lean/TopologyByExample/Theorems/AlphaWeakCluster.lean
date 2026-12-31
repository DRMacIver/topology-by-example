/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTypeOneBase
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaTypeOneBase
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The points without disjoint neighbourhoods from a given point

These points form a closed countably compact set in a countably
paracompact space. This controls where infinite subsets of a sequence
converging to the given point can have a second limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- An infinite set converging to two points precludes disjoint neighbourhoods. -/
theorem cluster_of_common_limit {x y : X} {S : Set X} (hi : S.Infinite)
    (hx : Converges x S) (hy : Converges y S) : ClusterPt y (𝓝 x) := by
  apply clusterPt_iff_forall_mem_closure.mpr
  intro U hu
  apply mem_closure_iff.mpr
  intro V hv hyv
  obtain ⟨z, hz, hn⟩ := (hi.sdiff ((hx U hu).union (hy V (hv.mem_nhds hyv)))).nonempty
  exact ⟨z, by_contra fun h ↦ hn (.inr ⟨hz, h⟩), by_contra fun h ↦ hn (.inl ⟨hz, h⟩)⟩

/-- The closed set of points that cannot be separated from x by
disjoint neighbourhoods is countably compact. -/
theorem countablyCompact_clusterPt [CountablyParacompactSpace X] (x : X) :
    IsCountablyCompact {y | ClusterPt y (𝓝 x)} := by
  by_contra hn
  have he := isClosed_setOfPred_clusterPt (f := 𝓝 x)
  obtain ⟨G, ho, -, hg, h⟩ := escaping_opens
    (A := {y | ClusterPt y (𝓝 x)}) (by rwa [he.closure_eq])
  rw [he.closure_eq] at h
  suffices x ∈ ⋂ i, closure (G i) from (show x ∈ (∅ : Set X) by rwa [← hg]).elim
  refine mem_iInter.mpr fun i ↦ ?_
  obtain ⟨y, hy, hc⟩ := h i
  have hs : ClusterPt x (𝓝 y) := by
    change NeBot (𝓝 x ⊓ 𝓝 y)
    rw [inf_comm]
    exact hc
  exact hs.mem_closure_of_mem _ ((ho i).mem_nhds hy)

end TopologyByExample.Alpha
