/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Collapse.ToAlephOne
public import TopologyByExample.Forcing.CountablyClosed.LargePower
public import TopologyByExample.Forcing.Iteration.CS.ExtendGeneric
public import TopologyByExample.Forcing.LargeCardinals.Laver.Diamond
public import TopologyByExample.Forcing.LargeCardinals.StageClosure
public import TopologyByExample.Forcing.LargeCardinals.UltrapowerSets
public import TopologyByExample.Forcing.LargeCardinals.UltrapowerSubsets
public import TopologyByExample.Forcing.MartinAxiom.Formulas
public import TopologyByExample.Forcing.MartinAxiom.Models
public import TopologyByExample.Forcing.MartinAxiom.Sentences
public import TopologyByExample.Forcing.NSVTower.Sentence
public import TopologyByExample.Forcing.Names.MixTwo
public import TopologyByExample.Forcing.Names.PairFormula
public import TopologyByExample.Forcing.ProperForcingAxiom.Collapses
public import TopologyByExample.Forcing.ProperForcingAxiom.GoodStages
public import TopologyByExample.Forcing.ProperForcingAxiom.Graph
public import TopologyByExample.Forcing.ProperForcingAxiom.Holds
public import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
public import TopologyByExample.Forcing.ProperForcingAxiom.Lift
public import TopologyByExample.Forcing.ProperForcingAxiom.MixNames
public import TopologyByExample.Forcing.ProperForcingAxiom.OpenColouring
public import TopologyByExample.Forcing.ProperForcingAxiom.Powers
public import TopologyByExample.Forcing.ProperForcingAxiom.Reflection
public import TopologyByExample.Forcing.ProperForcingAxiom.Size
public import TopologyByExample.Forcing.ProperForcingAxiom.StageFormulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Stages
public import TopologyByExample.Forcing.ProperForcingAxiom.Ultrapower
public import TopologyByExample.Forcing.ProperForcingAxiom.UltrapowerProper
public import TopologyByExample.Forcing.Sentences.Cardinals
public import TopologyByExample.Forcing.Sentences.Reals

/-!
# Consistency of the proper forcing axiom

From a countable transitive model of ZFC with a supercompact cardinal we get a countable transitive
model of the proper forcing axiom, in which the values of several other principles are computed. So
if there is a countable transitive model of ZFC with a supercompact cardinal, then ZFC does not
refute the proper forcing axiom, nor its conjunction with these values.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Let `M` be a countable transitive model of ZFC with a supercompact cardinal `κ`. Then there is a
countable transitive model of `PFA`, `MA(ℵ₁)` and `OCA(ℵ₁)` in which `𝔱 = 𝔠 = 2^ℵ₁ = ℵ₂`, the
bounding number is not `ℵ₁`, there is no binary Souslin tree and no NSV tower, and `♣*` fails
(Baumgartner 1984). If `2^κ = κ⁺` in `M`, then also `2^𝔠 < ℵ_ω` in this model. -/
theorem exists_ctm_pfa_of_supercompact (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) :
    ∃ M₁₂ : CTM.{u},
      PFAIn M₁₂.carrier ∧
      Satisfies M₁₂.carrier pfaSentence ∧
      MartinAxiomAleph1In M₁₂.carrier ∧
      OCAAleph1In M₁₂.carrier ∧
      ContinuumEqAleph2In M₁₂.carrier ∧
      PowerAleph1EqContinuumIn M₁₂.carrier ∧
      ¬ CHIn M₁₂.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₁₂.carrier ∧
      ¬ ExistsNSVTowerIn M₁₂.carrier ∧
      ¬ ClubGuessingStarIn M₁₂.carrier ∧
      ¬ BoundingNumberEqAleph1In M₁₂.carrier ∧
      ¬ TowerNumberEqAleph1In M₁₂.carrier ∧
      TowerNumberEqContinuumIn M₁₂.carrier ∧
      (HasInjectionIn M.carrier (TransitiveModel.powersetIn M.carrier κ)
        (cardSuccIn M.carrier κ) → ¬ PowerContinuumGeAlephOmegaIn M₁₂.carrier) := by
  have : TransitiveModel M.carrier := M.model
  obtain ⟨f, _, hfLaver⟩ := exists_laverFunction_of_supercompact (M := M.carrier) hSC
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1
  obtain ⟨G_κ, hG_κ, _⟩ := exists_generic M Pκ Pκ.one_mem_P
  let M₁₂ := M.extend Pκ hG_κ
  have : TransitiveModel M₁₂.carrier := M₁₂.model
  have hPFA : PFAIn M₁₂.carrier := pfaIter_satisfies_PFAIn M hSC hfLaver hG_κ
  have hPFASat : Satisfies M₁₂.carrier pfaSentence := satisfies_pfaSentence.mpr hPFA
  have hMA : MartinAxiomAleph1In M₁₂.carrier := pfaIn_implies_martinAxiomAleph1In hPFA
  have hOCA : OCAAleph1In M₁₂.carrier := pfaIn_implies_ocaAleph1In M₁₂ hPFA
  obtain ⟨hC2, hPow1⟩ := pfaIter_continuum_and_powerAleph1 M hSC hfLaver hG_κ
  have hNotCH : ¬ CHIn M₁₂.carrier := fun h => chIn_implies_not_martinAxiomAleph1In h hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn M₁₂.carrier :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotNSV : ¬ ExistsNSVTowerIn M₁₂.carrier := pfaIn_implies_not_existsNSVTowerIn M₁₂ hPFA
  have hNotClub : ¬ ClubGuessingStarIn M₁₂.carrier :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotB1 : ¬ BoundingNumberEqAleph1In M₁₂.carrier :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In M₁₂.carrier :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hTC : TowerNumberEqContinuumIn M₁₂.carrier :=
    towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 hNotT1 hC2.2
  have hNotPowC :
      HasInjectionIn M.carrier (TransitiveModel.powersetIn M.carrier κ)
        (cardSuccIn M.carrier κ) → ¬ PowerContinuumGeAlephOmegaIn M₁₂.carrier :=
    fun hGCHκ => pfaIter_not_powerContinuumGeAlephOmega M hSC hfLaver hG_κ hGCHκ
  exact ⟨M₁₂, hPFA, hPFASat, hMA, hOCA, hC2, hPow1, hNotCH, hNotST, hNotNSV, hNotClub,
    hNotB1, hNotT1, hTC, hNotPowC⟩

