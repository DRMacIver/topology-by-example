/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Forcing.SmallSplitting.CohenStages
import all TopologyByExample.Axioms.Independence.CardinalCharacteristics

/-!
# A model with `𝔰 = ℵ₂ < 𝔠`

The finite-support iteration of length `ℵ_{ω+1}` over a model of GCH which forces Martin's axiom
at `ℵ₁` together with `ℵ_ω ≤ 𝔠` has a splitting family of size `ℵ₂`
(`LargeMASplitting.splittingNumberLeAleph2In`). Since Martin's axiom at `ℵ₁` gives `𝔰 ≠ ℵ₁`, the
splitting number is `ℵ₂` there.

* `exists_ctm_martin_manySplit`: the model.
* `exists_ctm_martin_splitting_profile`: the model, with the properties proved in
  `exists_ctm_ma_aleph1_large_continuum` and `𝔰 ≤ ℵ₂`.
* `splittingNumberLeAleph2Sentence`: the sentence saying `𝔰 ≤ ℵ₂`, and its faithfulness.
* `splittingAleph2ConsistentWithZFC`: the certificate for `𝔰 = ℵ₂ < 𝔠`.
* `martinAxiomSplittingAleph2ConsistentWithZFC`: the certificate for Martin's axiom at `ℵ₁`,
  `𝔰 = ℵ₂` and `ℵ_ω ≤ 𝔠` together.

The proof of `exists_ctm_martin_manySplit` follows that of
`exists_ctm_ma_aleph1_large_continuum`, which was written by Gemini (Google's AI model).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
Codex (OpenAI's AI model) updated the certificates to use chosen sentences under the
direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

open Cardinal
open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

/-- **Martin's axiom and a small splitting family.** Some countable transitive model of ZFC
satisfies Martin's axiom at `ℵ₁` and `ℵ_ω ≤ 𝔠`, and has a family of `ℵ₂` sets of natural numbers
such that each infinite set is split by all but at most `ℵ₁` of them. -/
theorem exists_ctm_martin_manySplit : ∃ M : CTM.{u},
    MartinAxiomAleph1In M.carrier ∧ ContinuumGeAlephOmegaIn M.carrier ∧ ManySplitIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hB, hF, hH⟩ := lma_exists_bookkeeping_of_gch (M := M₀.carrier) hGCH
  let P := lmaIterPoset M₀.carrier book hB hF (lmaLambda M₀.carrier) (ZFSet.mem_insert _ _)
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P P.one_mem_P
  have hMA : MartinAxiomAleph1In (M₀.extend P hG).carrier :=
    lmaIter_satisfies_MA_aleph1 M₀ hB hF hH hG
  have hω : alephOmegaIn (M₀.extend P hG).carrier = alephOmegaIn M₀.carrier :=
    ccc_alephOmegaIn_eq M₀ P (lmaIter_hasCCC M₀ hB hF _ _) hG
  have hc : ContinuumGeAlephOmegaIn (M₀.extend P hG).carrier :=
    hasInjectionIn_trans alephOmegaIn_mem (subset_genericExtension P hG.one_mem lmaLambda_mem)
      (powersetIn_mem omega_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem fun x hx ↦
        isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda (hω ▸ hx))
      (lmaIter_adds_lambda_reals M₀ hB hF hH hG)
  exact ⟨M₀.extend P hG, hMA, hc, LargeMASplitting.manySplitIn M₀ hB hF hH hG⟩

/-- **Model 10 with its splitting number.** Some countable transitive model of ZFC satisfies
Martin's axiom at `ℵ₁`, `ℵ_ω ≤ 𝔠` and `𝔰 = ℵ₂`: it has a splitting family of size at most `ℵ₂`, but
none of size at most `ℵ₁`. -/
theorem exists_ctm_martin_splitting_profile :
    ∃ M : CTM.{u},
      SplittingNumberLeAleph2In M.carrier ∧
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      ContinuumGtAleph2In M.carrier ∧
      MartinAxiomAleph1In M.carrier ∧
      ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ¬ CHIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ ClubGuessingStarIn M.carrier ∧
      ¬ DiamondIn M.carrier := by
  obtain ⟨M, hMA, hc, hs⟩ := exists_ctm_martin_manySplit.{u}
  have hCH := continuumGeAlephOmegaIn_implies_not_chIn hc
  have ht := martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  exact ⟨M, hs.splittingNumberLeAleph2In,
    fun h ↦ ht (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In h),
    continuumGeAlephOmegaIn_implies_continuumGtAleph2In hc, hMA, hc,
    continuumGeAlephOmegaIn_implies_powerContinuumGeAlephOmegaIn hc,
    continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hc, hCH,
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA, ht,
    martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In hMA,
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA,
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA,
    fun h ↦ hCH (diamondIn_implies_chIn h)⟩

/-- Closed first-order sentence for `𝔰 ≤ ℵ₂`. -/
def splittingNumberLeAleph2Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isCardSuccF 1 0)
        (.ex (.and (isPowersetF 3 0)
          (.ex (.and (ball 0 (isInfSubOmegaF 5 0))
            (.and (hasInjectionF 0 2)
              (ball 1 ((isInfSubOmegaF 5 0).imp (bex 1 (splitsF 6 0 1))))))))))))))

