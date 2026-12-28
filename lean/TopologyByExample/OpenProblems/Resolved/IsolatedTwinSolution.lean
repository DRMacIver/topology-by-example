/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinCounterexample
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# A negative answer to TBE-OP-1407

The space of countable extent is locally compact and ultranormal.
The clopen set of ordered twin pairs witnesses the failure of
countable extent in its square.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.IsolatedTwinSolution

open Cardinal RecentProgress3Part2 IsolatedTwins

/-- Countable extent and a zero-set diagonal do not imply submetrizability. -/
theorem op1407 : ¬BuzyakovaZeroSetDiagonalCountableExtentSubmetrizable := by
  intro h
  obtain ⟨ht, _, _, _, _, he, hz, hn⟩ := counterexample
  refine hn (h allBefore.Space ht hz (csSup_le' ?_))
  rintro _ ⟨D, hc, hd, rfl⟩
  exact (countableExtent_iff.mp he D hc hd).le_aleph0

end TopologyByExample.OpenProblems.Resolved.IsolatedTwinSolution
