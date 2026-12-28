/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# Sentences on the size of the continuum

Sentences for the continuum hypothesis, the generalized continuum hypothesis and the other
statements on the sizes of the continuum and its power set. A transitive model satisfies each
sentence if and only if the statement holds in the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The closed first-order sentence expressing the Continuum Hypothesis:
there exist `ω`, `P = P(ω)`, and the least uncountable ordinal `κ = ω₁` such that `P` injects
into `κ`. -/
def chSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isOrdinal 0)
        (.and (.not (hasInjectionF 0 2))
          (.and (ball 0 (hasInjectionF 0 3))
            (hasInjectionF 1 0))))))))

theorem isSentence_chSentence : chSentence.IsSentence := rfl

/-- In any transitive model `M` of ZFC, `Satisfies M chSentence` holds iff `CHIn M` holds. -/
theorem satisfies_chSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M chSentence ↔ CHIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowM : TransitiveModel.powersetIn M ZFSet.omega ∈ M :=
    TransitiveModel.powersetIn_mem hW
  unfold Satisfies chSentence
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, κ, hκM, hκOrd, hκUnc, hκMin, hInj⟩
    rw [realize_isOmega_iff hTrans hwM] at hΩ
    simp only [envCons_zero] at hΩ
    subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP
    subst hP
    rw [realize_isOrdinal hTrans hκM] at hκOrd
    rw [realize_not, realize_hasInjectionF hTrans hκM (by simpa using hW)] at hκUnc
    rw [realize_ball_of_transitive hTrans hκM] at hκMin
    rw [realize_hasInjectionF hTrans (by simpa using hPowM) hκM] at hInj
    simp only [envCons_zero, envCons_succ] at hκOrd hκUnc hInj
    have hκMin' : ∀ α ∈ κ, IsCountableIn M α := fun α hα => by
      have h := hκMin α hα
      rw [realize_hasInjectionF hTrans (hTrans hκM hα) (by simpa using hW)] at h
      simpa [IsCountableIn] using h
    have hκEq : κ = aleph1In M := eq_aleph1In_of_char hκM hκOrd hκUnc hκMin'
    rwa [hκEq] at hInj
  · intro hCH
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hTrans hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPowM,
      (realize_isPowersetF (by simpa using hW) hPowM).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isOrdinal hTrans aleph1In_mem).mpr isOrdinal_aleph1In,
      ?_, ?_, ?_⟩
    · rw [realize_not, realize_hasInjectionF hTrans aleph1In_mem (by simpa using hW)]
      exact not_isCountableIn_aleph1In
    · rw [realize_ball_of_transitive hTrans aleph1In_mem]
      intro α hα
      rw [realize_hasInjectionF hTrans (hTrans aleph1In_mem hα) (by simpa using hW)]
      exact isCountableIn_of_mem_aleph1In hα
    · rw [realize_hasInjectionF hTrans (by simpa using hPowM) aleph1In_mem]
      exact hCH

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Closed first-order sentence expressing the Generalized Continuum Hypothesis (`GCHIn M`). -/
def gchSentence : ZFFormula :=
  .all (.imp (isOmega 0)
    (.all (.imp (.and (isCardInF 0) (subset 1 0))
      (.ex (.ex (.and (isPowersetF 2 1) (.and (isCardSuccF 2 0) (hasInjectionF 1 0))))))))

theorem isSentence_gchSentence : gchSentence.IsSentence := rfl

theorem satisfies_gchSentence_iff :
    Satisfies M gchSentence ↔ GCHIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  rw [Satisfies, gchSentence, realize_all]
  constructor
  · intro h κ hκM hκCard hWκ
    have h1 := h ZFSet.omega hW
    rw [realize_imp, realize_isOmega_iff hT hW] at h1
    have h2 := (realize_all _ _ _).mp (h1 rfl) κ hκM
    rw [realize_imp, realize_and, realize_isCardInF hκM,
      realize_subset hT (by simpa using hW)] at h2
    obtain ⟨pκ, hpκM, h3⟩ := (realize_ex _ _ _).mp (h2 ⟨hκCard, hWκ⟩)
    obtain ⟨κp, hκpM, h4⟩ := (realize_ex _ _ _).mp h3
    rw [realize_and, realize_and] at h4
    obtain ⟨hpEq, hκpEq, hInj⟩ := h4
    rw [realize_isPowersetF (by simpa using hκM) (by simpa using hpκM)] at hpEq
    rw [realize_isCardSuccF (by simpa using hκM) hκpM] at hκpEq
    rw [realize_hasInjectionF hT (by simpa using hpκM) hκpM] at hInj
    simp only [envCons_zero, envCons_succ] at hpEq hκpEq hInj
    rw [← hpEq, ← hκpEq]
    exact hInj
  · intro hGCH w hwM
    rw [realize_imp, realize_isOmega_iff hT hwM]
    intro rfl
    rw [realize_all]
    intro κ hκM
    rw [realize_imp, realize_and, realize_isCardInF hκM,
      realize_subset hT (by simpa using hW)]
    rintro ⟨hκCard, hWκ⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M κ, TransitiveModel.powersetIn_mem hκM, ?_⟩
    rw [realize_ex]
    refine ⟨cardSuccIn M κ, cardSuccIn_mem hκM, ?_⟩
    rw [realize_and, realize_and,
      realize_isPowersetF (by simpa using hκM) (by simpa using TransitiveModel.powersetIn_mem hκM),
      realize_isCardSuccF (by simpa using hκM) (cardSuccIn_mem hκM),
      realize_hasInjectionF hT (by simpa using TransitiveModel.powersetIn_mem hκM)
        (cardSuccIn_mem hκM)]
    simp only [envCons_zero, envCons_succ]
    exact ⟨trivial, trivial, hGCH κ hκM hκCard hWκ⟩

