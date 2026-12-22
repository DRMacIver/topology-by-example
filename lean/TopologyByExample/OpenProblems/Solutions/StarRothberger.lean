/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Spaces.ExceptionalStar

/-!
# Arc connectedness and a compact selection game on a star

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

/-- TBE-OP-11434. The star admits a single-choice strategy, but no Markov finite-choice strategy. -/
theorem starRothberger : FrontierMined.RankedTriple0727 :=
  ⟨ExceptionalStar.Star, inferInstance, inferInstance, ExceptionalStar.strategic.selection,
    ExceptionalStar.not_markov⟩

end TopologyByExample.OpenProblems.Resolved