/-- If `κ` is supercompact in `M` and `2^κ = κ⁺` holds in `M`, then there is a countable transitive
model of `PFA` with all the properties in `exists_ctm_pfa_of_supercompact` and with
`2^𝔠 < ℵ_ω`. -/
theorem exists_ctm_pfa_of_supercompact_gchAtKappa (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hGCHκ : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier κ) (cardSuccIn M.carrier κ)) :
    ∃ M₁₂ : CTM.{u},
      PFAIn M₁₂.carrier ∧
      Satisfies M₁₂.carrier pfaSentence ∧
      MartinAxiomAleph1In M₁₂.carrier ∧
      OCAAleph1In M₁₂.carrier ∧
      ContinuumEqAleph2In M₁₂.carrier ∧
      PowerAleph1EqContinuumIn M₁₂.carrier ∧
      ¬ CHIn M₁₂.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₁₂.carrier ∧
      ¬ ExistsNSVTowerIn M₁₂.carrier ∧
      ¬ ClubGuessingStarIn M₁₂.carrier ∧
      ¬ BoundingNumberEqAleph1In M₁₂.carrier ∧
      ¬ TowerNumberEqAleph1In M₁₂.carrier ∧
      TowerNumberEqContinuumIn M₁₂.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M₁₂.carrier := by
  obtain ⟨M₁₂, hPFA, hSat, hMA, hOCA, hC2, hPow1, hNotCH, hNotST, hNotNSV, hNotClub,
    hNotB1, hNotT1, hTC, hNotPowC⟩ := exists_ctm_pfa_of_supercompact M hSC
  exact ⟨M₁₂, hPFA, hSat, hMA, hOCA, hC2, hPow1, hNotCH, hNotST, hNotNSV, hNotClub,
    hNotB1, hNotT1, hTC, hNotPowC hGCHκ⟩

/-- Closed first-order sentence which is the conjunction of `PFA`, `MA(ℵ₁)`, `OCA(ℵ₁)`, `𝔠 = ℵ₂`,
`2^{ℵ₁} = 𝔠`, `¬ CH`, no binary Souslin tree, no NSV tower, `¬ ♣*`, `𝔟 > ℵ₁`, `𝔱 > ℵ₁`, and
`𝔱 = 𝔠`. -/
def pfaProfileSentence : ZFFormula :=
  .and pfaSentence
    (.and martinAxiomAleph1Sentence
      (.and ocaAleph1Sentence
        (.and continuumEqAleph2Sentence
          (.and powerAleph1EqContinuumSentence
            (.and (.not chSentence)
              (.and (.not existsBinarySouslinTreeSentence)
                (.and (.not existsNSVTowerSentence)
                  (.and (.not clubGuessingStarSentence)
                    (.and (.not boundingNumberEqAleph1Sentence)
                      (.and (.not towerNumberEqAleph1Sentence)
                        towerNumberEqContinuumSentence))))))))))

