/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OCAZFC.Model
public import TopologyByExample.Axioms.OCAReduction
public import TopologyByExample.Axioms.Independence.OCA
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# Independence of the Open Colouring Axiom from ZFC

* `ocaIndependentOfZFC`: the full Open Colouring Axiom for separable metric spaces is independent
  of ZFC.
* `ocaMartinAleph2ConsistentWithZFC`: one model satisfies the axiom together with `MA(ℵ₁)`,
  `𝔠 = ℵ₂` and `2^{ℵ₁} = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open scoped Cardinal

namespace TopologyByExample.Forcing

open SetTheory OCAZFC

/-- **The Open Colouring Axiom is independent of ZFC.** It holds in the model of
`exists_ctm_oca_ma_aleph1`, and fails in the model of `MA(ℵ₁)` with an NSV tower. -/
def ocaIndependentOfZFC : IndependentOfZFC SetTheory.OCA where
  sentence := ocaSentence
  isSentence := isSentence_ocaSentence
  faithful := satisfies_ocaSentence_univ_iff.trans SetTheory.ocaBaire_iff_oca
  model := by
    obtain ⟨M, hOCA, -⟩ := exists_ctm_oca_ma_aleph1.{0}
    exact ⟨M, satisfies_ocaSentence.mpr hOCA⟩
  model_not := by
    obtain ⟨M, hMA, _, _, _, _, _, _, _, _, hNSV⟩ := exists_ctm_model6_nsv_ma_aleph1.{0}
    exact ⟨M, fun h ↦ ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
      (ocaIn_implies_ocaAleph1In (satisfies_ocaSentence.mp h)) hMA hNSV⟩

/-- **Joint consistency.** One countable transitive model of ZFC satisfies the Open Colouring
Axiom, `MA(ℵ₁)`, `𝔠 = ℵ₂` and `2^{ℵ₁} = 𝔠`. -/
def ocaMartinAleph2ConsistentWithZFC :
    ConsistentWithZFC (SetTheory.OCA ∧ MartinsAxiomKappa (Cardinal.aleph 1) ∧
      Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
      (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :=
  ocaIndependentOfZFC.toConsistentWithZFC.and
    (martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and
      (continuumEqAleph2IndependentOfZFC.toConsistentWithZFC.and
        powerAleph1EqContinuumIndependentOfZFC.toConsistentWithZFC
        (by
          obtain ⟨M, -, -, hc, hp, -⟩ := exists_ctm_oca_ma_aleph1.{0}
          exact ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr hc,
            satisfies_powerAleph1EqContinuumSentence_iff.mpr hp⟩))
      (by
        obtain ⟨M, -, hMA, hc, hp, -⟩ := exists_ctm_oca_ma_aleph1.{0}
        exact ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
          satisfies_continuumEqAleph2Sentence_iff.mpr hc,
          satisfies_powerAleph1EqContinuumSentence_iff.mpr hp⟩))
    (by
      obtain ⟨M, hO, hMA, hc, hp, -⟩ := exists_ctm_oca_ma_aleph1.{0}
      exact ⟨M, satisfies_ocaSentence.mpr hO, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
        satisfies_continuumEqAleph2Sentence_iff.mpr hc,
        satisfies_powerAleph1EqContinuumSentence_iff.mpr hp⟩)

end TopologyByExample.Forcing