/-- `v_{aω} = alephOmegaIn M` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isAlephOmegaF (w aω : ℕ) : ZFFormula :=
  .ex (.and (isFunc (w + 1) (aω + 1) 0)
    (.and (ball (w + 1) ((isEmpty 0).imp (pairMemF 0 (w + 2) 1)))
      (.and (ball (w + 1) (ball (w + 2) ((isSucc 1 0).imp
        (ball (aω + 3) ((pairMemF 2 0 3).imp
          (ball (aω + 4) ((pairMemF 2 0 4).imp (isCardSuccF 1 0))))))))
        (.and (ball (aω + 1) (bex (w + 2) (bex (aω + 3) (.and (pairMemF 1 0 3) (.mem 2 0)))))
          (ball (w + 1) (ball (aω + 2) ((pairMemF 1 0 2).imp (subset 0 (aω + 3)))))))))

theorem realize_isAlephOmegaF {w aω : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (haω : ρ aω ∈ M) :
    Realize M (isAlephOmegaF w aω) ρ ↔ ρ aω = alephOmegaIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hwM : ρ w ∈ M := hw ▸ hW
  rw [isAlephOmegaF, realize_ex]
  constructor
  · rintro ⟨s, hsM, hsFunc, h0, hStep, hCov, hSub⟩
    rw [realize_isFunc hT (by simpa using hwM) (by simpa using haω) hsM] at hsFunc
    simp only [envCons_zero, envCons_succ, hw] at hsFunc
    have hVal : ∀ k : ℕ, apply s (zfNat.{u} k) = alephNatIn M k := by
      intro k; induction k with
      | zero =>
        rw [realize_ball_of_transitive hT (by simpa using hwM)] at h0
        simp only [envCons_succ, hw] at h0
        have h := h0 ∅ ZFSet.omega_zero
        rw [realize_imp, realize_isEmpty hT (TransitiveModel.empty_mem M),
          realize_pairMemF (by simpa using hsM)] at h
        have hpair : ZFSet.pair ∅ ZFSet.omega ∈ s := by simpa [hw] using h rfl
        exact apply_eq_of_mem (isFunction_of_isFunc hsFunc) hpair
      | succ k ih =>
        rw [realize_ball_of_transitive hT (by simpa using hwM)] at hStep
        simp only [envCons_succ, hw] at hStep
        have h1 := hStep (zfNat k) (zfNat_mem_omega k)
        rw [realize_ball_of_transitive hT (by simpa using hwM)] at h1
        simp only [envCons_succ, hw] at h1
        have h2 := h1 (zfNat (k + 1)) (zfNat_mem_omega (k + 1))
        rw [realize_imp,
          realize_isSucc hT (x := 1) (y := 0) (by simpa using hT hW (zfNat_mem_omega k))
            (hT hW (zfNat_mem_omega (k + 1)))] at h2
        have h3 := h2 rfl
        rw [realize_ball_of_transitive hT (by simpa using haω)] at h3
        simp only [envCons_succ] at h3
        have hp1 := pair_apply_mem (isFunction_of_isFunc hsFunc)
          ((dom_eq_of_isFunc hsFunc).symm ▸ zfNat_mem_omega k)
        have hκ1 : apply s (zfNat k) ∈ ρ aω := (ZFSet.pair_mem_prod.mp (hsFunc.1 hp1)).2
        have h4 := h3 _ hκ1
        rw [realize_imp, realize_pairMemF (by simpa using hsM)] at h4
        have h5 := h4 hp1
        rw [realize_ball_of_transitive hT (by simpa using haω)] at h5
        simp only [envCons_succ] at h5
        have hp2 := pair_apply_mem (isFunction_of_isFunc hsFunc)
          ((dom_eq_of_isFunc hsFunc).symm ▸ zfNat_mem_omega (k + 1))
        have hκ2 : apply s (zfNat (k + 1)) ∈ ρ aω := (ZFSet.pair_mem_prod.mp (hsFunc.1 hp2)).2
        have h6 := h5 _ hκ2
        rw [realize_imp, realize_pairMemF (by simpa using hsM)] at h6
        have h7 := h6 hp2
        rw [realize_isCardSuccF (by simpa using hT haω hκ1) (hT haω hκ2)] at h7
        simpa only [alephNatIn, ih, envCons_zero, envCons_succ] using h7
    ext x; rw [mem_alephOmegaIn_iff]; constructor
    · intro hx
      rw [realize_ball_of_transitive hT (by simpa using haω)] at hCov
      simp only [envCons_succ] at hCov
      have h1 := hCov x hx
      rw [realize_bex_of_transitive hT (by simpa using hwM)] at h1
      simp only [envCons_succ, hw] at h1
      obtain ⟨n, hn, h2⟩ := h1
      rw [realize_bex_of_transitive hT (by simpa using haω)] at h2
      obtain ⟨κ, _, h3⟩ := h2
      rw [realize_and, realize_pairMemF (by simpa using hsM), realize_mem] at h3
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hκeq : κ = alephNatIn M k :=
        (apply_eq_of_mem (isFunction_of_isFunc hsFunc) h3.1).symm.trans (hVal k)
      exact ⟨k, hκeq ▸ h3.2⟩
    · rintro ⟨k, hxk⟩
      rw [realize_ball_of_transitive hT (by simpa using hwM)] at hSub
      simp only [envCons_succ, hw] at hSub
      have h1 := hSub (zfNat k) (zfNat_mem_omega k)
      rw [realize_ball_of_transitive hT (by simpa using haω)] at h1
      simp only [envCons_succ] at h1
      have hp := pair_apply_mem (isFunction_of_isFunc hsFunc)
        ((dom_eq_of_isFunc hsFunc).symm ▸ zfNat_mem_omega k)
      have h2 := h1 _ (ZFSet.pair_mem_prod.mp (hsFunc.1 hp)).2
      rw [realize_imp, realize_pairMemF (by simpa using hsM),
        realize_subset hT (hT haω (ZFSet.pair_mem_prod.mp (hsFunc.1 hp)).2)] at h2
      exact h2 hp (hVal k ▸ hxk)
  · intro heq
    have hsFunc : ZFSet.IsFunc ZFSet.omega (alephOmegaIn M) (alephSeqIn M) := by
      refine ⟨fun p hp => ?_, fun n hn => ?_⟩
      · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hp
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        have hEq := (apply_eq_of_mem isFunction_alephSeqIn hp).symm.trans
          (apply_alephSeqIn_zfNat k)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hEq ▸ alephNatIn_mem_alephOmegaIn k⟩
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        have hp := pair_apply_mem isFunction_alephSeqIn (dom_alephSeqIn (M := M) ▸ hn)
        exact ⟨apply (alephSeqIn M) (zfNat k), hp, fun y hy =>
          isFunction_alephSeqIn.2 _ y _ hy hp⟩
    refine ⟨alephSeqIn M, alephSeqIn_mem, ?_, ?_, ?_, ?_, ?_⟩
    · rw [realize_isFunc hT (by simpa using hwM) (by simpa using haω) alephSeqIn_mem]
      simpa only [envCons_succ, hw, heq, envCons_zero] using hsFunc
    · rw [realize_ball_of_transitive hT (by simpa using hwM)]
      intro z hz
      rw [realize_imp, realize_isEmpty hT (hT hwM hz),
        realize_pairMemF (by simpa using alephSeqIn_mem)]
      simp only [envCons_zero, envCons_succ, hw]
      rintro rfl
      have h0 : apply (alephSeqIn M) (zfNat.{u} 0) = ZFSet.omega := apply_alephSeqIn_zfNat 0
      exact h0 ▸ pair_apply_mem isFunction_alephSeqIn
        (dom_alephSeqIn (M := M) ▸ ZFSet.omega_zero)
    · rw [realize_ball_of_transitive hT (by simpa using hwM)]
      simp only [envCons_succ, hw]
      intro n hn
      rw [realize_ball_of_transitive hT (by simpa using hwM)]
      intro m hm
      rw [realize_imp, realize_isSucc hT (by simpa using hT hW hn) (hT hwM hm)]
      intro hmn
      rw [realize_ball_of_transitive hT (by simpa using haω)]
      intro κ hκ
      rw [realize_imp, realize_pairMemF (by simpa using alephSeqIn_mem)]
      intro hnκ
      rw [realize_ball_of_transitive hT (by simpa using haω)]
      intro κ' hκ'
      rw [realize_imp, realize_pairMemF (by simpa using alephSeqIn_mem)]
      intro hmκ'
      rw [realize_isCardSuccF (by simpa using hT haω hκ) (hT haω hκ')]
      simp only [envCons_zero, envCons_succ] at hmn hnκ hmκ' ⊢
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hmeq : m = zfNat (k + 1) := hmn
      have hκeq : κ = alephNatIn M k :=
        (apply_eq_of_mem isFunction_alephSeqIn hnκ).symm.trans (apply_alephSeqIn_zfNat k)
      have hκ'eq : κ' = alephNatIn M (k + 1) :=
        (apply_eq_of_mem isFunction_alephSeqIn (hmeq ▸ hmκ')).symm.trans
          (apply_alephSeqIn_zfNat (k + 1))
      rw [hκeq, hκ'eq]; rfl
    · rw [realize_ball_of_transitive hT (by simpa using haω)]
      simp only [envCons_succ, heq]
      intro x hx
      obtain ⟨k, hxk⟩ := mem_alephOmegaIn_iff.mp hx
      rw [realize_bex_of_transitive hT (by simpa using hwM)]
      simp only [envCons_succ, hw]
      refine ⟨zfNat k, zfNat_mem_omega k, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa using haω)]
      simp only [envCons_succ, heq]
      refine ⟨alephNatIn M k, alephNatIn_mem_alephOmegaIn k, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa using alephSeqIn_mem), realize_mem]
      exact ⟨(apply_alephSeqIn_zfNat (M := M) k) ▸ pair_apply_mem isFunction_alephSeqIn
        (dom_alephSeqIn (M := M) ▸ zfNat_mem_omega k), hxk⟩
    · rw [realize_ball_of_transitive hT (by simpa using hwM)]
      simp only [envCons_succ, hw]
      intro n hn
      rw [realize_ball_of_transitive hT (by simpa using haω)]
      intro κ hκ
      rw [realize_imp, realize_pairMemF (by simpa using alephSeqIn_mem),
        realize_subset hT (hT haω hκ)]
      simp only [envCons_zero, envCons_succ, heq]
      intro hnκ
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hκeq : κ = alephNatIn M k :=
        (apply_eq_of_mem isFunction_alephSeqIn hnκ).symm.trans (apply_alephSeqIn_zfNat k)
      exact hκeq ▸ alephNatIn_subset_alephOmegaIn k

/-! ### Other sentences on the size of the continuum -/

/-- Closed sentence for `𝔠 = ℵ₂` (`ContinuumEqAleph2In`). -/
def continuumEqAleph2Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isCardSuccF 2 0)
        (.ex (.and (isCardSuccF 1 0)
          (.and (hasInjectionF 0 2) (hasInjectionF 2 0)))))))))

