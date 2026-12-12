/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SierpinskiContinuum

/-!
# Small connected sets through points of continua

Boundary bumping gives a nondegenerate connected set through each point of a
nondegenerate continuum inside any prescribed neighbourhood of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.PolishSpaces

/-- Every neighbourhood of a point on a nondegenerate compact connected set
contains a nondegenerate connected set through that point. -/
theorem exists_small_preconnected {X : Type*} [TopologicalSpace X] [T2Space X]
    {K U : Set X} {x : X} (hK : IsCompact K) (hc : IsConnected K) (hn : ¬ K.Subsingleton)
    (hx : x ∈ K) (hU : U ∈ 𝓝 x) :
    ∃ S ⊆ U, x ∈ S ∧ IsPreconnected S ∧ ¬ S.Subsingleton := by
  by_cases h : K ⊆ interior U
  · exact ⟨K, h.trans interior_subset, hx, hc.isPreconnected, hn⟩
  obtain ⟨z, hzK, hzU⟩ := not_subset.mp h
  have hd : Disjoint (K \ interior U) {x} :=
    disjoint_singleton_right.mpr fun hx' ↦ hx'.2 (mem_interior_iff_mem_nhds.mpr hU)
  obtain ⟨V, W, hV, hW, hKV, hxW, hVW⟩ := SeparatedNhds.of_isCompact_isCompact
    (hK.diff isOpen_interior) isCompact_singleton hd
  have hx' : x ∈ K \ V := ⟨hx, hVW.notMem_of_mem_right (hxW rfl)⟩
  obtain ⟨y, hy, hyV⟩ := connectedComponentIn_diff_inter_closure_nonempty hc.isPreconnected
    hK hV ⟨z, hzK, hKV ⟨hzK, hzU⟩⟩ hx'
  refine ⟨connectedComponentIn (K \ V) x, (connectedComponentIn_subset _ _).trans ?_,
    mem_connectedComponentIn hx', isPreconnected_connectedComponentIn, fun hs ↦ ?_⟩
  · exact fun a ha ↦ interior_subset (by_contra fun haU ↦ ha.2 (hKV ⟨ha.1, haU⟩))
  · exact (hVW.closure_left hW).notMem_of_mem_left hyV
      (hs (mem_connectedComponentIn hx') hy ▸ hxW rfl)

end TopologyByExample.PolishSpaces