theorem isSentence_pfaProfileSentence : pfaProfileSentence.IsSentence := by
  unfold pfaProfileSentence ZFFormula.IsSentence
  simp only [ZFFormula.freeBound,
    show pfaSentence.freeBound = 0 from isSentence_pfaSentence,
    show martinAxiomAleph1Sentence.freeBound = 0 from isSentence_martinAxiomAleph1Sentence,
    show ocaAleph1Sentence.freeBound = 0 from isSentence_ocaAleph1Sentence,
    show continuumEqAleph2Sentence.freeBound = 0 from isSentence_continuumEqAleph2Sentence,
    show powerAleph1EqContinuumSentence.freeBound = 0 from
      isSentence_powerAleph1EqContinuumSentence,
    show chSentence.freeBound = 0 from isSentence_chSentence,
    show existsBinarySouslinTreeSentence.freeBound = 0 from
      isSentence_existsBinarySouslinTreeSentence,
    show existsNSVTowerSentence.freeBound = 0 from isSentence_existsNSVTowerSentence,
    show clubGuessingStarSentence.freeBound = 0 from isSentence_clubGuessingStarSentence,
    show boundingNumberEqAleph1Sentence.freeBound = 0 from
      isSentence_boundingNumberEqAleph1Sentence,
    show towerNumberEqAleph1Sentence.freeBound = 0 from isSentence_towerNumberEqAleph1Sentence,
    show towerNumberEqContinuumSentence.freeBound = 0 from
      isSentence_towerNumberEqContinuumSentence,
    max_self]

/-- If there is a countable transitive model of `ZFC + "there exists a supercompact cardinal"`,
then `ZFC` does not refute `PFA` (`¬ Provable zfcTheory (.not pfaSentence)`). -/
theorem not_provable_zfc_not_pfa_of_supercompact
    (hSC : ∃ M : CTM.{0}, Satisfies M.carrier existsSupercompactSentence) :
    ¬ Provable zfcTheory (.not pfaSentence) := by
  obtain ⟨M, hSat⟩ := hSC
  have : TransitiveModel M.carrier := M.model
  obtain ⟨κ, _, hκSC⟩ := satisfies_existsSupercompactSentence.mp hSat
  obtain ⟨M₁₂, _, hPFASat, _⟩ := exists_ctm_pfa_of_supercompact M hκSC
  exact not_provable_zfc_not_of_ctm ⟨M₁₂, hPFASat⟩

/-- If there is a countable transitive model of `ZFC + "there exists a supercompact cardinal"`,
then `ZFC` does not refute `pfaProfileSentence` (`PFA ∧ MA(ℵ₁) ∧ OCA(ℵ₁) ∧ 𝔠 = ℵ₂ ∧ 2^{ℵ₁} = 𝔠 ∧ ¬
CH ∧ ¬ Souslin ∧ ¬ ExistsNSVTower ∧ ¬ ♣* ∧ 𝔟 > ℵ₁ ∧ 𝔱 > ℵ₁ ∧ 𝔱 = 𝔠`). -/
theorem not_provable_zfc_not_pfa_profile_of_supercompact
    (hSC : ∃ M : CTM.{0}, Satisfies M.carrier existsSupercompactSentence) :
    ¬ Provable zfcTheory (.not pfaProfileSentence) := by
  obtain ⟨M, hSat⟩ := hSC
  have : TransitiveModel M.carrier := M.model
  obtain ⟨κ, _, hκSC⟩ := satisfies_existsSupercompactSentence.mp hSat
  obtain ⟨M₁₂, _, hPFASat, hMA, hOCA, hC2, hPow1, hNotCH, hNotST, hNotNSV, hNotClub,
    hNotB1, hNotT1, hTC, _⟩ := exists_ctm_pfa_of_supercompact M hκSC
  have : TransitiveModel M₁₂.carrier := M₁₂.model
  refine not_provable_zfc_not_of_ctm ⟨M₁₂, ?_⟩
  simp only [pfaProfileSentence, Satisfies, realize_and, realize_not]
  exact ⟨hPFASat,
    satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
    satisfies_ocaAleph1Sentence.mpr hOCA,
    satisfies_continuumEqAleph2Sentence_iff.mpr hC2,
    satisfies_powerAleph1EqContinuumSentence_iff.mpr hPow1,
    fun h => hNotCH (satisfies_chSentence_iff.mp h),
    fun h => hNotST (satisfies_existsBinarySouslinTreeSentence_iff.mp h),
    fun h => hNotNSV (satisfies_existsNSVTowerSentence.mp h),
    fun h => hNotClub (satisfies_clubGuessingStarSentence_iff.mp h),
    fun h => hNotB1 (satisfies_boundingNumberEqAleph1Sentence_iff.mp h),
    fun h => hNotT1 (satisfies_towerNumberEqAleph1Sentence_iff.mp h),
    satisfies_towerNumberEqContinuumSentence_iff.mpr hTC⟩

end

end TopologyByExample.Forcing
