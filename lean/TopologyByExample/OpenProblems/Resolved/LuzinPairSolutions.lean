/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinPairSelection
public import TopologyByExample.OpenProblems.Resolved.LuzinSumSolutions

/-!
# Failures of additivity under CH

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.Miller

open SelectionAndReals

/-- TBE-OP-2608, the negative side for finite selections from γ-covers. -/
theorem not_gamma_additive (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Opit2Ch01To17.TsabanSfinGammaOmegaConsistentlyAdditive := by
  obtain ⟨A, B, hs, ha, hb⟩ := LuzinPair.exists_borel_pair hCH
  exact not_gamma_additive_of_sum hs ha.sFinite hb.sFinite

/-- TBE-OP-3438, the negative side for single selections from γ-covers. -/
theorem not_sOne_gamma_additive (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ S1GammaOmegaConsistentlyAdditive := by
  obtain ⟨A, B, hs, ha, hb⟩ := LuzinPair.exists_borel_pair hCH
  exact not_sOne_gamma_additive_of_sum hs ha.sFinite hb.sFinite

/-- TBE-OP-4289, the negative side for finite selections from Borel ω-covers. -/
theorem not_borel_additive (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ SfinBorelOmegaOmegaConsistentlyAdditive := by
  obtain ⟨A, B, hs, ha, hb⟩ := LuzinPair.exists_borel_pair hCH
  exact not_borel_additive_of_sum hs ha.sFinite hb.sFinite

end TopologyByExample.OpenProblems.Solutions.Miller
