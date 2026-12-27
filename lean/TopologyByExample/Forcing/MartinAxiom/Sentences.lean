/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Formulas
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.Models
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Forcing.Sentences.BlocksReals

/-!
# Independence of Martin's axiom

Closed sentences for `𝔰 = ℵ₁`, `𝔭 = 𝔠` and the two forms of Martin's axiom. Each of them is
independent of ZFC.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula TransitiveModel

attribute [local congr] and_congr_right

/-! ### The sentences -/

/-- Closed first-order sentence for `𝔰 = ℵ₁`. -/
def splittingNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 2 0)
        (.ex (.and (ball 0 (isInfSubOmegaF 4 0))
          (.and (hasInjectionF 0 2)
            (ball 1 ((isInfSubOmegaF 4 0).imp (bex 1 (splitsF 5 0 1))))))))))))

theorem isSentence_splittingNumberEqAleph1Sentence :
    splittingNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_splittingNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M splittingNumberEqAleph1Sentence ↔ SplittingNumberEqAleph1In M := by
  have hP := powersetIn_mem (M := M) omega_mem
  rw [Satisfies, splittingNumberEqAleph1Sentence, realize_ex_isOmega, realize_ex_isCardSuccF rfl,
    realize_ex_isPowersetF omega_mem]
  refine exists_congr fun 𝒮 ↦ and_congr_right fun h𝒮 ↦ ?_
  have hS (S) (hS : S ∈ 𝒮) := trans h𝒮 hS
  have hA (A : ZFSet.{u}) (hA : A ∈ powersetIn M ZFSet.omega) := (mem_powersetIn omega_mem).mp hA
  simp +contextual -implicitDefEqProofs [realize_ball_of_transitive trans, realize_bex_of_transitive
    trans, realize_hasInjectionF trans, realize_isInfSubOmegaF, realize_splitsF, h𝒮, hS, hA, hP,
    aleph1In_mem]

/-- Closed first-order sentence for `𝔭 = 𝔠`. -/
def pseudoIntersectionNumberEqContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all ((ZFFormula.and (isOrdinal 0) (.not (hasInjectionF 1 0))).imp
        (all ((ZFFormula.and (hasInjectionF 0 1) (hasSFIPF 3 2 0)).imp
          (bex 2 (.and (isInfSubOmegaF 4 0) (ball 1 (almostSubsetF 5 1 0)))))))))))

theorem isSentence_pseudoIntersectionNumberEqContinuumSentence :
    pseudoIntersectionNumberEqContinuumSentence.IsSentence := rfl

theorem satisfies_pseudoIntersectionNumberEqContinuumSentence_iff
    {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M pseudoIntersectionNumberEqContinuumSentence ↔
      PseudoIntersectionNumberEqContinuumIn M := by
  have hP := powersetIn_mem (M := M) omega_mem
  have hA (A : ZFSet.{u}) (hA : A ∈ powersetIn M ZFSet.omega) := (mem_powersetIn omega_mem).mp hA
  rw [Satisfies, pseudoIntersectionNumberEqContinuumSentence, realize_ex_isOmega,
    realize_ex_isPowersetF omega_mem]
  simp +contextual -implicitDefEqProofs [realize_ball_of_transitive trans, realize_bex_of_transitive
    trans, realize_hasInjectionF trans, realize_isInfSubOmegaF, realize_isOrdinal trans,
    realize_hasSFIPF, realize_almostSubsetF, hP, hA, PseudoIntersectionNumberEqContinuumIn]

/-- Closed first-order sentence for `MA(σ-centred)`. -/
def martinAxiomSigmaCentredSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (isSigmaCentredF 4 2 1)).imp
          (all ((ZFFormula.and (.not (hasInjectionF 4 0)) (ball 0 (isDenseF 4 3 0))).imp
            (.ex (.and (isFilterF 4 3 2 0) (ball 1 (bex 1 (.mem 0 1))))))))))))))

theorem isSentence_martinAxiomSigmaCentredSentence :
    martinAxiomSigmaCentredSentence.IsSentence := rfl

theorem satisfies_martinAxiomSigmaCentredSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M martinAxiomSigmaCentredSentence ↔ MartinAxiomSigmaCentredIn M := by
  rw [Satisfies, martinAxiomSigmaCentredSentence, realize_ex_isOmega,
    realize_ex_isPowersetF omega_mem, realize_all_isForcingPosetF]
  refine forall_congr' fun Q ↦ imp_congr (realize_isSigmaCentredF rfl Q.P_mem Q.le_mem) ?_
  rw [realize_all_isDenseF_imp_isFilterF Q rfl rfl rfl]
  exact forall₂_congr fun 𝒟 h𝒟 ↦ imp_congr_left (not_congr
    (realize_hasInjectionF trans (powersetIn_mem omega_mem) h𝒟))

