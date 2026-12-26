/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.SupercompactCardinals
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# The sentence for the existence of a supercompact cardinal

A sentence which says that there is a supercompact cardinal. A transitive model satisfies the
sentence if and only if it contains a set which is a supercompact cardinal in it.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- First-order formula expressing `v_P = pKappaLambdaIn M v_κ v_lam`. -/
def ZFFormula.isPKappaLambdaF (κ lam P : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (P + 1)).iff
    (.and (subset 0 (lam + 1)) (bex (κ + 1) (hasInjectionF 1 0))))

theorem realize_isPKappaLambdaF {κ lam P : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hκM : ρ κ ∈ M) (hlamM : ρ lam ∈ M) (hPM : ρ P ∈ M) :
    Realize M (isPKappaLambdaF κ lam P) ρ ↔ ρ P = pKappaLambdaIn M (ρ κ) (ρ lam) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isPKappaLambdaF, realize_all]
  constructor
  · intro hall
    ext x; rw [mem_pKappaLambdaIn hlamM]
    constructor
    · intro hxP
      have hxM := hT hPM hxP
      have h := hall x hxM
      rw [realize_iff, realize_mem, realize_and, realize_subset hT hxM,
        realize_bex_of_transitive hT (by simpa only [envCons_succ] using hκM)] at h
      obtain ⟨hsub, γ, hγκ, hinj⟩ := h.mp hxP
      rw [realize_hasInjectionF hT (by simpa using hxM) (hT hκM hγκ)] at hinj
      exact ⟨hxM, hsub, γ, hγκ, hinj⟩
    · rintro ⟨hxM, hsub, γ, hγκ, hinj⟩
      have h := hall x hxM
      rw [realize_iff, realize_mem, realize_and, realize_subset hT hxM,
        realize_bex_of_transitive hT (by simpa only [envCons_succ] using hκM)] at h
      refine h.mpr ⟨hsub, γ, hγκ, ?_⟩
      rw [realize_hasInjectionF hT (by simpa using hxM) (hT hκM hγκ)]
      exact hinj
  · intro heq x hxM
    rw [realize_iff, realize_mem, realize_and, realize_subset hT hxM,
      realize_bex_of_transitive hT (by simpa only [envCons_succ] using hκM)]
    simp only [envCons_zero, envCons_succ, heq, mem_pKappaLambdaIn hlamM, hxM, true_and]
    refine and_congr Iff.rfl (exists_congr fun γ => and_congr_right fun hγκ => ?_)
    rw [realize_hasInjectionF hT (by simpa using hxM) (hT hκM hγκ)]
    rfl

/-- First-order formula expressing `IsNormalFineKappaCompleteUltrafilterIn M v_κ v_lam v_U`
given `ρ P = pKappaLambdaIn M (ρ κ) (ρ lam)` and `ρ Q = powersetIn M (ρ P)`. -/
def ZFFormula.isNormalFineKappaCompleteUltrafilterF (κ lam P Q U : ℕ) : ZFFormula :=
  -- 1. `U ⊆ Q`
  .and (subset U Q)
  -- 2. `∀ e ∈ U, ¬ isEmpty e`
  (.and (ball U (.not (isEmpty 0)))
  -- 3. `P ∈ U`
  (.and (.mem P U)
  -- 4. Upward closed in `Q`
  (.and (ball U (ball (Q + 1) ((subset 1 0).imp (.mem 0 (U + 2)))))
  -- 5. Closed under binary `∩`
  (.and (ball U (ball (U + 1)
    (bex (U + 2) (ball (P + 3) ((ZFFormula.mem 0 1).iff (.and (.mem 0 3) (.mem 0 2)))))))
  -- 6. Ultrafilter in `Q`
  (.and (ball Q (.or (.mem 0 (U + 1))
    (bex (U + 1) (ball (P + 2) ((ZFFormula.mem 0 1).iff (.not (.mem 0 2)))))))
  -- 7. Fine
  (.and (ball lam (bex (U + 1) (ball (P + 2) ((ZFFormula.mem 0 1).iff (.mem 2 0)))))
  -- 8. `κ`-complete
  (.and (ball κ (all ((isFunc 1 (U + 2) 0).imp
    (bex (U + 2) (ball (P + 3) ((ZFFormula.mem 0 1).iff
      (ball 3 (bex (U + 5) (.and (pairMemF 1 0 4) (.mem 2 0))))))))))
  -- 9. Normal
  (ball U (all ((isFunc 1 (lam + 2) 0).imp
    ((ball 1 (bex (lam + 3) (.and (pairMemF 1 0 2) (.mem 0 1)))).imp
      (bex (lam + 2) (bex (U + 3)
        (ball (P + 4) ((ZFFormula.mem 0 1).iff
          (.and (.mem 0 4) (pairMemF 0 2 3)))))))))))))))))

