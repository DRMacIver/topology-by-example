/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinSumObstruction
public import TopologyByExample.OpenProblems.Resolved.MillerSolutionsBorel

/-!
# Failures of additivity from a full sumset

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.Miller

open Set SelectionPrinciples SelectionAndReals

variable {A B : Set (ℕ → ℤ)}
    (hsum : ∀ z : ℕ → ℤ, ∃ x ∈ A, ∃ y ∈ B, x + y = z)
    (hA : SFinite (borelOmegaCovers A) (borelOmegaCovers A))
    (hB : SFinite (borelOmegaCovers B) (borelOmegaCovers B))

include hsum hA hB

/-- TBE-OP-2608 fails in the presence of two sets with finite Borel
ω-selection whose sum is the entire group of integer sequences. -/
theorem not_gamma_additive_of_sum :
    ¬ Opit2Ch01To17.TsabanSfinGammaOmegaConsistentlyAdditive := by
  obtain ⟨X, Y, hx, hy, hbad⟩ := LuzinSum.obstruction hsum hA hB
  intro h
  exact hbad (selectionSfin_iff_sFinite.mp (h X Y
    (selectionSfin_iff_sFinite.mpr hx.gamma_omega_of_borelOmega)
    (selectionSfin_iff_sFinite.mpr hy.gamma_omega_of_borelOmega)))

/-- TBE-OP-3438, the corresponding obstruction for a single choice from
each γ-cover. -/
theorem not_sOne_gamma_additive_of_sum : ¬ S1GammaOmegaConsistentlyAdditive := by
  obtain ⟨X, Y, hx, hy, hbad⟩ := LuzinSum.obstruction hsum hA hB
  intro h
  have hu : SOne (gammaCovers ↥(X ∪ Y)) (omegaCovers ↥(X ∪ Y)) :=
    h X Y hx.sOne_gamma_omega_of_borelOmega hy.sOne_gamma_omega_of_borelOmega
  exact hbad hu.sFinite

/-- The same pair also contradicts the additivity assertion in TBE-OP-4289. -/
theorem not_borel_additive_of_sum : ¬ SfinBorelOmegaOmegaConsistentlyAdditive := by
  obtain ⟨X, Y, hx, hy, hbad⟩ := LuzinSum.obstruction hsum hA hB
  have hs (Z : Set ℝ) :
      SelectionSfin (Opit2Ch01To17.borelOmegaCovers Z) (Opit2Ch01To17.borelOmegaCovers Z) ↔
        SFinite (borelOmegaCovers Z) (borelOmegaCovers Z) := by
    rw [covers_eq, selectionSfin_iff_sFinite]
  intro h
  exact hbad ((hs (X ∪ Y)).mp (h X Y ((hs X).mpr hx) ((hs Y).mpr hy))).gamma_omega_of_borelOmega

end TopologyByExample.OpenProblems.Solutions.Miller
