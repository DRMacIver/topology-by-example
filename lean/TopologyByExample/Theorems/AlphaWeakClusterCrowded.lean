/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakClusterNodec
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.NodecCompactSets
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The strongest α-property in crowded countably paracompact nodec spaces

In a T₁ space without isolated points every set converging to x
must be almost contained in the cluster points of the neighbourhood
filter of x, since the remaining points form a closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- In a crowded T₁ nodec space each set converging to x has only
finitely many points admitting disjoint neighbourhoods from x. -/
theorem almost_clusterPt_of_nodec (h : NodecSpace X) (hn : ¬ HasIsolatedPoint X)
    {x : X} {S : Set X} (hc : Converges x S) :
    (S \ {y | ClusterPt y (𝓝 x)}).Finite := by
  let D := S \ {y | ClusterPt y (𝓝 x)}
  have hd : IsDiscrete D := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro y hy
    have hp : ¬ ClusterPt y (𝓝 x) := hy.2
    rw [clusterPt_iff_forall_mem_closure] at hp
    push Not at hp
    obtain ⟨V, hv, hyV⟩ := hp
    have he : IsOpen ((closure V)ᶜ \ ((S \ V) \ {y})) :=
      isClosed_closure.isOpen_compl.sdiff (hc _ hv).sdiff.isClosed
    refine ⟨_, he, subset_antisymm ?_ (singleton_subset_iff.mpr
      ⟨⟨hyV, fun hh ↦ hh.2 rfl⟩, hy⟩)⟩
    exact fun z hz ↦ by_contra fun h ↦ hz.1.2 ⟨⟨hz.2.1, fun he ↦
      hz.1.1 (subset_closure he)⟩, h⟩
  have : TDSpace X := THalfSpace.of_t1.td
  have hclosed := h.closed_of_discrete hd fun y _ ho ↦ hn ⟨y, ho⟩
  have hx : x ∉ D := fun he ↦ he.2
    (clusterPt_iff_forall_mem_closure.mpr fun V hv ↦ subset_closure (mem_of_mem_nhds hv))
  exact (hc _ (hclosed.isOpen_compl.mem_nhds hx)).subset fun _ hz ↦
    ⟨hz.1, fun he ↦ he hz⟩

/-- The cluster points form a single set that absorbs each row and
itself converges to the given point. -/
theorem one_of_crowded_nodec [CountablyParacompactSpace X]
    (h : NodecSpace X) (hn : ¬ HasIsolatedPoint X) : Space .one X := by
  refine one_of_converging_part _ (converges_clusterPt_of_nodec h)
    (fun _ _ ↦ ∅) (fun _ _ _ _ ↦ Subset.rfl) (fun _ _ _ ↦ ⟨0, empty_subset _⟩) ?_
  intro x S hc _
  rw [union_empty]
  exact almost_clusterPt_of_nodec h hn hc

end TopologyByExample.Alpha
