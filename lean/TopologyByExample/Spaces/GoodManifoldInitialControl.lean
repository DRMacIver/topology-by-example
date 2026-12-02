/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldLocal
public import TopologyByExample.Spaces.GoodManifoldInitial

/-!
# The actual initial stage with all retained controls

The zero stage is the original open square and has no attached fibre. Its
explicit chart supplies the plane and strip assertions; all assertions about
origins and inserted intervals are vacuous. This is the base case of the
simultaneous stage construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The previously constructed open-square topology on the literal zero-stage carrier. -/
@[instance_reducible] def initialTopology : TopologicalSpace (stage zero) :=
  inferInstanceAs (TopologicalSpace InitialStage)

/-- The explicit zero stage satisfies every retained stage-control requirement. -/
theorem initialLocalControl (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    LocalControl G S zero initialTopology := by
  let : TopologicalSpace (stage zero) := initialTopology
  let e : stage zero ≃ₜ BoundedStrip zero :=
    initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩
  have he : ⇑e.symm = boundedStripPoint zero := rfl
  refine {
    plane := ⟨initialChart⟩
    stripEmbedding := ?_
    stripDense := ?_
    blowdownContinuous := continuous_initialBlowdown
    originsClosed := ?_
    lowerOriginNeighbourhood := ?_
    fibreCharts := ?_
    verticalLimit := ?_
    compactTail := ?_ }
  · rw [← he]
    exact e.symm.isOpenEmbedding
  · rw [← he]
    exact e.symm.surjective.denseRange
  · have hset : {p : stage zero | ∃ b : PositiveIndex, p.val = origin b} = ∅ := by
      apply eq_empty_iff_forall_notMem.2
      rintro p ⟨b, heq⟩
      have hp := p.property
      rw [heq] at hp
      exact (not_le_of_gt b.property) hp
    rw [hset]
    exact isClosed_empty
  · intro b hb
    exact ((not_le_of_gt b.property) hb).elim
  · intro b hb
    exact ((not_le_of_gt b.property) hb).elim
  · intro b hb
    exact ((not_le_of_gt b.property) hb).elim
  · intro b hb
    exact ((not_le_of_gt (positiveLimit G b).property) hb).elim

end TopologyByExample.GoodManifold
