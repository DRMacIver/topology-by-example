/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalProperties
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Cardinals.TinyBundle006

/-!
# Countable pseudocharacter in Hausdorff neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Cardinals

/-- Hereditary Lindelöfness gives countable pseudocharacter on each Hausdorff chart. -/
theorem gdelta_points_of_locallyHausdorff {X : Type*} [TopologicalSpace X]
    [HereditarilyLindelofSpace X] [LocallyHausdorffSpace X] (x : X) :
    IsGδ ({x} : Set X) := by
  obtain ⟨H, hx, ht⟩ := LocallyHausdorffSpace.out x
  have hxi := mem_interior_iff_mem_nhds.mpr hx
  let x' : H := ⟨x, interior_subset hxi⟩
  obtain ⟨U, hu, he⟩ := (gdelta_points_of_hereditarilyLindelof x').eq_iInter_nat
  choose V hv heq using fun i ↦ isOpen_induced_iff.mp (hu i)
  have hs : ({x} : Set X) = interior H ∩ ⋂ i, V i := by
    refine Subset.antisymm (singleton_subset_iff.mpr ⟨hxi, ?_⟩) ?_
    · have h : x' ∈ ⋂ i, U i := he ▸ mem_singleton x'
      exact mem_iInter.mpr fun i ↦ show x' ∈ Subtype.val ⁻¹' V i from
        (heq i).symm ▸ mem_iInter.mp h i
    · rintro y ⟨hy, hm⟩
      let y' : H := ⟨y, interior_subset hy⟩
      have h : y' ∈ ⋂ i, U i := mem_iInter.mpr fun i ↦ by
        rw [← heq i]
        exact mem_iInter.mp hm i
      rw [← he] at h
      exact congrArg Subtype.val (show y' = x' from h)
  rw [hs]
  exact isOpen_interior.isGδ.inter (IsGδ.iInter_of_isOpen hv)

end TopologyByExample.Cardinals
