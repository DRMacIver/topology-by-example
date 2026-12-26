/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.Resolved.SequentialDiscreteness.Questions
import TopologyByExample.Theorems.TinyBundle015

/-!
# Sequentially discrete spaces of size continuum

Under CH, TBE-OP-7194 fails. Thus every compact subset of a sequentially discrete
space of size continuum is finite, and well-filteredness follows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved

open Cardinal FrontierMined

/-- The negative consistency direction of TBE-OP-7996. -/
public theorem not_op7996_of_ch (h : continuum.{0} = aleph 1) : ¬ Curated100Frontier7996 := by
  rintro ⟨X, t, hc, hs, hw⟩
  exact Solutions.TightnessQuestions.not_op7194_of_ch h
    ⟨X, t, hc, hs, fun _ ↦ hw wellFilteredSpace_of_anticompactSpace⟩

end TopologyByExample.OpenProblems.Resolved
