/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Spaces.CompactSuslinInterval
import TopologyByExample.Theorems.Separation

/-!
# A compact Suslin interval has no dense Moore subspace

All subspaces are Lindelöf, so a Moore subspace would be separable.
The interval itself is nonseparable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SuslinMoore

open SuslinLine SuslinProductCone

private theorem separable {X : Type} [TopologicalSpace X] [LindelofSpace X]
    (h : IsMooreSpace X) : SeparableSpace X := by
  obtain ⟨_, _, G, hg, hs⟩ := h
  choose V hv hx using fun n x ↦ mem_sUnion.mp ((hg n).2.symm.subset (mem_univ x))
  choose D hd hD using fun n ↦ countable_cover_nhds
    (U := V n) fun x ↦ ((hg n).1 _ (hv n x)).mem_nhds (hx n x)
  refine ⟨⋃ n, D n, countable_iUnion hd, fun x ↦ mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
  obtain ⟨n, hn⟩ := hs x U ho hu
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp ((hD n).symm.subset (mem_univ x))
  exact ⟨y, hn (mem_sUnion.mpr ⟨V n y, ⟨hv n y, hm⟩, hx n y⟩), mem_iUnion.mpr ⟨n, hy⟩⟩

/-- A binary Suslin tree gives an example for TBE-OP-1697. -/
public theorem of_tree (h : ExistsBinarySouslinTree) :
    Opit1SetTheoretic.ReedZfcFirstCountablePerfectRegularNoDenseMoore := by
  have : HereditarilyLindelofSpace (Interval h) :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  refine ⟨Interval h, inferInstance, inferInstance, inferInstance, inferInstance,
    fun _ hc ↦ hc.isGδ, ?_⟩
  rintro ⟨D, hd, hm⟩
  have := separable hm
  exact interval_not_separable h (hd.denseRange_subtypeVal.separableSpace continuous_subtypeVal)

end TopologyByExample.OpenProblems.Resolved.SuslinMoore