private theorem realize_isNormalFineKappaCompleteUltrafilterF_mp
    {κ lam P Q U : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hκM : ρ κ ∈ M) (hlamM : ρ lam ∈ M) (hUM : ρ U ∈ M)
    (hP : ρ P = pKappaLambdaIn M (ρ κ) (ρ lam))
    (hQ : ρ Q = TransitiveModel.powersetIn M (ρ P))
    (h : Realize M (isNormalFineKappaCompleteUltrafilterF κ lam P Q U) ρ) :
    IsNormalFineKappaCompleteUltrafilterIn M (ρ κ) (ρ lam) (ρ U) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ P ∈ M := hP ▸ pKappaLambdaIn_mem hκM hlamM
  have hQM : ρ Q ∈ M := hQ ▸ TransitiveModel.powersetIn_mem hPM
  unfold isNormalFineKappaCompleteUltrafilterF at h
  simp only [realize_and] at h
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9⟩ := h
  rw [realize_subset hT hUM, hQ, hP] at h1
  rw [realize_ball_of_transitive hT hUM] at h2
  have hEmpty : (∅ : ZFSet.{u}) ∉ ρ U := fun h0 => by
    have := h2 ∅ h0
    rw [realize_not, realize_isEmpty hT (hT hUM h0)] at this
    exact this rfl
  rw [realize_mem, hP] at h3
  rw [realize_ball_of_transitive hT hUM] at h4
  have hUp : ∀ A ∈ ρ U, ∀ B ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M (ρ κ) (ρ lam)),
      A ⊆ B → B ∈ ρ U := fun A hA B hB hAB => by
    have h4A := h4 A hA
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hQM)] at h4A
    have h4B := h4A B (by simpa only [envCons_succ, hQ, hP] using hB)
    rw [realize_imp, realize_subset hT (by simpa using hT hUM hA), realize_mem] at h4B
    exact h4B hAB
  rw [realize_ball_of_transitive hT hUM] at h5
  have hInter : ∀ A ∈ ρ U, ∀ B ∈ ρ U, A ∩ B ∈ ρ U := fun A hA B hB => by
    have h5A := h5 A hA
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h5A
    have h5B := h5A B hB
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h5B
    obtain ⟨C, hCU, hC⟩ := h5B
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
    have hCEq : C = A ∩ B := by
      have hCsub :=
        ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
      have hAsub :=
        ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hA)).2
      ext x; rw [ZFSet.mem_inter]
      constructor
      · intro hxC
        have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_mem] at hx
        exact hx.mp hxC
      · rintro ⟨hxA, hxB⟩
        have hx := hC x (by simpa only [envCons_succ, hP] using hAsub hxA)
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_mem] at hx
        exact hx.mpr ⟨hxA, hxB⟩
    exact hCEq ▸ hCU
  rw [realize_ball_of_transitive hT hQM] at h6
  have hUltra : ∀ A ∈ TransitiveModel.powersetIn M (pKappaLambdaIn M (ρ κ) (ρ lam)),
      A ∈ ρ U ∨ pKappaLambdaIn M (ρ κ) (ρ lam) \ A ∈ ρ U := fun A hA => by
    have h6A := h6 A (by simpa only [hQ, hP] using hA)
    rw [realize_or, realize_mem, realize_bex_of_transitive hT (by simpa using hUM)] at h6A
    rcases h6A with hAU | ⟨C, hCU, hC⟩
    · exact Or.inl hAU
    · right
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
      have hCEq : C = pKappaLambdaIn M (ρ κ) (ρ lam) \ A := by
        have hCsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
        ext x; rw [ZFSet.mem_sdiff]
        constructor
        · intro hxC
          have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
          rw [realize_iff, realize_mem, realize_not, realize_mem] at hx
          exact ⟨hCsub hxC, hx.mp hxC⟩
        · rintro ⟨hxP, hxnot⟩
          have hx := hC x (by simpa only [envCons_succ, hP] using hxP)
          rw [realize_iff, realize_mem, realize_not, realize_mem] at hx
          exact hx.mpr hxnot
      exact hCEq ▸ hCU
  rw [realize_ball_of_transitive hT hlamM] at h7
  have hFine : ∀ α ∈ ρ lam, ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M (ρ κ) (ρ lam)) ∈ ρ U :=
    fun α hα => by
      have h7α := h7 α hα
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h7α
      obtain ⟨C, hCU, hC⟩ := h7α
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
      have hCEq : C = ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M (ρ κ) (ρ lam)) := by
        have hCsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
        ext x; rw [ZFSet.mem_sep]
        constructor
        · intro hxC
          have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
          rw [realize_iff, realize_mem, realize_mem] at hx
          exact ⟨hCsub hxC, hx.mp hxC⟩
        · rintro ⟨hxP, hαx⟩
          have hx := hC x (by simpa only [envCons_succ, hP] using hxP)
          rw [realize_iff, realize_mem, realize_mem] at hx
          exact hx.mpr hαx
      exact hCEq ▸ hCU
  rw [realize_ball_of_transitive hT hκM] at h8
  have hKC : ∀ γ ∈ ρ κ, ∀ g ∈ M, ZFSet.IsFunc γ (ρ U) g →
      ZFSet.sep (fun x => ∀ ξ ∈ γ, x ∈ apply g ξ) (pKappaLambdaIn M (ρ κ) (ρ lam)) ∈ ρ U :=
    fun γ hγκ g hgM hgFunc => by
      have h8γ := h8 γ hγκ
      rw [realize_all] at h8γ
      have h8g := h8γ g hgM
      rw [realize_imp,
        realize_isFunc hT (by simpa using hT hκM hγκ) (by simpa using hUM) hgM] at h8g
      have h8C := h8g hgFunc
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h8C
      obtain ⟨C, hCU, hC⟩ := h8C
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
      have hfn := isFunction_of_isFunc hgFunc
      have hdom := dom_eq_of_isFunc hgFunc
      have hCEq : C = ZFSet.sep (fun x => ∀ ξ ∈ γ, x ∈ apply g ξ)
          (pKappaLambdaIn M (ρ κ) (ρ lam)) := by
        have hCsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
        ext x; rw [ZFSet.mem_sep]
        constructor
        · intro hxC
          have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
          rw [realize_iff, realize_mem,
            realize_ball_of_transitive hT (by simpa using hT hκM hγκ)] at hx
          refine ⟨hCsub hxC, fun ξ hξ => ?_⟩
          have hξ' := hx.mp hxC ξ hξ
          rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at hξ'
          obtain ⟨A, _, hpair⟩ := hξ'
          rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem] at hpair
          exact (apply_eq_of_mem hfn hpair.1).symm ▸ hpair.2
        · rintro ⟨hxP, hall⟩
          have hx := hC x (by simpa only [envCons_succ, hP] using hxP)
          rw [realize_iff, realize_mem,
            realize_ball_of_transitive hT (by simpa using hT hκM hγκ)] at hx
          refine hx.mpr fun ξ hξ => ?_
          rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
          refine ⟨apply g ξ, apply_mem_codomain hgFunc hξ, ?_⟩
          rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem]
          exact ⟨pair_apply_mem hfn (hdom.symm ▸ hξ), hall ξ hξ⟩
      exact hCEq ▸ hCU
  rw [realize_ball_of_transitive hT hUM] at h9
  have hNorm : ∀ A ∈ ρ U, ∀ g ∈ M, ZFSet.IsFunc A (ρ lam) g →
      (∀ x ∈ A, apply g x ∈ x) → ∃ α ∈ ρ lam, ZFSet.sep (fun x => apply g x = α) A ∈ ρ U :=
    fun A hAU g hgM hgFunc hreg => by
      have hAM := hT hUM hAU
      have h9A := h9 A hAU
      rw [realize_all] at h9A
      have h9g := h9A g hgM
      rw [realize_imp, realize_isFunc hT (by simpa using hAM) (by simpa using hlamM) hgM,
        realize_imp] at h9g
      have hfn := isFunction_of_isFunc hgFunc
      have hdom := dom_eq_of_isFunc hgFunc
      have hRegR : Realize M (ball 1 (bex (lam + 3) (.and (pairMemF 1 0 2) (.mem 0 1))))
          (envCons g (envCons A ρ)) := by
        rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hAM)]
        intro x hxA
        rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hlamM)]
        refine ⟨apply g x, apply_mem_codomain hgFunc hxA, ?_⟩
        rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem]
        exact ⟨pair_apply_mem hfn (hdom.symm ▸ hxA), hreg x hxA⟩
      have h9res := h9g hgFunc hRegR
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hlamM)] at h9res
      obtain ⟨α, hα, h9C⟩ := h9res
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)] at h9C
      obtain ⟨C, hCU, hC⟩ := h9C
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hC
      have hCEq : C = ZFSet.sep (fun x => apply g x = α) A := by
        have hCsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hCU)).2
        have hAsub :=
          ((TransitiveModel.mem_powersetIn (pKappaLambdaIn_mem hκM hlamM)).mp (h1 hAU)).2
        ext x; rw [ZFSet.mem_sep]
        constructor
        · intro hxC
          have hx := hC x (by simpa only [envCons_succ, hP] using hCsub hxC)
          rw [realize_iff, realize_mem, realize_and, realize_mem,
            realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hgM)] at hx
          obtain ⟨hxA, hpair⟩ := hx.mp hxC
          exact ⟨hxA, apply_eq_of_mem hfn hpair⟩
        · rintro ⟨hxA, happ⟩
          have hx := hC x (by simpa only [envCons_succ, hP] using hAsub hxA)
          rw [realize_iff, realize_mem, realize_and, realize_mem,
            realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hgM)] at hx
          exact hx.mpr ⟨hxA, happ ▸ pair_apply_mem hfn (hdom.symm ▸ hxA)⟩
      exact ⟨α, hα, hCEq ▸ hCU⟩
  exact ⟨hUM, h1, hEmpty, h3, hUp, hInter, hUltra, hFine, hKC, hNorm⟩

