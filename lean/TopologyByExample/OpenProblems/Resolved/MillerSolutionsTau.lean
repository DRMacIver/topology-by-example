/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MillerConsequencesTau
public import TopologyByExample.OpenProblems.Resolved.MillerSolutionsBorel
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# Finite selection from τ-covers to ω-covers

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.Miller

open SelectionPrinciples CoverGames

/-- Under Menger productivity finite selections from γ-covers to ω-covers
give finite selections from τ-covers to ω-covers. -/
theorem tau_of_productive (hp : MengerProductive) :
    SpmAndArxivSurveys.SpmSfinTauOmegaImpliesSfinGammaOmega := by
  intro X h U hu
  have hw := hp.omega_of_gammaOmega (selectionSfin_iff_sFinite.mp h)
  exact selectionSfin_omega_iff_wins.mpr hw U fun n ↦ tauCovers_subset_omegaCovers (hu n)

/-- TBE-OP-3032, the positive consistency direction. -/
theorem tau_of_miller (h : MillerPrinciples) :
    SpmAndArxivSurveys.SpmSfinTauOmegaImpliesSfinGammaOmega :=
  tau_of_productive (mengerProductive_of_miller h)

end TopologyByExample.OpenProblems.Solutions.Miller
