/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# First-countable linearly Lindelöf spaces

The unconditional existence statement of TBE-OP-2979 is the negation of TBE-OP-0745.
The conditional question TBE-OP-11180 is separate.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.FirstCountableLinearLindelof

/-- An example in TBE-OP-2979 is exactly a counterexample to TBE-OP-0745. -/
theorem example_iff_not :
    Opit2Ch18To37.PavlovAlephOmegaLtCImpliesFirstCountableLinearlyLindelof ↔
      ¬ PearlTopologyProceedings2.OxfordArhangelskiiFirstCountableLinearlyLindelofIsLindelof := by
  constructor
  · rintro ⟨X, t, h, f, l, n⟩ hall
    exact n (hall X h f l)
  · intro hn
    by_contra h
    exact hn fun X t ht hf hl ↦ Classical.byContradiction fun n ↦ h ⟨X, t, ht, hf, hl, n⟩

end TopologyByExample.OpenProblems.Resolved.FirstCountableLinearLindelof
