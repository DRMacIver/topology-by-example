/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LeafBundle001

/-!
# Locally connected Alexandroff duplicates

The isolated points of the Alexandroff duplicate of `X` are also closed, so a connected set
containing another point misses all of them. Every neighbourhood of the copy of a nonisolated
point contains some of them. Hence the duplicate of a T₁ space `X` is
locally connected only if `X` is discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- If the Alexandroff duplicate of a T₁ space is locally connected, then the space is discrete. -/
theorem discreteTopology_of_locallyConnectedSpace [T1Space X]
    [h : LocallyConnectedSpace (AlexandroffDuplicate X)] : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨W, hW, hWc, -⟩ :=
    locallyConnectedSpace_iff_connected_subsets.mp h (inner x) univ Filter.univ_mem
  obtain ⟨G, hG, hGW⟩ := mem_nhds_inner_iff.mp hW
  suffices hs : G ⊆ {x} from isOpen_singleton_iff_nhds_eq_pure x |>.mpr
    (le_antisymm (Filter.le_pure_iff.mpr (Filter.mem_of_superset hG hs)) (pure_le_nhds x))
  intro y hy
  by_contra hne
  have hyW : outer y ∈ W := hGW (outer y) hy fun he ↦ hne (congrArg fst he)
  have hsub := hWc.subset_isClopen (isClopen_singleton_outer y) ⟨_, hyW, rfl⟩
  have hx : inner x = outer y := hsub (mem_of_mem_nhds hW)
  exact absurd (congrArg Prod.snd hx) (by simp [inner, outer])

end TopologyByExample.AlexandroffDuplicate
