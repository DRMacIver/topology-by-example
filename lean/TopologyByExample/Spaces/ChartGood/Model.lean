/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldPart05

/-!
# The long strip and attached intervals of Good’s surface

Retain the geometric data used below. The arguments on continuous
maps and dimension need no club-guessing condition on the ladders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

/-- The copy of the original strip inside the selected surface. -/
def inside (D : StageData) : Strip → D.Space := stripPoint

/-- The interval attached at a positive ordinal. -/
def edge (D : StageData) (a : PositiveIndex) : Fibre → D.Space := fibrePoint a

/-- The joint projection to longitude and height. -/
def down (D : StageData) : D.Space → LongRay × Ioc (0 : ℝ) 1 := blowdown

/-- Longitude in the long ray. -/
def base {D : StageData} (p : D.Space) : LongRay := longitude p

/-- Height with value one on each attached interval. -/
def alt {D : StageData} (p : D.Space) : ℝ := height p

/-- A long strip with plane stages, an attached interval above each
positive ordinal, and a continuous projection collapsing these intervals. -/
structure Model (D : StageData) : Prop where
  /-- The open strip has the product topology. -/
  strip : IsOpenEmbedding (inside D)
  /-- The original strip is dense in the surface. -/
  dense : DenseRange (inside D)
  /-- The projection collapses each attached interval to a point at height one. -/
  projection : Continuous (down D)
  /-- Each added interval carries its usual topology. -/
  fibre : ∀ a, IsEmbedding (edge D a)
  /-- The vertical at an ordinal converges to the origin at its upper end. -/
  limit : ∀ a, Tendsto (fun r : Ioo (0 : ℝ) 1 ↦ inside D (positiveCut a, r))
    atTop (𝓝 (edge D a icoZero))

variable {D : StageData} (H : Model D)

open PrueferAttachment in
/-- Good's construction supplies the geometric data, including density
of the strip and embeddedness of each attached interval. -/
theorem model_of_control {G : ClubGuessingStarSequence} {S : StationaryLevels}
    {P : OriginProfile G S} (h : SurfaceControl D P)
    (hc : ∀ a, LocalControl G S a (D.topology a)) : Model D := by
  refine ⟨h.stripEmbedding, ?_, h.blowdownContinuous, ?_, h.verticalLimit⟩
  · intro x
    obtain ⟨a, z, rfl⟩ := D.unionData.exists_stage x
    have hd : @DenseRange (D.Stage a) inferInstance (BoundedStrip a) (boundedStripPoint a) :=
      (hc a).stripDense
    have he := D.unionData.continuous_inclusion a
    refine closure_mono ?_ (image_closure_subset_closure_image he ⟨z, hd z, rfl⟩)
    rintro _ ⟨_, ⟨p, rfl⟩, rfl⟩
    exact ⟨boundedStripInStrip a p, rfl⟩
  intro a
  obtain ⟨j, hj, he⟩ := (hc a.val).fibreCharts a le_rfl
  have hji : @IsOpenEmbedding (Attached planeSlit) (D.Stage a.val) inferInstance
      inferInstance j := hj
  have heq : D.unionData.inclusion a.val ∘ j ∘ fibre planeSlit =
      (edge D a) := by
    funext t
    exact congrArg (D.unionData.inclusion a.val) (he t)
  rw [← heq]
  exact (D.unionData.isOpenEmbedding_inclusion _).isEmbedding.comp
    (hji.isEmbedding.comp (isClosedEmbedding_fibre _).isEmbedding)

/-- The selected surface in the catalogue has the long strip model. -/
theorem model (h : ClubGuessingStar) :
    Model (constructedStages (Classical.choice h) stationaryLevels) :=
  model_of_control (space_control h) (constructedLocalControl _ _)

include H

/-- The horizontal coordinate is continuous. -/
theorem Model.horizontal : Continuous (@base D) :=
  H.projection.fst

/-- The original strip height extends by one on the added intervals. -/
theorem Model.vertical : Continuous (@alt D) :=
  continuous_subtypeVal.comp H.projection.snd

end TopologyByExample.ChartGood
