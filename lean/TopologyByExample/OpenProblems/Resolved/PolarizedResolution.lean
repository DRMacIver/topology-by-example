/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Theorems.PolarizedInterval

/-!
# The polarized partition relation does not imply single selections

The unit interval is a counterexample to the proposed equivalence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.Polarized

open CoverGames PolarizedCovers

/-- TBE-OP-3033, the equivalence in Problem 14.2 of Tsaban's survey,
fails for the unit interval. -/
theorem not_equiv : ¬ SpmAndArxivSurveys.TsabanRamseyOmegaPartitionEquivS1OmegaOmega := by
  intro h
  apply interval.2
  apply of_sOne_omega
  apply (h (Icc (0 : ℝ) 1)).mpr
  intro k hk U hu V hv c
  obtain ⟨A, B, a, b, hA, ha, hB, hb, hc⟩ :=
    interval.1 k hk U (legal_iff.mpr hu) V (legal_iff.mpr hv) c
  exact ⟨A, B, a, b, hA, legal_iff.mp ha, hB, legal_iff.mp hb, hc⟩

end TopologyByExample.OpenProblems.Resolved.Polarized
