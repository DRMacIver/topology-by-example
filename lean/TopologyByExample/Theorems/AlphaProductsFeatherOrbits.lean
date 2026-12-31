/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsFeatherCover
public import TopologyByExample.Theorems.AlphaProductsSelectionFirst
import TopologyByExample.Theorems.CompactHausdorffBatch12GruenhageKoszmider

/-!
# Paracompactness on open Čech-complete orbits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha.Feathered

open CdhLocallyCompact SemitopologicalGroups

variable {X : Type*} [TopologicalSpace X]

/-- Paracompactness follows orbit by orbit. -/
theorem paracompact_of_cech [CechCompleteSpace X] [OpenOrbitsSpace X]
    [AbelianHomeomorphismGroup X] : ParacompactSpace X := by
  let I := range (orbit : X → Set X)
  refine CompactHausdorff.paracompactSpace_of_clopen_paracompact_partition
    (P := (Subtype.val : I → Set X)) ?_ ?_ ?_ ?_
  · rintro ⟨_, x, rfl⟩
    exact clopen_orbit x
  · rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩ ne
    refine Set.disjoint_left.mpr fun z hx hy ↦ ne (Subtype.ext ?_)
    exact Set.ext fun w ↦
      ⟨fun hw ↦ exists_map_eq (mem_orbit_of_mem_orbit hy hx) hw,
        fun hw ↦ exists_map_eq (mem_orbit_of_mem_orbit hx hy) hw⟩
  · exact eq_univ_of_forall fun x ↦
      mem_iUnion.mpr ⟨⟨_, mem_range_self x⟩, mem_orbit_self x⟩
  rintro ⟨_, x, rfl⟩
  obtain ⟨hg, ht⟩ := group_orbit x
  exact paracompact ht

end TopologyByExample.Alpha.Feathered
