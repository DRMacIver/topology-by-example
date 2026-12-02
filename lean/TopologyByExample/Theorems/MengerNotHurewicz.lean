/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EqualCardinalExample
public import TopologyByExample.Theorems.StrictCardinalExample
public import TopologyByExample.Theorems.SelectionTransfers
public import TopologyByExample.Theorems.ScaleRealExamples

/-!
# A ZFC Menger but non-Hurewicz real set of exact size d

The two proved cardinal cases give an actual Cantor subspace with single
gamma-to-open selection and an obstruction to Hurewicz selection. The
canonical real Cantor embedding transfers both conclusions and preserves
the exact cardinality d. No equality between cardinal characteristics is
assumed in the final real-space theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- ZFC supplies a Cantor subset of size d with S1(Gamma,O) but without Hurewicz selection. -/
theorem exists_cantor_menger_not_hurewicz_cardinal_d :
    ∃ A : Set (ℕ → Bool), #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A := by
  rcases boundingNumber_le_dominatingNumber.eq_or_lt with hbd | hbd
  · exact exists_cantor_menger_not_hurewicz_of_bounding_eq_dominating hbd
  · exact exists_cantor_menger_not_hurewicz_of_bounding_lt_dominating hbd

/-- An actual real subset of size d is Menger, even S1(Gamma,O), but not Hurewicz. -/
theorem exists_real_menger_not_hurewicz_cardinal_d :
    ∃ A : Set ℝ, #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧
        ¬Hurewicz A ∧ ¬SigmaCompactSpace A := by
  obtain ⟨A, hAc, hS, _, hH⟩ := exists_cantor_menger_not_hurewicz_cardinal_d
  let E := isEmbedding_cantorReal.homeomorphImage A
  let : ZeroDimensionalSpace A :=
    zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing
  have hR := sOne_gamma_open_of_continuous_surjective E E.continuous E.surjective hS
  have hn : ¬Hurewicz (cantorReal '' A) := by
    intro h
    exact hH (hurewicz_of_continuous_surjective E.symm E.symm.continuous E.symm.surjective h)
  refine ⟨cantorReal '' A, (mk_image_eq isEmbedding_cantorReal.injective).trans hAc,
    hR, menger_of_sOne_gamma_open hR, hn, ?_⟩
  intro h
  exact hn hurewicz_of_sigmaCompact

end TopologyByExample.ScaleSets
