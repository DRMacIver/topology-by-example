/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCoverLocal
public import TopologyByExample.Theorems.StarCoverUnion
public import TopologyByExample.Theorems.StarCoverSums
public import TopologyByExample.Operators.LevelCone
import Mathlib.Tactic.TypeStar

/-!
# Countable selections and reflection for level cones

A single level slice projects onto the base and admits a closed
neighbourhood disjoint from the apex. Countably many slices and the
apex suffice for the countable selection properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

open LevelCone LevelledSpace

variable {L : Type*} [TopologicalSpace L] [LevelledSpace L]

private theorem level_section [T1Space L] (x : X) (y : L) :
    ∃ (f : LevelCone L X → X) (S R U : Set (LevelCone L X)),
      IsClosed S ∧ IsClosed R ∧ IsOpen U ∧ S ⊆ interior R ∧ R ⊆ U ∧
      ContinuousOn f U ∧ ∀ a : X, ∃ z ∈ S, f z = a := by
  let f : LevelCone L X → X := fun z ↦ Option.elim z x Prod.fst
  let S := range (fun a : X ↦ of (a, y))
  let R : Set (LevelCone L X) := of '' {p | level p.2 < 2 * (level y + 1)}
  let U := range (of : X × L → LevelCone L X)
  refine ⟨f, S, R, U, (isClosedEmbedding_slice y).isClosed_range,
    isClosed_lower _, isOpenEmbedding_of.isOpen_range, ?_, image_subset_range _ _, ?_,
    fun a ↦ ⟨of (a, y), mem_range_self a, rfl⟩⟩
  · rintro _ ⟨a, rfl⟩
    exact mem_interior_iff_mem_nhds.mpr
      (isOpenEmbedding_of.image_mem_nhds.mpr (lower_mem_nhds (a, y)))
  · rintro _ ⟨p, rfl⟩
    have h : ContinuousAt f (of p) :=
      isOpenEmbedding_of.continuousAt_iff.mp continuous_fst.continuousAt
    exact h.continuousWithinAt

/-- The two point star conditions descend along level cones. -/
theorem PointStar.of_level [T1Space L] (h : PointStar b (LevelCone L X)) : PointStar b X := by
  rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
  · exact .of_empty
  obtain ⟨y, -⟩ := exists_level (L := L) 0
  obtain ⟨f, S, R, U, hs, -, hu, hsr, hru, hf, he⟩ := level_section x y
  exact h.of_closed hs hu (hsr.trans (interior_subset.trans hru)) hf he

/-- The two family star conditions descend along level cones. -/
theorem FamilyStar.of_level [T1Space L] (h : FamilyStar b (LevelCone L X)) :
    FamilyStar b X := by
  rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
  · exact .of_empty
  obtain ⟨y, -⟩ := exists_level (L := L) 0
  obtain ⟨f, S, R, U, hs, hr, hu, hsr, hru, hf, he⟩ := level_section x y
  exact h.of_closed hs hr hu hsr hru hf he

/-- Over a countable level space the strong star-Lindelöf property
passes both ways. -/
theorem StronglyStarLindelof.level_iff [T1Space L] [Countable L] :
    StronglyStarLindelof (LevelCone L X) ↔ StronglyStarLindelof X := by
  refine ⟨PointStar.of_level, fun h ↦ ?_⟩
  refine of_images (Z := fun _ : L ↦ X) (fun _ ↦ h) (fun y a ↦ of (a, y))
    (fun y ↦ (isClosedEmbedding_slice y).continuous) (countable_singleton apex) ?_
  intro z
  cases z with
  | apex => exact .inl rfl
  | of p => exact .inr ⟨p.2, p.1, rfl⟩

/-- Over a countable level space the star-Lindelöf property passes both ways. -/
theorem StarLindelof.level_iff [T1Space L] [Countable L] :
    StarLindelof (LevelCone L X) ↔ StarLindelof X := by
  refine ⟨FamilyStar.of_level, fun h ↦ ?_⟩
  refine of_images (Z := fun _ : L ↦ X) (fun _ ↦ h) (fun y a ↦ of (a, y))
    (fun y ↦ (isClosedEmbedding_slice y).continuous) (countable_singleton apex) ?_
  intro z
  cases z with
  | apex => exact .inl rfl
  | of p => exact .inr ⟨p.2, p.1, rfl⟩

end TopologyByExample.StarCover
