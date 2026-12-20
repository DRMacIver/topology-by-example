/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.Spaces.BernsteinCompactFan

/-!
# Two-move selections on a compactly coherent fan

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved

open BernsteinCompactFan

/-- TBE-OP-11375. The fan admits the two-move strategy but no σ-relatively compact cover. -/
theorem twoMarkovCompactFan : FrontierMined.RankedTriple0540 :=
  ⟨Fan, inferInstance, twoMarkov, inferInstance, not_sigmaRelative⟩

end TopologyByExample.OpenProblems.Resolved
