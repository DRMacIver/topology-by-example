/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.CWFirstHomology

/-!
# Open covers of a wedge

The summands enlarged by open neighbourhoods of the opposite basepoint
form an open cover. The overlap is the wedge of the neighbourhoods.

This material was written by Claude Opus 5.5 (Anthropic's AI model) working under
the direction of Deklan Webster. It was extracted into this file by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

universe u

namespace TopologyByExample.WedgeAt

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}

/-- A wedge of path-connected spaces is path-connected. -/
theorem pathConnectedSpace_of_summands [PathConnectedSpace X] [PathConnectedSpace Y] :
    PathConnectedSpace (WedgeAt X Y x y) :=
  ⟨inferInstance, (pathPreconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩).joined⟩

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- The summands, enlarged by neighbourhoods of the other basepoint, cover the wedge. -/
theorem region_cover {A : Set X} {B : Set Y} (hx : x ∈ A) (hy : y ∈ B) :
    wedgeRegion x y univ B ∪ wedgeRegion x y A univ = univ := by
  apply eq_univ_of_forall
  intro z
  have hz : z ∈ range (inl (x₀ := x) (y₀ := y)) ∪ range inr := by
    rw [range_inl_union_range_inr]; trivial
  rcases hz with ⟨a, rfl⟩ | ⟨b, rfl⟩
  · exact Or.inl (by simp [wedgeRegion, hy])
  · exact Or.inr (by simp [wedgeRegion, hx])

omit [TopologicalSpace X] [TopologicalSpace Y] in
/-- The two enlarged summands meet in the wedge of the two neighbourhoods. -/
theorem region_inter {A : Set X} {B : Set Y} :
    wedgeRegion x y univ B ∩ wedgeRegion x y A univ = wedgeRegion x y A B := by
  simp only [wedgeRegion, preimage_univ, subset_univ, inf_of_le_right, inf_of_le_left,
    inter_comm]

end TopologyByExample.WedgeAt