private theorem realize_isNormalFineKappaCompleteUltrafilterF_mpr
    {κ lam P Q U : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hκM : ρ κ ∈ M) (hlamM : ρ lam ∈ M) (hUM : ρ U ∈ M)
    (hP : ρ P = pKappaLambdaIn M (ρ κ) (ρ lam))
    (hQ : ρ Q = TransitiveModel.powersetIn M (ρ P))
    (hU : IsNormalFineKappaCompleteUltrafilterIn M (ρ κ) (ρ lam) (ρ U)) :
    Realize M (isNormalFineKappaCompleteUltrafilterF κ lam P Q U) ρ := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ P ∈ M := hP ▸ pKappaLambdaIn_mem hκM hlamM
  have hQM : ρ Q ∈ M := hQ ▸ TransitiveModel.powersetIn_mem hPM
  unfold isNormalFineKappaCompleteUltrafilterF
  simp only [realize_and]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [realize_subset hT hUM, hQ, hP]; exact hU.subset_powerset
  · rw [realize_ball_of_transitive hT hUM]
    intro e heU; rw [realize_not, realize_isEmpty hT (hT hUM heU)]
    rintro rfl; exact hU.empty_notMem heU
  · rw [realize_mem, hP]; exact hU.top_mem
  · rw [realize_ball_of_transitive hT hUM]
    intro A hAU
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hQM)]
    intro B hBQ
    rw [realize_imp, realize_subset hT (by simpa using hT hUM hAU), realize_mem]
    exact hU.upward A hAU B (by simpa only [envCons_succ, hQ, hP] using hBQ)
  · rw [realize_ball_of_transitive hT hUM]
    intro A hAU
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    intro B hBU
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    refine ⟨A ∩ B, hU.inter_mem A hAU B hBU, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro x _
    rw [realize_iff, realize_mem, realize_and, realize_mem, realize_mem]
    exact ZFSet.mem_inter
  · rw [realize_ball_of_transitive hT hQM]
    intro A hAQ
    rw [realize_or, realize_mem, realize_bex_of_transitive hT (by simpa using hUM)]
    rcases hU.ultra A (by simpa only [hQ, hP] using hAQ) with hAU | hCU
    · exact Or.inl hAU
    · right
      refine ⟨pKappaLambdaIn M (ρ κ) (ρ lam) \ A, hCU, ?_⟩
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
      intro x hxP
      rw [realize_iff, realize_mem, realize_not, realize_mem]
      simp only [envCons_zero, envCons_succ, ZFSet.mem_sdiff]
      have hxP' : x ∈ pKappaLambdaIn M (ρ κ) (ρ lam) := by simpa only [envCons_succ, hP] using hxP
      simp only [hxP', true_and]
  · rw [realize_ball_of_transitive hT hlamM]
    intro α hα
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    refine ⟨ZFSet.sep (fun x => α ∈ x) (pKappaLambdaIn M (ρ κ) (ρ lam)), hU.fine α hα, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro x hxP
    rw [realize_iff, realize_mem, realize_mem]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    have hxP' : x ∈ pKappaLambdaIn M (ρ κ) (ρ lam) := by simpa only [envCons_succ, hP] using hxP
    simp only [hxP', true_and]
  · rw [realize_ball_of_transitive hT hκM]
    intro γ hγκ
    rw [realize_all]
    intro g hgM
    rw [realize_imp, realize_isFunc hT (by simpa using hT hκM hγκ) (by simpa using hUM) hgM]
    intro hgFunc
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    refine ⟨ZFSet.sep (fun x => ∀ ξ ∈ γ, x ∈ apply g ξ) (pKappaLambdaIn M (ρ κ) (ρ lam)),
      hU.kappa_complete γ hγκ g hgM hgFunc, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro x hxP
    rw [realize_iff, realize_mem,
      realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hκM hγκ)]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    have hxP' : x ∈ pKappaLambdaIn M (ρ κ) (ρ lam) := by simpa only [envCons_succ, hP] using hxP
    simp only [hxP', true_and]
    have hfn := isFunction_of_isFunc hgFunc
    have hdom := dom_eq_of_isFunc hgFunc
    refine forall_congr' fun ξ => imp_congr_right fun hξ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    constructor
    · intro hxA
      refine ⟨apply g ξ, apply_mem_codomain hgFunc hξ, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem]
      exact ⟨pair_apply_mem hfn (hdom.symm ▸ hξ), hxA⟩
    · rintro ⟨A, _, hpair⟩
      rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem] at hpair
      exact (apply_eq_of_mem hfn hpair.1).symm ▸ hpair.2
  · rw [realize_ball_of_transitive hT hUM]
    intro A hAU
    rw [realize_all]
    intro g hgM
    rw [realize_imp, realize_isFunc hT (by simpa using hT hUM hAU) (by simpa using hlamM) hgM,
      realize_imp]
    intro hgFunc hRegR
    have hfn := isFunction_of_isFunc hgFunc
    have hdom := dom_eq_of_isFunc hgFunc
    have hreg : ∀ x ∈ A, apply g x ∈ x := fun x hxA => by
      rw [realize_ball_of_transitive hT (by simpa using hT hUM hAU)] at hRegR
      have hx := hRegR x hxA
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hlamM)] at hx
      obtain ⟨α, _, hpair⟩ := hx
      rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem] at hpair
      exact (apply_eq_of_mem hfn hpair.1).symm ▸ hpair.2
    obtain ⟨α, hα, hCU⟩ := hU.normal A hAU g hgM hgFunc hreg
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hlamM)]
    refine ⟨α, hα, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hUM)]
    refine ⟨ZFSet.sep (fun x => apply g x = α) A, hCU, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro x _
    rw [realize_iff, realize_mem, realize_and, realize_mem,
      realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hgM)]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    refine and_congr_right fun hxA => ?_
    exact ⟨fun happ => happ ▸ pair_apply_mem hfn (hdom.symm ▸ hxA),
      fun hpair => apply_eq_of_mem hfn hpair⟩

