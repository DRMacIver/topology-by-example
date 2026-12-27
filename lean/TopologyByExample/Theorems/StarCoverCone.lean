/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCoverLocal
public import TopologyByExample.Theorems.StarCoverProducts
public import TopologyByExample.Theorems.StarCoverImages
public import TopologyByExample.Theorems.StarCoverSums
public import TopologyByExample.Theorems.TinyBundle044
public import TopologyByExample.Theorems.UniformConeFixedPoint
import Mathlib.Tactic.TypeStar

/-!
# Star covering properties of uniform-height cones

Projection from the positive-height part supplies the reflection.
Cylinder collapse gives three converses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarCover

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

open UniformCone

private theorem cone_section (x : X) :
    ∃ S R U : Set (UniformCone X), IsClosed S ∧ IsClosed R ∧ IsOpen U ∧
      S ⊆ interior R ∧ R ⊆ U ∧ ContinuousOn (baseProj x) U ∧
      ∀ y : X, ∃ z ∈ S, baseProj x z = y := by
  let S := {z : UniformCone X | 1 ≤ height z}
  let R := {z : UniformCone X | (1 : ℝ) / 2 ≤ height z}
  let U := range (of : X × ConeHeight → UniformCone X)
  refine ⟨S, R, U, isClosed_le continuous_const continuous_height,
    isClosed_le continuous_const continuous_height, isOpenEmbedding_of.isOpen_range,
    ?_, ?_, ?_, fun y ↦ ⟨base y, (show (1 : ℝ) ≤ 1 from le_rfl), rfl⟩⟩
  · intro z hz
    have ho : IsOpen {z : UniformCone X | (1 : ℝ) / 2 < height z} :=
      isOpen_lt continuous_const continuous_height
    exact interior_maximal (fun t h ↦ (show (1 : ℝ) / 2 ≤ height t from
      (show (1 : ℝ) / 2 < height t from h).le)) ho
      (lt_of_lt_of_le (by norm_num : (1 : ℝ) / 2 < 1) hz)
  · rintro (_ | p) hz
    · change (1 : ℝ) / 2 ≤ 0 at hz
      norm_num at hz
    exact mem_range_self p
  · rintro _ ⟨p, rfl⟩
    exact (continuousAt_baseProj x p).continuousWithinAt

private theorem compact_empty [IsEmpty X] : CompactSpace (UniformCone X) := by
  have : Subsingleton (UniformCone X) := by unfold UniformCone; infer_instance
  infer_instance

/-- Both point selection properties descend from a uniform cone. -/
theorem PointStar.of_cone (h : PointStar b (UniformCone X)) : PointStar b X := by
  rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
  · exact .of_empty
  obtain ⟨S, R, U, hs, -, hu, hsr, hru, hf, he⟩ := cone_section x
  exact h.of_closed hs hu (hsr.trans (interior_subset.trans hru)) hf he

/-- Both family selection properties pass in both directions for uniform cones. -/
theorem FamilyStar.cone_iff : FamilyStar b (UniformCone X) ↔ FamilyStar b X := by
  constructor
  · intro h
    rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
    · exact .of_empty
    obtain ⟨S, R, U, hs, hr, hu, hsr, hru, hf, he⟩ := cone_section x
    exact h.of_closed hs hr hu hsr hru hf he
  intro h
  rcases isEmpty_or_nonempty X with he | hn
  · have := compact_empty (X := X)
    cases b
    · exact StronglyStarCompact.of_compact.starCompact
    exact StronglyStarCompact.of_compact.starCompact.starLindelof
  exact h.prod_compact.image continuous_collapse surjective_collapse

/-- Strong star-Lindelöfness passes in both directions for uniform cones. -/
theorem StronglyStarLindelof.cone_iff :
    StronglyStarLindelof (UniformCone X) ↔ StronglyStarLindelof X := by
  refine ⟨PointStar.of_cone, fun h ↦ ?_⟩
  rcases isEmpty_or_nonempty X with he | hn
  · have := compact_empty (X := X)
    exact StronglyStarCompact.of_compact.stronglyStarLindelof
  exact PointStar.image h.prod_compact continuous_collapse surjective_collapse

end TopologyByExample.StarCover
