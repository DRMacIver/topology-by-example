/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Certificates.Sentence
public import TopologyByExample.OpenProblems.Resolved.ChFreePoints
import TopologyByExample.Axioms.Independence.CH
import TopologyByExample.Forcing.Combinatorics.AxiomsCardinal
import TopologyByExample.Forcing.CompactPoints.Internal
import TopologyByExample.Forcing.LadderChains.Result
import TopologyByExample.Forcing.PointFamilies.Internal

/-!
# A single certificate for CH and three point principles

The ladder iteration preserves GCH. Its single-family and paired stages
give all three free set principles in the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.ChFreePoints

open Forcing

private theorem witnessed : ∃ M : CTM.{0}, M.Witnesses Hypotheses := by
  obtain ⟨M, hg, -, hp, hf, hs⟩ := UniverseProfile.exists_gch_ladder_points.{0}
  exact ⟨M, .and
    ⟨chIndependentOfZFC.toConsistentWithZFC, satisfies_chSentence_iff.mpr (gchIn_implies_chIn hg)⟩
    (.and (.of_sentence PointFamiliesFreeIn.exists_sentence PointFamiliesFreeIn.univ_iff hp)
      (.and (.of_sentence SplittingFarHasFreeSequenceIn.exists_sentence
          splittingFarHasFreeSequenceIn_univ_iff hf)
        (.of_sentence SeqCompactPointsFullIn.exists_sentence seqCompactPointsFullIn_univ_iff hs)))⟩

/-- Joint certificate for TBE-OP-0048, 0132, 0378 and 1013. -/
noncomputable def consistent : ConsistentWithZFC Hypotheses :=
  Classical.choice (let ⟨_, h⟩ := witnessed; h.consistent)

end TopologyByExample.OpenProblems.Resolved.ChFreePoints
