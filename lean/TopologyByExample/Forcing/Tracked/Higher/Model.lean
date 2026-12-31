/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Higher.Result
public import TopologyByExample.Forcing.Tracked.Sentence
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Constructible.DiamondStat.Model
import TopologyByExample.Forcing.Tracked.Final
import TopologyByExample.Forcing.Tracked.Rebuild.Ready
import TopologyByExample.Forcing.Tracked.Sparse.Ground
import TopologyByExample.Forcing.FarRelationRows.Guess
import TopologyByExample.Forcing.Constructible.Consequences

/-!
# A noncompact space with large bounding number

The clopen condition persists at every stage of the iteration. In the
final extension, complete the space and apply its closure property to
obtain the noncompact space of terminal paths.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

/-- Both free sequence principles and the thin set principle hold at large
bounding number, together with a perfectly normal countably compact
noncompact space. All the assertions refer to the same model. -/
theorem exists_higher_noncompact :
    ∃ N : CTM.{u}, NoncompactIn N.carrier ∧ SplittingFarHasFreeSequenceIn N.carrier ∧
      SeqCompactPointsFullIn N.carrier ∧ ThinSetPrincipleIn N.carrier ∧
      ¬ BoundingNumberEqAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      PowerAleph1EqContinuumIn N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      ¬ BorelIn N.carrier ∧ SplittingNumberEqAleph1In N.carrier ∧
      TowerNumberEqAleph1In N.carrier ∧ SmallHittingIn N.carrier ∧
      UnseparatedStepsIn N.carrier := by
  obtain ⟨M, hL, hg, -, hd⟩ := exists_ctm_constructible.{u}
  obtain ⟨H, h, hr, hl, ht, hc, hcov⟩ := exists_sparse_ground hd (gchIn_implies_chIn hg)
  have hbook := FarRelationRows.exists_book M (diamondStatIn_of_satisfies_axL hL)
  obtain ⟨N, hs, hr', hn⟩ := Boundary.exists_last (boundary M.carrier H) hg hbook
    (boundary_ready h hr hl ht hc) ht hc (boundary_holds ht hc hcov)
  obtain ⟨T, hT, hc', -⟩ := hr'.exists_space hs
  exact ⟨N, noncompactIn_of_close hT hc', hn⟩

assert_standard_axioms exists_higher_noncompact

end TopologyByExample.Forcing.Tracked
