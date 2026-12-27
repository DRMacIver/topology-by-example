/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchCounterexample
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Negative answers to TBE-OP-2261, TBE-OP-3856 and TBE-OP-3857

The paired Cantor patches supply one ZFC example for the general
question and both of the additional local hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TwinPatchSolution

open Cardinal RecentProgress3Part2

/-- Countable paracompactness does not force submetrizability. -/
theorem op2261 : ¬BuzyakovaCountablyParacompactCountableExtentGDeltaDiagonalSubmetrizable := by
  intro h
  obtain ⟨M, ht, -, -, hp, he, hg, hn⟩ := TwinPatches.counterexample
  refine hn (h M.Space ht hp (csSup_le' ?_) hg)
  rintro _ ⟨D, hc, hd, rfl⟩
  exact (countableExtent_iff.mp he D hc hd).le_aleph0

/-- The counterexample is first countable. -/
theorem op3856 :
    ¬BuzyakovaFirstCountableCountablyParacompactGDeltaDiagonalSubmetrizable := by
  intro h
  obtain ⟨M, ht, hf, -, hp, he, hg, hn⟩ := TwinPatches.counterexample
  refine hn (h M.Space ht hf hp (csSup_le' ?_) hg)
  rintro _ ⟨D, hc, hd, rfl⟩
  exact (countableExtent_iff.mp he D hc hd).le_aleph0

/-- The counterexample is locally compact. -/
theorem op3857 :
    ¬BuzyakovaLocallyCompactCountablyParacompactGDeltaDiagonalSubmetrizable := by
  intro h
  obtain ⟨M, ht, -, hl, hp, he, hg, hn⟩ := TwinPatches.counterexample
  refine hn (h M.Space ht hl hp (csSup_le' ?_) hg)
  rintro _ ⟨D, hc, hd, rfl⟩
  exact (countableExtent_iff.mp he D hc hd).le_aleph0

end TopologyByExample.OpenProblems.Resolved.TwinPatchSolution
