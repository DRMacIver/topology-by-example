/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Theorems.DeterminingCoverMichael

/-!
# The Michael line has a countable determining cover by metric spaces

Use the rationals, the irrationals and the irrationals with each rational
point adjoined in turn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open Opit2Ch01To17

/-- TBE-OP-1822. A countable determining cover by metrizable subspaces
does not suffice for metrizability, even with paracompactness and first
countability. -/
theorem determiningCover1822 : ¬ LiuTanakaParacompactFirstCountablePointCountableMetricCover := by
  intro h
  obtain ⟨hp, ht, hf, hn, c, -, hm⟩ := DeterminingCover.michael
  exact hn (h _ hp ht hf ⟨c.family, ⟨c.covers, c.determines⟩, hm, c.small⟩)

end TopologyByExample.OpenProblems.Solutions
