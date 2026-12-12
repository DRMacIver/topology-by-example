/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0067.Layers
public import TopologyByExample.OpenProblems.Solutions.TbeOp0067.Walk

/-!
# A separable Dowker space

Under CH we adapt the ordinal trace construction of Carvalho and Rodrigues
(arXiv:2612.09821v1, §§3–4). For a larger continuum we use the closed core of
their walk space (§6) via Lucas Wiman's formalization in `DowkerAlephTwo`.
In each case we bound the size of a family of clopen separators by the continuum.
This lets us adjoin a countable dense set of isolated points while preserving
normality and keeping the Dowker subspace closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.SeparableDowker

/-- There exists a separable normal T₁ space that is not countably paracompact. -/
theorem proved : OpenProblems.SetTheoreticFlagship.SeparableDowkerSpaceZfc := by
  rcases lt_or_eq_of_le aleph_one_le_continuum.{0} with h | h
  · apply of_aleph_two_le
    simpa only [succ_aleph, one_add_one_eq_two] using Order.succ_le_of_lt h
  · exact Trace.of_ch h.symm

end TopologyByExample.SeparableDowker
