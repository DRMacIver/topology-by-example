/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchCounterexample
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Negative answers to TBE-OP-1842 and TBE-OP-2262

The same labelled patch example has countable extent both in the
space and in its square.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.FibrePatchSolution

open Cardinal RecentProgress3Part2 FibrePatches

/-- Countable extent of the square does not suffice. -/
theorem op1842 : ¬BuzyakovaRegularGDeltaDiagonalSquareCountableExtentSubmetrizable := by
  intro h
  obtain ⟨ht, _, _, _, _, he, hg, hn⟩ := counterexample
  refine hn (h upperSample.Space ht hg (csSup_le' ?_))
  rintro _ ⟨D, hc, hd, rfl⟩
  exact (countableExtent_iff.mp he D hc hd).le_aleph0

/-- Countable extent of the space does not suffice either. -/
theorem op2262 : ¬BuzyakovaRegularGDeltaDiagonalCountableExtentSubmetrizable := by
  intro h
  obtain ⟨ht, _, _, _, he, _, hg, hn⟩ := counterexample
  refine hn (h upperSample.Space ht hg (csSup_le' ?_))
  rintro _ ⟨D, hc, hd, rfl⟩
  exact (countableExtent_iff.mp he D hc hd).le_aleph0

end TopologyByExample.OpenProblems.Resolved.FibrePatchSolution