/-- Closed first-order sentence for `MA(ℵ₁)` (`MartinAxiomAleph1In`). -/
def martinAxiomAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (all (all (all
        ((ZFFormula.and (isForcingPosetF 2 1 0) (.and (isCCCF 4 2 1) (hasInjectionF 2 3))).imp
          (all ((ZFFormula.and (hasInjectionF 0 4) (ball 0 (isDenseF 4 3 0))).imp
            (.ex (.and (isFilterF 4 3 2 0) (ball 1 (bex 1 (.mem 0 1))))))))))))))

theorem isSentence_martinAxiomAleph1Sentence :
    martinAxiomAleph1Sentence.IsSentence := rfl

theorem satisfies_martinAxiomAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M martinAxiomAleph1Sentence ↔ MartinAxiomAleph1In M := by
  rw [Satisfies, martinAxiomAleph1Sentence, realize_ex_isOmega, realize_ex_isCardSuccF rfl,
    realize_all_isForcingPosetF]
  refine forall_congr' fun Q ↦ ?_
  rw [realize_and, realize_all_isDenseF_imp_isFilterF Q rfl rfl rfl, and_imp]
  exact imp_congr (realize_isCCCF rfl Q.P_mem Q.le_mem) (imp_congr
    (realize_hasInjectionF trans Q.P_mem aleph1In_mem) (forall₂_congr fun 𝒟 h𝒟 ↦
      imp_congr_left (realize_hasInjectionF trans h𝒟 aleph1In_mem)))

/-! ### Independence of ZFC -/

theorem not_provable_zfc_splittingNumberEqAleph1 :
    ¬ Provable zfcTheory splittingNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h, _⟩ := exists_ctm_martin_centredMartin.{0}
    ⟨M, fun hsat => h (satisfies_splittingNumberEqAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_splittingNumberEqAleph1 :
    ¬ Provable zfcTheory (.not splittingNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h, _⟩ := exists_ctm_ch_centredMartin.{0}
    ⟨M, satisfies_splittingNumberEqAleph1Sentence_iff.mpr h⟩

/-- `𝔰 = ℵ₁` is independent of `ZFC`. -/
theorem splittingNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory splittingNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not splittingNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_splittingNumberEqAleph1, not_provable_zfc_not_splittingNumberEqAleph1⟩

theorem not_provable_zfc_pseudoIntersectionNumberEqContinuum :
    ¬ Provable zfcTheory pseudoIntersectionNumberEqContinuumSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, h, _⟩ := exists_ctm_cohen_centredMartin.{0}
    ⟨M, fun hsat => h (satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_pseudoIntersectionNumberEqContinuum :
    ¬ Provable zfcTheory (.not pseudoIntersectionNumberEqContinuumSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, h, _⟩ := exists_ctm_ch_centredMartin.{0}
    ⟨M, satisfies_pseudoIntersectionNumberEqContinuumSentence_iff.mpr h⟩

/-- `𝔭 = 𝔠` is independent of `ZFC`. -/
theorem pseudoIntersectionNumberEqContinuum_independent_of_zfc :
    ¬ Provable zfcTheory pseudoIntersectionNumberEqContinuumSentence ∧
    ¬ Provable zfcTheory (.not pseudoIntersectionNumberEqContinuumSentence) :=
  ⟨not_provable_zfc_pseudoIntersectionNumberEqContinuum,
   not_provable_zfc_not_pseudoIntersectionNumberEqContinuum⟩

theorem not_provable_zfc_martinAxiomSigmaCentred :
    ¬ Provable zfcTheory martinAxiomSigmaCentredSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, h, _⟩ := exists_ctm_cohen_centredMartin.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomSigmaCentredSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_martinAxiomSigmaCentred :
    ¬ Provable zfcTheory (.not martinAxiomSigmaCentredSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, _, h, _⟩ := exists_ctm_ch_centredMartin.{0}
    ⟨M, satisfies_martinAxiomSigmaCentredSentence_iff.mpr h⟩

/-- `MA(σ-centred)` is independent of `ZFC`. -/
theorem martinAxiomSigmaCentred_independent_of_zfc :
    ¬ Provable zfcTheory martinAxiomSigmaCentredSentence ∧
    ¬ Provable zfcTheory (.not martinAxiomSigmaCentredSentence) :=
  ⟨not_provable_zfc_martinAxiomSigmaCentred, not_provable_zfc_not_martinAxiomSigmaCentred⟩

theorem not_provable_zfc_martinAxiomAleph1 :
    ¬ Provable zfcTheory martinAxiomAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, _, h⟩ := exists_ctm_ch_centredMartin.{0}
    ⟨M, fun hsat => h (satisfies_martinAxiomAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_martinAxiomAleph1 :
    ¬ Provable zfcTheory (.not martinAxiomAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, _, _, _, h⟩ := exists_ctm_martin_centredMartin.{0}
    ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr h⟩

/-- `MA(ℵ₁)` is independent of `ZFC`. -/
theorem martinAxiomAleph1_independent_of_zfc :
    ¬ Provable zfcTheory martinAxiomAleph1Sentence ∧
    ¬ Provable zfcTheory (.not martinAxiomAleph1Sentence) :=
  ⟨not_provable_zfc_martinAxiomAleph1, not_provable_zfc_not_martinAxiomAleph1⟩

end TopologyByExample.Forcing