theorem isSentence_continuumEqAleph2Sentence : continuumEqAleph2Sentence.IsSentence := rfl

theorem satisfies_continuumEqAleph2Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M continuumEqAleph2Sentence ↔ ContinuumEqAleph2In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies continuumEqAleph2Sentence ContinuumEqAleph2In
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, w1, hw1M, hW1, w2, hw2M, hW2, h1, h2⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isCardSuccF_aleph1 rfl hw2M] at hW2
    simp only [envCons_zero] at hW2; subst hW2
    rw [realize_hasInjectionF hT hw2M (by simpa using hPW)] at h1
    rw [realize_hasInjectionF hT (by simpa using hPW) hw2M] at h2
    exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      aleph2In M, aleph2In_mem,
      (realize_isCardSuccF_aleph1 rfl aleph2In_mem).mpr rfl, ?_, ?_⟩
    · exact (realize_hasInjectionF hT aleph2In_mem (by simpa using hPW)).mpr h1
    · exact (realize_hasInjectionF hT (by simpa using hPW) aleph2In_mem).mpr h2

/-- Closed sentence for `ℵ₂ < 𝔠` (`ContinuumGtAleph2In`). -/
def continuumGtAleph2Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isCardSuccF 2 0)
        (.ex (.and (isCardSuccF 1 0)
          (.not (hasInjectionF 2 0)))))))))

