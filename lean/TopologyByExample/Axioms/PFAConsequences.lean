/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.NSVTower
public import TopologyByExample.Axioms.Independence.PFA
public import TopologyByExample.Axioms.OCAReduction
public import TopologyByExample.Forcing.Bridge.Transfer
public import TopologyByExample.Forcing.Examples.PFAImpliesOCA

/-!
# Lean-level consequences of the Proper Forcing Axiom

The forcing library proves implications such as `PFAIn M → OCAAleph1In M` inside every countable
transitive model `M`. By the transfer theorem `satisfies_univ_imp_of_forall_ctm` (a sentence
satisfied by every countable transitive model of ZFC holds in the universe if its hypothesis
does), each becomes an implication between Lean-level statements, through the faithfulness
lemmas that identify the internal axioms evaluated in `Set.univ : Set ZFSet.{0}` with the
Lean-level ones.

## Main results

* `SetTheory.ocaAleph1_of_pfa`: `PFA → OCAAleph1`.
* `SetTheory.not_existsNSVTower_of_pfa`: `PFA → ¬ ExistsNSVTower`.
* `SetTheory.ocaBaire_of_pfa`, `SetTheory.oca_of_pfa`: Todorčević's theorem `PFA → OCA`, for
  subsets of Baire space and for separable metric spaces.
* `Forcing.ocaConsistentRelativeToSupercompact`: `OCA` is consistent relative to a supercompact
  cardinal.
* `Forcing.pfaTowerAleph2ConsistentRelativeToSupercompact`: so is `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SetTheory

open TopologyByExample.Forcing

/-- The Proper Forcing Axiom implies `OCA(ℵ₁)`. -/
theorem ocaAleph1_of_pfa (h : PFA) : OCAAleph1 :=
  satisfies_ocaAleph1Sentence_univ_iff.mp <|
    satisfies_univ_imp_of_forall_ctm (φ := pfaSentence) (ψ := ocaAleph1Sentence)
      isSentence_pfaSentence isSentence_ocaAleph1Sentence
      (fun M hM => satisfies_ocaAleph1Sentence.mpr
        (pfaIn_implies_ocaAleph1In M (satisfies_pfaSentence.mp hM)))
      (satisfies_pfaSentence_univ_iff.mpr h)

/-- The Proper Forcing Axiom implies that there is no NSV tower. -/
theorem not_existsNSVTower_of_pfa (h : PFA) : ¬ OrdinalCombinatorics.ExistsNSVTower := by
  intro hT
  have key := satisfies_univ_imp_of_forall_ctm (φ := pfaSentence)
    (ψ := ZFFormula.not existsNSVTowerSentence) isSentence_pfaSentence
    (show (ZFFormula.not existsNSVTowerSentence).IsSentence from
      isSentence_existsNSVTowerSentence)
    (fun M hM hT => pfaIn_implies_not_existsNSVTowerIn M (satisfies_pfaSentence.mp hM)
      (satisfies_existsNSVTowerSentence.mp hT))
    (satisfies_pfaSentence_univ_iff.mpr h)
  exact key (satisfies_existsNSVTowerSentence_univ_iff.mpr hT)

/-- **Todorčević's theorem**: the Proper Forcing Axiom implies the Open Coloring Axiom for
subsets of Baire space. -/
theorem ocaBaire_of_pfa (h : PFA) : OCABaire :=
  satisfies_ocaSentence_univ_iff.mp <|
    satisfies_univ_imp_of_forall_ctm (φ := pfaSentence) (ψ := ocaSentence)
      isSentence_pfaSentence isSentence_ocaSentence
      (fun M hM => satisfies_ocaSentence.mpr
        (pfaIn_implies_ocaIn M (satisfies_pfaSentence.mp hM)))
      (satisfies_pfaSentence_univ_iff.mpr h)

/-- **Todorčević's theorem**: the Proper Forcing Axiom implies the Open Coloring Axiom. -/
theorem oca_of_pfa (h : PFA) : OCA :=
  oca_of_ocaBaire (ocaBaire_of_pfa h)

end TopologyByExample.SetTheory

namespace TopologyByExample.Forcing

open scoped Cardinal

/-- **Relative consistency of `OCA` from a supercompact cardinal**: `ocaSentence`, which in
`ZFSet.{0}` says `SetTheory.OCA`, holds in Model 12, where `PFA` holds. -/
def ocaConsistentRelativeToSupercompact : ConsistentRelativeToSupercompact SetTheory.OCA where
  sentence := ocaSentence
  isSentence := isSentence_ocaSentence
  faithful := satisfies_ocaSentence_univ_iff.trans SetTheory.ocaBaire_iff_oca
  model := fun M _ hSC =>
    let ⟨M₁₂, hPFA, _⟩ := exists_ctm_model12_pfa_of_supercompact M hSC
    haveI : TransitiveModel M₁₂.carrier := M₁₂.model
    ⟨M₁₂, satisfies_ocaSentence.mpr (pfaIn_implies_ocaIn M₁₂ hPFA)⟩

/-- **Relative consistency of `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂` from a supercompact cardinal**: the three
hold together in Model 12. -/
def pfaTowerAleph2ConsistentRelativeToSupercompact : ConsistentRelativeToSupercompact
    (SetTheory.PFA ∧ towerNumber = 𝔠 ∧ 𝔠 = Cardinal.aleph 2) where
  sentence := .and pfaSentence (.and towerNumberEqContinuumSentence continuumEqAleph2Sentence)
  isSentence := by
    change max _ (max _ _) = 0
    rw [isSentence_pfaSentence, isSentence_towerNumberEqContinuumSentence,
      isSentence_continuumEqAleph2Sentence]
    rfl
  faithful := and_congr satisfies_pfaSentence_univ_iff
    (and_congr satisfies_towerNumberEqContinuumSentence_univ_iff
      satisfies_continuumEqAleph2Sentence_univ_iff)
  model := by
    intro M κ hκ
    obtain ⟨N, _, hp, _, _, hc, _, _, _, _, _, _, _, ht, _⟩ :=
      exists_ctm_model12_pfa_of_supercompact M hκ
    have : TransitiveModel N.carrier := N.model
    exact ⟨N, hp, satisfies_towerNumberEqContinuumSentence_iff.mpr ht,
      satisfies_continuumEqAleph2Sentence_iff.mpr hc⟩

end TopologyByExample.Forcing