theorem realize_isNormalFineKappaCompleteUltrafilterF
    {κ lam P Q U : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hκM : ρ κ ∈ M) (hlamM : ρ lam ∈ M) (hUM : ρ U ∈ M)
    (hP : ρ P = pKappaLambdaIn M (ρ κ) (ρ lam))
    (hQ : ρ Q = TransitiveModel.powersetIn M (ρ P)) :
    Realize M (isNormalFineKappaCompleteUltrafilterF κ lam P Q U) ρ ↔
      IsNormalFineKappaCompleteUltrafilterIn M (ρ κ) (ρ lam) (ρ U) :=
  ⟨realize_isNormalFineKappaCompleteUltrafilterF_mp hκM hlamM hUM hP hQ,
   realize_isNormalFineKappaCompleteUltrafilterF_mpr hκM hlamM hUM hP hQ⟩

/-- First-order formula expressing `IsSupercompactIn M v_κ` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isSupercompactF (w κ : ℕ) : ZFFormula :=
  .and (.mem w κ)
    (.and (isRegularCardinalF w κ)
      (all ((ZFFormula.and (isOrdinal 0) (subset (κ + 1) 0)).imp
        (.ex (.and (isPKappaLambdaF (κ + 2) 1 0)
          (.ex (.and (isPowersetF 1 0)
            (.ex (isNormalFineKappaCompleteUltrafilterF (κ + 4) 3 2 1 0)))))))))