theorem isSentence_continuumGtAleph2Sentence : continuumGtAleph2Sentence.IsSentence := rfl

theorem satisfies_continuumGtAleph2Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M continuumGtAleph2Sentence ↔ ContinuumGtAleph2In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies continuumGtAleph2Sentence ContinuumGtAleph2In
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, w1, hw1M, hW1, w2, hw2M, hW2, hNot⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isCardSuccF_aleph1 rfl hw2M] at hW2
    simp only [envCons_zero] at hW2; subst hW2
    rw [realize_not, realize_hasInjectionF hT (by simpa using hPW) hw2M] at hNot
    exact hNot
  · intro hNot
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      aleph2In M, aleph2In_mem,
      (realize_isCardSuccF_aleph1 rfl aleph2In_mem).mpr rfl, ?_⟩
    rw [realize_not, realize_hasInjectionF hT (by simpa using hPW) aleph2In_mem]
    exact hNot

/-- Closed sentence for `ℵ_ω ≤ 𝔠` (`ContinuumGeAlephOmegaIn`). -/
def continuumGeAlephOmegaSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isAlephOmegaF 2 0) (hasInjectionF 0 1))))))

theorem isSentence_continuumGeAlephOmegaSentence : continuumGeAlephOmegaSentence.IsSentence := rfl

theorem satisfies_continuumGeAlephOmegaSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M continuumGeAlephOmegaSentence ↔ ContinuumGeAlephOmegaIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies continuumGeAlephOmegaSentence ContinuumGeAlephOmegaIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, aω, haωM, hAω, hInj⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isAlephOmegaF rfl haωM] at hAω
    simp only [envCons_zero] at hAω; subst hAω
    rw [realize_hasInjectionF hT haωM (by simpa using hPW)] at hInj
    exact hInj
  · intro hInj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      alephOmegaIn M, alephOmegaIn_mem, (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT alephOmegaIn_mem (by simpa using hPW)).mpr hInj

/-- Closed sentence for `ℵ_ω ≤ 2^𝔠` (`PowerContinuumGeAlephOmegaIn`). -/
def powerContinuumGeAlephOmegaSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isAlephOmegaF 3 0) (hasInjectionF 0 1))))))))

theorem isSentence_powerContinuumGeAlephOmegaSentence :
    powerContinuumGeAlephOmegaSentence.IsSentence := rfl

theorem satisfies_powerContinuumGeAlephOmegaSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M powerContinuumGeAlephOmegaSentence ↔ PowerContinuumGeAlephOmegaIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hPPW := TransitiveModel.powersetIn_mem hPW
  unfold Satisfies powerContinuumGeAlephOmegaSentence PowerContinuumGeAlephOmegaIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, PP, hPPM, hPP, aω, haωM, hAω, hInj⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isPowersetF (by simpa using hPW) hPPM] at hPP
    simp only [envCons_zero, envCons_succ] at hPP; subst hPP
    rw [realize_isAlephOmegaF rfl haωM] at hAω
    simp only [envCons_zero] at hAω; subst hAω
    rw [realize_hasInjectionF hT haωM (by simpa using hPPW)] at hInj
    exact hInj
  · intro hInj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega), hPPW,
      (realize_isPowersetF (by simpa using hPW) hPPW).mpr rfl,
      alephOmegaIn M, alephOmegaIn_mem, (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT alephOmegaIn_mem (by simpa using hPPW)).mpr hInj

/-- Closed sentence for `2^{ℵ₁} = 𝔠` (`PowerAleph1EqContinuumIn`). -/
def powerAleph1EqContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isCardSuccF 2 0)
        (.ex (.and (isPowersetF 1 0) (hasInjectionF 0 2))))))))

theorem isSentence_powerAleph1EqContinuumSentence :
    powerAleph1EqContinuumSentence.IsSentence := rfl

theorem satisfies_powerAleph1EqContinuumSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M powerAleph1EqContinuumSentence ↔ PowerAleph1EqContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hP1 := TransitiveModel.powersetIn_mem (aleph1In_mem (M := M))
  unfold Satisfies powerAleph1EqContinuumSentence PowerAleph1EqContinuumIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, w1, hw1M, hW1, P1, hP1M, hP1', hInj⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isPowersetF (by simpa using aleph1In_mem) hP1M] at hP1'
    simp only [envCons_zero, envCons_succ] at hP1'; subst hP1'
    rw [realize_hasInjectionF hT hP1M (by simpa using hPW)] at hInj
    exact hInj
  · intro hInj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP1,
      (realize_isPowersetF (by simpa using aleph1In_mem) hP1).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT hP1 (by simpa using hPW)).mpr hInj

end TopologyByExample.Forcing
