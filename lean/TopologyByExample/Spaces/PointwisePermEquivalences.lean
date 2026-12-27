/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermSequential
public import TopologyByExample.Spaces.PointwisePermPiBase
public import TopologyByExample.Spaces.PointwisePermHereditary
public import TopologyByExample.Spaces.PointwisePermRetracts
public import TopologyByExample.Spaces.PointwisePermSizesProfile
public import TopologyByExample.Spaces.PointwisePermRealcompact

/-!
# Support and countability criteria

Combine the support criteria, cardinal conditions and retraction
statements for the three standard support bounds.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open OrdinalFunction Cardinals

namespace Data

variable (d : Data)

theorem sequences :
    (SigmaEmbedding d.Space ↔ d.Supported) ∧ (WSpace d.Space ↔ d.Supported) ∧
    (FrechetUrysohnSpace d.Space ↔ d.Supported) ∧ (SequentialSpace d.Space ↔ d.Supported) ∧
    (CountablyTightSpace d.Space ↔ d.Supported) :=
  ⟨d.sigma_iff, d.game_iff, d.frechet_iff, d.sequential_iff, d.countable_iff⟩

theorem pi_bases :
    (∃ B : ℕ → Set (Set d.Space), IsPiBase (⋃ k, B k) ∧ ∀ k, (B k).PairwiseDisjoint id) ∧
    SigmaGroup.PointCountablePiBase d.Space :=
  ⟨d.sigmaDisjointPiBase, d.pointCountablePiBase⟩

theorem countability :
    (SecondCountableTopology d.Space ↔ Countable d.I) ∧
    (MetrizableSpace d.Space ↔ Countable d.I) ∧
    (FirstCountableTopology d.Space ↔ Countable d.I) ∧
    ((∀ g : d.Space, IsGδ ({g} : Set d.Space)) ↔ Countable d.I) ∧
    (CompletelyNormalSpace d.Space ↔ Countable d.I) :=
  ⟨⟨fun _ ↦ d.first_iff.mp inferInstance, d.second⟩, d.metric_iff, d.first_iff,
    d.points_iff, d.completely_normal_iff⟩

theorem completeness :
    (PolishSpace d.Space ↔ d.Full ∧ Countable d.I) ∧
    (CechCompleteSpace d.Space ↔ d.Full ∧ Countable d.I) :=
  ⟨d.polish_iff, d.cech_iff⟩

theorem realcompactness :
    (RealcompactSpace d.Space → BelowMeasurable d.I) ∧
    (d.Full → (RealcompactSpace d.Space ↔ BelowMeasurable d.I)) ∧
    (d.Finitary → (RealcompactSpace d.Space ↔ BelowMeasurable d.I)) :=
  ⟨d.small_of_realcompact, d.full_realcompact, d.finitary_realcompact⟩

theorem block_retractions {J K : Type} [TopologicalSpace K] [DiscreteTopology K]
    (e : J × K ≃ d.I) (a : K) :
    (d.Full → ∃ (i : (J → K) → d.Space) (r : d.Space → J → K),
      IsClosedEmbedding i ∧ Continuous r ∧ Function.LeftInverse r i) ∧
    (d.Supported → d.ContainsCountable →
      let X := {f : J → K | {j | f j ≠ a}.Countable}
      ∃ (i : X → d.Space) (r : d.Space → X),
        IsClosedEmbedding i ∧ Continuous r ∧ Function.LeftInverse r i) :=
  ⟨d.full_retract e a, d.restricted_retract e a⟩

end Data

end TopologyByExample.PointwisePerm