theorem isSentence_splittingNumberLeAleph2Sentence :
    splittingNumberLeAleph2Sentence.IsSentence := rfl

theorem satisfies_splittingNumberLeAleph2Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M splittingNumberLeAleph2Sentence ↔ SplittingNumberLeAleph2In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hW2 : aleph2In M ∈ M := aleph2In_mem
  have hPW : powersetIn M ZFSet.omega ∈ M := powersetIn_mem hW
  have key {𝒮 : ZFSet.{u}} (h𝒮 : 𝒮 ∈ M) (ρ : ℕ → ZFSet.{u}) (h0 : ρ 0 = 𝒮)
      (h1 : ρ 1 = powersetIn M ZFSet.omega) (h2 : ρ 2 = aleph2In M) (h5 : ρ 4 = ZFSet.omega) :
      Realize M (.and (ball 0 (isInfSubOmegaF 5 0)) (.and (hasInjectionF 0 2)
        (ball 1 ((isInfSubOmegaF 5 0).imp (bex 1 (splitsF 6 0 1)))))) ρ ↔
      (∀ S ∈ 𝒮, IsInfiniteSubOmega S) ∧ HasInjectionIn M 𝒮 (aleph2In M) ∧
        ∀ A ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega A →
          ∃ S ∈ 𝒮, IsInfiniteSubOmega (A ∩ S) ∧ IsInfiniteSubOmega (A \ S) := by
    rw [realize_and, realize_and, realize_ball_of_transitive hT (h0 ▸ h𝒮),
      realize_hasInjectionF hT (h0 ▸ h𝒮) (h2 ▸ hW2), realize_ball_of_transitive hT (h1 ▸ hPW),
      h0, h1, h2]
    refine and_congr (forall₂_congr fun S hS ↦ ?_) (and_congr_right fun _ ↦
      forall₂_congr fun A hA ↦ ?_)
    · rw [realize_isInfSubOmegaF (by simpa using h5) (hT h𝒮 hS)]
      rfl
    · rw [realize_imp, realize_isInfSubOmegaF (by simpa using h5) (hT hPW hA),
        realize_bex_of_transitive hT (by simpa [h0] using h𝒮)]
      refine imp_congr Iff.rfl ?_
      simp only [envCons_succ, h0]
      refine exists_congr fun S ↦ and_congr_right fun hS ↦ ?_
      rw [realize_splitsF (by simpa using h5) (by simpa using hT hPW hA)
        ((mem_powersetIn hW).mp hA).2]
      rfl
  unfold Satisfies splittingNumberLeAleph2Sentence
  constructor
  · rintro ⟨w, hw, hΩ, w1, hw1, h1, w2, hw2, h2, p, hp, h3, 𝒮, h𝒮, h⟩
    rw [realize_isOmega_iff hT hw] at hΩ
    simp only [envCons_zero] at hΩ
    subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1] at h1
    simp only [envCons_zero] at h1
    subst h1
    rw [realize_isCardSuccF_aleph1 rfl hw2] at h2
    simp only [envCons_zero] at h2
    subst h2
    rw [realize_isPowersetF (by simpa using hW) hp] at h3
    simp only [envCons_zero, envCons_succ] at h3
    subst h3
    exact ⟨𝒮, h𝒮, (key h𝒮 _ rfl rfl rfl rfl).mp h⟩
  · rintro ⟨𝒮, h𝒮, h⟩
    exact ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, aleph1In M, aleph1In_mem,
      (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl, aleph2In M, hW2,
      (realize_isCardSuccF_aleph1 rfl hW2).mpr rfl, powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, 𝒮, h𝒮,
      (key h𝒮 _ rfl rfl rfl rfl).mpr h⟩

/-- In `ZFSet.{0}` the inequality `𝔰 ≤ ℵ₂` agrees with `splittingNumber ≤ ℵ_ 2`. -/
theorem splittingNumberLeAleph2In_univ_iff :
    SplittingNumberLeAleph2In (Set.univ : Set ZFSet.{0}) ↔ splittingNumber ≤ ℵ_ 2 := by
  constructor
  · rintro ⟨𝒮, -, hi, hc, hs⟩
    rw [hasInjectionIn_univ_iff, card_aleph2In_univ] at hc
    have hS : IsSplitting (decodeSetNat '' (𝒮 : Set ZFSet.{0})) := by
      intro A hA
      obtain ⟨T, hT, h1, h2⟩ := hs (codeSetNat A) (codeSetNat_mem_powerset_omega A)
        (isInfiniteSubOmega_codeSetNat_iff.mpr hA)
      have he : codeSetNat (decodeSetNat T) = T := codeSetNat_decodeSetNat (hi T hT).1
      refine ⟨decodeSetNat T, ⟨T, hT, rfl⟩, ?_, ?_⟩
      · rwa [← isInfiniteSubOmega_codeSetNat_iff, codeSetNat_inter, he]
      · rwa [← isInfiniteSubOmega_codeSetNat_iff, codeSetNat_sdiff, he]
    exact hS.splittingNumber_le.trans ((card_image_zfSet_le decodeSetNat 𝒮).trans hc)
  · intro h
    obtain ⟨𝒮, hS, hc⟩ := exists_splitting_cardinal_eq
    let 𝒯 : Set (Set ℕ) := {S ∈ 𝒮 | S.Infinite}
    have hS' : IsSplitting 𝒯 := hS.infinite_members
    refine ⟨codeSetNatFamily 𝒯, Set.mem_univ _, fun a ha ↦ ?_, ?_, fun A hA hi ↦ ?_⟩
    · have haP := codeSetNatFamily_subset_powerset 𝒯 ha
      rw [mem_powersetIn_univ] at haP
      rw [← codeSetNat_decodeSetNat haP, codeSetNat_mem_codeSetNatFamily_iff] at ha
      exact codeSetNat_decodeSetNat haP ▸ isInfiniteSubOmega_codeSetNat_iff.mpr ha.2
    · rw [hasInjectionIn_univ_iff, card_aleph2In_univ, card_codeSetNatFamily]
      exact (Cardinal.mk_le_mk_of_subset (Set.sep_subset _ _)).trans (hc.trans_le h)
    · rw [mem_powersetIn_univ] at hA
      have he : codeSetNat (decodeSetNat A) = A := codeSetNat_decodeSetNat hA
      obtain ⟨S, hS, h1, h2⟩ := hS' (decodeSetNat A)
        (isInfiniteSubOmega_codeSetNat_iff.mp (he.symm ▸ hi))
      refine ⟨codeSetNat S, codeSetNat_mem_codeSetNatFamily_iff.mpr hS, ?_, ?_⟩
      · rw [← he, ← codeSetNat_inter]
        exact isInfiniteSubOmega_codeSetNat_iff.mpr h1
      · rw [← he, ← codeSetNat_sdiff]
        exact isInfiniteSubOmega_codeSetNat_iff.mpr h2

/-- The sentence `splittingNumberLeAleph2Sentence`, which in `ZFSet.{0}` says
`splittingNumber ≤ ℵ_ 2`, is consistent with ZFC. -/
def splittingNumberLeAleph2ConsistentWithZFC : ConsistentWithZFC (splittingNumber ≤ ℵ_ 2) where
  sentence := splittingNumberLeAleph2Sentence
  isSentence := isSentence_splittingNumberLeAleph2Sentence
  faithful := satisfies_splittingNumberLeAleph2Sentence_iff.trans splittingNumberLeAleph2In_univ_iff
  model := by
    obtain ⟨M, h, -⟩ := exists_ctm_martin_splitting_profile.{0}
    exact ⟨M, satisfies_splittingNumberLeAleph2Sentence_iff.mpr h⟩

theorem splittingNumber_eq_aleph_two_iff :
    splittingNumber ≤ ℵ_ 2 ∧ ¬ splittingNumber = ℵ_ 1 ↔ splittingNumber = ℵ_ 2 := by
  constructor
  · rintro ⟨h, h'⟩
    refine h.antisymm ?_
    have := Order.succ_le_of_lt (lt_of_le_of_ne aleph_one_le_splittingNumber (Ne.symm h'))
    rwa [succ_aleph, one_add_one_eq_two] at this
  · intro h
    rw [h]
    exact ⟨le_rfl, (aleph_lt_aleph.mpr one_lt_two).ne'⟩

/-- `𝔰 = ℵ₂` holds in Model 10. -/
def splittingNumberEqAleph2ConsistentWithZFC : ConsistentWithZFC (splittingNumber = ℵ_ 2) :=
  (splittingNumberLeAleph2ConsistentWithZFC.and
    splittingNumberEqAleph1IndependentOfZFC.consistentNot (by
      obtain ⟨M, h, h', -⟩ := exists_ctm_martin_splitting_profile.{0}
      exact ⟨M, satisfies_splittingNumberLeAleph2Sentence_iff.mpr h,
        fun hs ↦ h' (satisfies_splittingNumberEqAleph1Sentence_iff.mp hs)⟩)).congr
    splittingNumber_eq_aleph_two_iff

/-- **`𝔰 = ℵ₂ < 𝔠` is consistent with ZFC.** It holds in Model 10. -/
noncomputable def splittingAleph2ConsistentWithZFC :
    ConsistentWithZFC (splittingNumber = ℵ_ 2 ∧ (ℵ_ 2 : Cardinal.{0}) < 𝔠) :=
  splittingNumberEqAleph2ConsistentWithZFC.and
    continuumGtAleph2IndependentOfZFC.toConsistentWithZFC (by
      obtain ⟨M, h, h', hc, -⟩ := exists_ctm_martin_splitting_profile.{0}
      exact ⟨M, ⟨satisfies_splittingNumberLeAleph2Sentence_iff.mpr h,
        fun hs ↦ h' (satisfies_splittingNumberEqAleph1Sentence_iff.mp hs)⟩,
        satisfies_continuumGtAleph2Sentence_iff.mpr hc⟩)

/-- Martin's axiom at `ℵ₁`, `𝔰 = ℵ₂` and `ℵ_ω ≤ 𝔠` are together consistent with ZFC. They hold in
Model 10. -/
noncomputable def martinAxiomSplittingAleph2ConsistentWithZFC :
    ConsistentWithZFC (MartinsAxiomKappa (ℵ_ 1) ∧ splittingNumber = ℵ_ 2 ∧
      (ℵ_ Ordinal.omega0 : Cardinal.{0}) ≤ 𝔠) :=
  martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and
    (splittingNumberEqAleph2ConsistentWithZFC.and
      continuumGeAlephOmegaIndependentOfZFC.toConsistentWithZFC (by
        obtain ⟨M, h, h', -, -, hc, -⟩ := exists_ctm_martin_splitting_profile.{0}
        exact ⟨M, ⟨satisfies_splittingNumberLeAleph2Sentence_iff.mpr h,
          fun hs ↦ h' (satisfies_splittingNumberEqAleph1Sentence_iff.mp hs)⟩,
          satisfies_continuumGeAlephOmegaSentence_iff.mpr hc⟩)) (by
      obtain ⟨M, h, h', -, hMA, hc, -⟩ := exists_ctm_martin_splitting_profile.{0}
      exact ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
        ⟨satisfies_splittingNumberLeAleph2Sentence_iff.mpr h,
          fun hs ↦ h' (satisfies_splittingNumberEqAleph1Sentence_iff.mp hs)⟩,
        satisfies_continuumGeAlephOmegaSentence_iff.mpr hc⟩)

end TopologyByExample.Forcing
