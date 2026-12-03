/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldExtensionControl
public import TopologyByExample.Spaces.GoodManifoldInitialControl
public import TopologyByExample.Spaces.GoodManifoldGlobalControl
public import TopologyByExample.Spaces.PrueferAttachmentFromStages

/-!
# The constructed controlled Dowker manifold

The actual initial square and positive slit attachments extend every coherent
controlled history. Well-founded coherent choice therefore produces the full
stage family. Its open union has the proved surface controls, and its origin
profile is induced by those actual stages. The club-guessing principle remains
an explicit combinatorial hypothesis; no topological existence is assumed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Order Topology

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The actual initial and positive constructions extend every coherent controlled history. -/
theorem localControl_hasStageExtension (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    HasStageExtension (LocalControl G S) := by
  intro a t ht hc
  by_cases ha : a = zero
  · subst a
    refine ⟨initialTopology, initialLocalControl G S, ?_⟩
    intro b hb
    exact ((not_lt_of_ge (zero_le b)) hb).elim
  · let a' : PositiveIndex := ⟨a, lt_of_le_of_ne (zero_le a) (Ne.symm ha)⟩
    let D := earlierStages G S a t ht hc
    let : TopologicalSpace (old a) := inferInstanceAs (TopologicalSpace D.Old)
    obtain ⟨Q⟩ := exists_positiveAttachment_of_earlier G S a' t ht hc
    exact ⟨completedStageTopology a' Q.completion,
      localControl_of_positiveAttachment G S a' t ht hc Q,
      isOpenEmbedding_earlier_completed G S a' t ht hc Q⟩

/-- Actual controlled stage topologies exist simultaneously at every countable ordinal. -/
theorem exists_controlled_topologies (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    ∃ t : ∀ a : Index, TopologicalSpace (stage a), (∀ a, LocalControl G S a (t a)) ∧
      ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
        (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩) :=
  (localControl_hasStageExtension G S).exists_coherent_topologies

/-- The actual stage family and its induced origin profile satisfy every surface control. -/
theorem exists_controlled_surface (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    ∃ D : StageData, ∃ P : OriginProfile G S, SurfaceControl D P := by
  obtain ⟨t, ht, hc⟩ := exists_controlled_topologies G S
  exact ⟨controlledStageData G S t ht hc, (LocalControl.inducedOriginControl G S t ht hc).profile,
    LocalControl.surfaceControl G S t ht hc⟩

/-- The constructed stage family, selected from the proved simultaneous construction. -/
def constructedStages (G : ClubGuessingStarSequence) (S : StationaryLevels) : StageData :=
  Classical.choose (exists_controlled_surface G S)

/-- The actual origin profile in the selected construction. -/
def constructedOriginProfile (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    OriginProfile G S := Classical.choose (Classical.choose_spec (exists_controlled_surface G S))

/-- All controls hold for the selected actual construction. -/
theorem constructedSurfaceControl (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    SurfaceControl (constructedStages G S) (constructedOriginProfile G S) :=
  Classical.choose_spec (Classical.choose_spec (exists_controlled_surface G S))

/-- Good's manifold under the precise club-guessing principle. -/
abbrev Space (h : ClubGuessingStar) :=
  (constructedStages (Classical.choice h) stationaryLevels).Space

/-- The proved control of Good's manifold, with no topological existence hypothesis. -/
theorem space_control (h : ClubGuessingStar) :
    SurfaceControl (constructedStages (Classical.choice h) stationaryLevels)
      (constructedOriginProfile (Classical.choice h) stationaryLevels) :=
  constructedSurfaceControl (Classical.choice h) stationaryLevels

end TopologyByExample.GoodManifold