theorem realize_isSupercompactF {w κ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega.{u}) (hκM : ρ κ ∈ M) :
    Realize M (isSupercompactF w κ) ρ ↔ IsSupercompactIn M (ρ κ) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isSupercompactF, realize_and, realize_and, realize_mem, hw,
    realize_isRegularCardinalF hw hκM, realize_all]
  unfold IsSupercompactIn
  rw [and_iff_right hκM]
  refine and_congr Iff.rfl (and_congr Iff.rfl
    (forall_congr' fun lam => imp_congr_right fun hlamM => ?_))
  rw [realize_imp, realize_and, realize_isOrdinal hT hlamM,
    realize_subset hT (by simpa only [envCons_succ] using hκM)]
  simp only [envCons_zero, envCons_succ, and_imp]
  refine imp_congr_right fun _ => imp_congr_right fun _ => ?_
  rw [realize_ex]
  constructor
  · rintro ⟨P, hPM, hP, Q, hQM, hQ, U, hUM, hU⟩
    rw [realize_isPKappaLambdaF (by simpa using hκM) (by simpa using hlamM) hPM] at hP
    rw [realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hPM) hQM] at hQ
    simp only [envCons_zero, envCons_succ] at hP hQ
    rw [realize_isNormalFineKappaCompleteUltrafilterF (by simpa using hκM) (by simpa using hlamM)
      hUM (by simpa using hP) (by simpa using hQ)] at hU
    exact ⟨U, hUM, hU⟩
  · rintro ⟨U, hUM, hU⟩
    have hPM := pKappaLambdaIn_mem (M := M) hκM hlamM
    have hQM := TransitiveModel.powersetIn_mem (M := M) hPM
    refine ⟨pKappaLambdaIn M (ρ κ) lam, hPM,
      (realize_isPKappaLambdaF (by simpa using hκM) (by simpa using hlamM) hPM).mpr rfl,
      TransitiveModel.powersetIn M (pKappaLambdaIn M (ρ κ) lam), hQM,
      (realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hPM) hQM).mpr rfl,
      U, hUM, ?_⟩
    exact (realize_isNormalFineKappaCompleteUltrafilterF (by simpa using hκM) (by simpa using hlamM)
      hUM rfl rfl).mpr hU

/-- Closed first-order sentence expressing "there exists a supercompact cardinal". -/
def existsSupercompactSentence : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (isSupercompactF 1 0)))

theorem isSentence_existsSupercompactSentence : existsSupercompactSentence.IsSentence := rfl

theorem satisfies_existsSupercompactSentence :
    Satisfies M existsSupercompactSentence ↔ ∃ κ ∈ M, IsSupercompactIn M κ := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  unfold Satisfies existsSupercompactSentence
  rw [realize_ex]
  constructor
  · rintro ⟨w, hwM, hΩ, κ, hκM, hSC⟩
    rw [realize_isOmega_iff hT hwM] at hΩ
    simp only [envCons_zero] at hΩ
    rw [realize_isSupercompactF (by simpa only [envCons_succ, envCons_zero] using hΩ) hκM] at hSC
    exact ⟨κ, hκM, hSC⟩
  · rintro ⟨κ, hκM, hSC⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl, κ, hκM, ?_⟩
    exact (realize_isSupercompactF rfl hκM).mpr hSC

end TopologyByExample.Forcing
