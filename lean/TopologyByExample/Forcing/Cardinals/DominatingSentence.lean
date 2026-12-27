/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.SplittingTower
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cardinals.UnderCH
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Cohen.SplittingNumber
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
public import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
public import TopologyByExample.Forcing.Preservation.PowerBounds
public import TopologyByExample.Forcing.Sentences.BlocksReals
import Mathlib.Tactic.TypeStar
import TopologyByExample.Forcing.Cohen.Gaps

/-!
# Independence of `𝔡 = ℵ₁`

The statement `𝔡 = ℵ₁` as a closed sentence. It is independent of ZFC.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section DominatingNumber

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Closed First-Order Sentence and ZFC Independence for `𝔡 = ℵ₁` -/

open ZFFormula in
/-- Closed first-order sentence for `𝔡 = ℵ₁` (`DominatingNumberEqAleph1In`). -/
def dominatingNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isOmegaFunsF 2 0)
        (.ex (.and (hasInjectionF 0 2)
          (.and (subset 0 1)
            (ball 1 (bex 1 (eventuallyLeF 5 1 0)))))))))))

theorem isSentence_dominatingNumberEqAleph1Sentence :
    dominatingNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_dominatingNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M dominatingNumberEqAleph1Sentence ↔ DominatingNumberEqAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  unfold Satisfies dominatingNumberEqAleph1Sentence DominatingNumberEqAleph1In IsDominatingIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, W, hWM, hW', 𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isOmegaFunsF rfl hWM] at hW'
    simp only [envCons_zero] at hW'; subst hW'
    rw [realize_hasInjectionF hT h𝒟M (by simpa using aleph1In_mem)] at h𝒟Inj
    rw [ZFFormula.realize_subset hT h𝒟M] at h𝒟Sub
    rw [realize_ball_of_transitive hT (by simpa using omegaFunsIn_mem)] at h𝒟Dom
    refine ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, fun g hg => ?_⟩
    have h1 := h𝒟Dom g hg
    rw [realize_bex_of_transitive hT (by simpa using h𝒟M)] at h1
    obtain ⟨f, hf𝒟, h2⟩ := h1
    rw [realize_eventuallyLeF rfl (by simpa using hT omegaFunsIn_mem hg) (hT h𝒟M hf𝒟)
      (mem_omegaFunsIn.mp hg).2 (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2] at h2
    exact ⟨f, hf𝒟, h2⟩
  · rintro ⟨𝒟, h𝒟M, h𝒟Inj, h𝒟Sub, h𝒟Dom⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      omegaFunsIn M, omegaFunsIn_mem, (realize_isOmegaFunsF rfl omegaFunsIn_mem).mpr rfl,
      𝒟, h𝒟M, (realize_hasInjectionF hT h𝒟M (by simpa using aleph1In_mem)).mpr h𝒟Inj,
      (ZFFormula.realize_subset hT h𝒟M).mpr h𝒟Sub, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using omegaFunsIn_mem)]
    intro g hg
    rw [realize_bex_of_transitive hT (by simpa using h𝒟M)]
    obtain ⟨f, hf𝒟, hLe⟩ := h𝒟Dom g hg
    refine ⟨f, hf𝒟, ?_⟩
    rw [realize_eventuallyLeF rfl (by simpa using hT omegaFunsIn_mem hg) (hT h𝒟M hf𝒟)
      (mem_omegaFunsIn.mp hg).2 (mem_omegaFunsIn.mp (h𝒟Sub hf𝒟)).2]
    exact hLe

/-- `ZFC` does not prove `𝔡 = ℵ₁`. -/
theorem not_provable_zfc_dominatingNumberEqAleph1 :
    ¬ Provable zfcTheory dominatingNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, _, _, _, hNotD⟩ := exists_ctm_cohen_aleph2_separates_b_s_from_d.{0}
    ⟨M, mt satisfies_dominatingNumberEqAleph1Sentence_iff.mp hNotD⟩

/-- `ZFC` does not prove `¬ (𝔡 = ℵ₁)` (consistent via `L ⊨ CH`). -/
theorem not_provable_zfc_not_dominatingNumberEqAleph1 :
    ¬ Provable zfcTheory (.not dominatingNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, hCH, _⟩ := exists_ctm_constructible_profile.{0}
    ⟨M, satisfies_dominatingNumberEqAleph1Sentence_iff.mpr
      (chIn_implies_dominatingNumberEqAleph1In hCH)⟩

/-- `𝔡 = ℵ₁` is independent of ZFC: ZFC proves neither this sentence nor its negation. -/
theorem dominatingNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory dominatingNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not dominatingNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_dominatingNumberEqAleph1, not_provable_zfc_not_dominatingNumberEqAleph1⟩

end DominatingNumber

end TopologyByExample.Forcing
