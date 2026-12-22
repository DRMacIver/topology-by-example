/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import TopologyByExample.Theorems.UniqueLimits
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples01

/-!
# Unique sequential limits and countable dimension

The countable cover by zero-dimensional pieces forces well-filteredness
in the presence of unique sequential limits.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

namespace TopologyByExample.OpenProblems

/-- TBE-OP-11334 has a negative answer. -/
public theorem not_op11334 : ¬FrontierMined.RankedTriple0348 := by
  rintro ⟨X, t, hd, hu, hf⟩
  exact hf UniqueLimits.wellFiltered_of_countableDimensional

end TopologyByExample.OpenProblems
