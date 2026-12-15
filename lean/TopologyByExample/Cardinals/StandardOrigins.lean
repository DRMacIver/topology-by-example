/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.StandardCompact
public import TopologyByExample.Cardinals.Subspaces
public import TopologyByExample.Theorems.LinesWithOrigins
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lines with multiple origins

The origins are closed discrete. The opposite bound on weight comes
from taking one countable base per sheet.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals.Standard

open WithOrigins

/-- The extent counts the origins, with the usual countable minimum. -/
theorem origins_extent_and_weight (I : Type) :
    extent (LineWithOrigins I) = max ℵ₀ #I ∧ weight (LineWithOrigins I) = max ℵ₀ #I := by
  let f : I → LineWithOrigins I := origin
  have hc {D : Set (LineWithOrigins I)} (h : D ⊆ range f) : IsClosed D := by
    rw [← image_preimage_eq_of_subset h]
    exact isClosed_origin_image _
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun D hD ↦ ⟨D, hc hD, inter_eq_self_of_subset_left hD⟩
  have he : max ℵ₀ #I ≤ extent (LineWithOrigins I) := by
    refine max_le (aleph0_le_extent _) ?_
    rw [← mk_range_eq f origin_injective]
    exact mk_le_extent (hc Subset.rfl) hd
  have hw : weight (LineWithOrigins I) ≤ max ℵ₀ #I := by
    refine weight_le_of_open_cover (le_max_left _ _) (le_max_right _ _)
      (fun i : I ↦ range (chart i : ℝ → LineWithOrigins I)) isOpen_range_chart
      (iUnion_eq_univ_iff.mp iUnion_range_chart) fun i ↦ ?_
    rw [← weight_homeomorph (isOpenEmbedding_chart i).isEmbedding.toHomeomorph,
      weight_eq_aleph0_iff.mpr inferInstance]
    exact le_max_left _ _
  have h := (extent_le_lindelofDegree (LineWithOrigins I)).trans (lindelofDegree_le_weight _)
  exact ⟨(h.trans hw).antisymm he, hw.antisymm (he.trans h)⟩

theorem continuum_le_extent_origins : (𝔠 : Cardinal) ≤ extent (LineWithOrigins ℝ) := by
  rw [(origins_extent_and_weight ℝ).1, mk_real]
  exact le_max_right _ _

theorem power_le_extent_origins : (2 : Cardinal) ^ 𝔠 ≤ extent (LineWithOrigins (Set ℝ)) := by
  rw [(origins_extent_and_weight (Set ℝ)).1, mk_set, mk_real]
  exact le_max_right _ _

assert_standard_axioms origins_extent_and_weight

end TopologyByExample.Cardinals.Standard
