/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleLine
public import TopologyByExample.Theorems.FullyClosedMaps.Transversal
public import TopologyByExample.Theorems.LuzinResolution.Obstruction

/-!
# Strong Choquet sections and axes

Full closedness of the projection makes the midpoint section
strongly Choquet, as well as its axis above each compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

/-- A midpoint section is strongly Choquet, for any set of sites. -/
theorem choquet (E : Set ℝ) : StronglyChoquetSpace (Section E) := by
  apply FullyClosedMaps.transversal continuous_base (fullyClosed E)
    (show InjOn base (core E) from fun p hp q hq h ↦
      congrArg Subtype.val (separate (a₁ := ⟨p, hp⟩) (a₂ := ⟨q, hq⟩) h))
  have he : base '' core E = range (base (E := E)) := by
    refine Subset.antisymm (image_subset_range _ _) ?_
    rintro _ ⟨p, rfl⟩
    exact ⟨_, canon E (base p) (good p), rfl⟩
  rw [he]
  exact isCompact_range continuous_base

/-- The axis over any compact set of positions is strongly Choquet too. -/
theorem line_choquet (E : Set ℝ) {J : Set ℝ}
    (hj : IsCompact J) (hb : J ⊆ Icc (-1 : ℝ) 1) :
    StronglyChoquetSpace (line E J) := by
  apply FullyClosedMaps.transversal continuous_base (fullyClosed E)
    (show InjOn base (line E J) from fun _ hp _ hq h ↦
      inject E J hp hq (congrArg Prod.fst h))
  let f (a : ℝ) : Box := (a, 0, 0)
  have he : base '' line E J = f '' J := by
    refine Subset.antisymm (image_subset_iff.mpr fun _ hp ↦ hp.2) ?_
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨_, mid_mem E ha (abs_le.mpr (hb ha)), rfl⟩
  rw [he]
  exact hj.image (continuous_id.prodMk continuous_const)

end Midpoint

end TopologyByExample.LuzinResolution
