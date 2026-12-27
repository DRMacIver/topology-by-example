/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.OpenSubgroup
import Mathlib.Topology.Separation.Regular

/-!
# Open subgroups and the identity component

A neighbourhood of the identity component in a compact Hausdorff group
contains a clopen identity neighbourhood and hence an open subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [CompactSpace G]

/-- Compactness reduces the clopen intersection defining the component to
one clopen set inside the prescribed open set. -/
theorem open_subgroup_inside [T2Space G] {U : Set G} (ho : IsOpen U)
    (hc : connectedComponent (1 : G) ⊆ U) : ∃ H : OpenSubgroup G, (H : Set G) ⊆ U := by
  let S := {s : Set G // IsClopen s ∧ 1 ∈ s}
  have : Nonempty S := ⟨⟨univ, isClopen_univ, mem_univ _⟩⟩
  have hd : Directed (· ⊇ ·) (Subtype.val : S → Set G) := fun i j ↦
    ⟨⟨i.val ∩ j.val, i.property.1.inter j.property.1, i.property.2, j.property.2⟩,
      inter_subset_left, inter_subset_right⟩
  rw [connectedComponent_eq_iInter_isClopen] at hc
  obtain ⟨s, hs⟩ := ho.isClosed_compl.isCompact.elim_directed_family_closed
    (Subtype.val : S → Set G) (fun i ↦ i.property.1.isClosed)
      (disjoint_compl_left_iff_subset.mpr hc) hd
  obtain ⟨H, hh⟩ := IsTopologicalGroup.exist_openSubgroup_sub_clopen_nhds_of_one
    s.property.1 s.property.2
  exact ⟨H, hh.trans (disjoint_compl_left_iff_subset.mp hs)⟩

end TopologyByExample.HereditaryNss
