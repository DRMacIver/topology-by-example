/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Axioms.HechlerBounding
public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Iteration.FiniteSupport.SigmaCentred
public import TopologyByExample.Forcing.NSVTower.Amalgamation
public import TopologyByExample.Forcing.NSVTower.ChainCondition
public import TopologyByExample.Forcing.NSVTower.CohenTower
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.NSVTower.Model
public import TopologyByExample.Forcing.NSVTower.Product
public import TopologyByExample.Forcing.NSVTower.Stabilise
public import TopologyByExample.Forcing.Preservation.CCCClubs

/-!
# Towers with centred posets

The statement that for some tower of length `ω₁` the poset of every club is `σ`-centred, and its
closed sentence.

This file was written by Gemini (Google's AI model) and revised by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Existence of an increasing `ω₁`-tower `A` on `ℕ` inside `M` whose NSV poset `P(A, C)` is
`σ`-centred for every club `C ⊆ ω₁^M` in `M`. -/
def ExistsSigmaCentredNSVTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A, ∃ hAM : A ∈ M, IsIncOmega1TowerIn M A ∧
    ∀ C, ∀ hCM : C ∈ M, IsClubIn M C → nsvIsSigmaCentredIn M (nsvPoset M A C hAM hCM)

/-- `ExistsSigmaCentredNSVTowerIn M` implies `ExistsNSVTowerIn M`. -/
theorem existsSigmaCentredNSVTowerIn_implies_existsNSVTowerIn
    {M : Set ZFSet.{u}} [TransitiveModel M] (h : ExistsSigmaCentredNSVTowerIn M) :
    ExistsNSVTowerIn M := by
  obtain ⟨A, hAM, hATower, hSC⟩ := h
  exact ⟨A, hAM, hATower, fun C hCM hClub => nsvIsSigmaCentredIn_implies_hasCCC (hSC C hCM hClub)⟩

/-- First-order formula asserting `(p, q) ∈ (nsvPoset M A C).le`, i.e., for `p = (F₀, F₁)` and
`q = (G₀, G₁)` in `P(A, C)`, `G₀ ⊆ F₀ ∧ G₁ ⊆ F₁`. -/
def ZFFormula.nsvLeF (p q : ℕ) : ZFFormula :=
  bex p (bex (p + 1) (bex 1 (bex 1 (.and (isPair 1 0 (p + 4))
    (bex (q + 4) (bex (q + 5) (bex 1 (bex 1 (.and (isPair 1 0 (q + 8))
      (.and (subset 1 5) (subset 0 4)))))))))))

theorem realize_nsvLeF {M : Set ZFSet.{u}} [TransitiveModel M]
    {p q : ℕ} {ρ : ℕ → ZFSet.{u}} {A₀ C p₀ q₀ : ZFSet.{u}}
    (hp : ρ p = p₀) (hq : ρ q = q₀)
    (hAM : A₀ ∈ M) (hCM : C ∈ M)
    (hpP : p₀ ∈ (nsvPoset M A₀ C hAM hCM).P)
    (hqP : q₀ ∈ (nsvPoset M A₀ C hAM hCM).P) :
    Realize M (nsvLeF p q) ρ ↔ (nsvPoset M A₀ C hAM hCM).Le p₀ q₀ := by
  have hT := TransitiveModel.trans (M := M)
  have hpM : p₀ ∈ M := hT (nsvPoset M A₀ C hAM hCM).P_mem hpP
  have hqM : q₀ ∈ M := hT (nsvPoset M A₀ C hAM hCM).P_mem hqP
  have hpM' : ρ p ∈ M := hp ▸ hpM
  have hqM' : ρ q ∈ M := hq ▸ hqM
  obtain ⟨F₀, _, F₁, _, hpEq, _⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
  obtain ⟨G₀, _, G₁, _, hqEq, _⟩ := (mem_nsvPoset_P hAM hCM).mp hqP
  have hLeRhs : (nsvPoset M A₀ C hAM hCM).Le p₀ q₀ ↔ G₀ ⊆ F₀ ∧ G₁ ⊆ F₁ := by
    rw [hpEq, hqEq]
    exact nsvPoset_le_iff hAM hCM (hpEq ▸ hpP) (hqEq ▸ hqP)
  rw [hLeRhs, nsvLeF, realize_bex_of_transitive hT hpM']
  constructor
  · rintro ⟨a, hap, ha⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hpM')] at ha
    obtain ⟨b, hbp, hb⟩ := ha
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hap)] at hb
    obtain ⟨F₀', hF₀'a, hF₀'⟩ := hb
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hbp)] at hF₀'
    obtain ⟨F₁', hF₁'b, hF₁'⟩ := hF₀'
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ] using hpM'),
      realize_bex_of_transitive hT (by simpa only [envCons_succ] using hqM')] at hF₁'
    obtain ⟨hpEq', c, hcq, hc⟩ := hF₁'
    simp only [envCons_zero, envCons_succ, hp] at hpEq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpEq'.symm.trans hpEq)
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hqM')] at hc
    obtain ⟨d, hdq, hd⟩ := hc
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hcq)] at hd
    obtain ⟨G₀', hG₀'c, hG₀'⟩ := hd
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hdq)] at hG₀'
    obtain ⟨G₁', hG₁'d, hG₁'⟩ := hG₀'
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ] using hqM'), realize_and,
      realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hT (hT hqM' hcq) hG₀'c),
      realize_subset hT (by simpa only [envCons_zero] using hT (hT hqM' hdq) hG₁'d)] at hG₁'
    obtain ⟨hqEq', hS0, hS1⟩ := hG₁'
    simp only [envCons_zero, envCons_succ, hq] at hqEq' hS0 hS1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqEq'.symm.trans hqEq)
    exact ⟨hS0, hS1⟩
  · rintro ⟨hS0, hS1⟩
    have haP : ({F₀} : ZFSet.{u}) ∈ ρ p := (hp.trans hpEq) ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    have hbP : ({F₀, F₁} : ZFSet.{u}) ∈ ρ p := (hp.trans hpEq) ▸ ZFSet.mem_pair.mpr (Or.inr rfl)
    have hcQ : ({G₀} : ZFSet.{u}) ∈ ρ q := (hq.trans hqEq) ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    have hdQ : ({G₀, G₁} : ZFSet.{u}) ∈ ρ q := (hq.trans hqEq) ▸ ZFSet.mem_pair.mpr (Or.inr rfl)
    refine ⟨{F₀}, haP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hpM')]
    refine ⟨{F₀, F₁}, hbP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hpM' haP)]
    refine ⟨F₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hpM' hbP)]
    refine ⟨F₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ] using hpM'),
      realize_bex_of_transitive hT (by simpa only [envCons_succ] using hqM')]
    refine ⟨by simpa only [envCons_succ, hp, envCons_zero] using hpEq, {G₀}, hcQ, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hqM')]
    refine ⟨{G₀, G₁}, hdQ, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hqM' hcQ)]
    refine ⟨G₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hqM' hdQ)]
    refine ⟨G₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ] using hqM'), realize_and,
      realize_subset hT (by simpa using hT (hT hqM' hcQ) (ZFSet.mem_singleton.mpr rfl)),
      realize_subset hT (by simpa using hT (hT hqM' hdQ) (ZFSet.mem_pair.mpr (Or.inr rfl)))]
    simp only [envCons_zero, envCons_succ, hq]
    exact ⟨hqEq, hS0, hS1⟩

/-- Closed first-order ZF sentence asserting `ExistsSigmaCentredNSVTowerIn`. -/
def existsSigmaCentredNSVTowerSentence : ZFFormula :=
  -- `3=w, 2=w1, 1=pw, 0=A`;
  -- inside `∀ C`: `4=w, 3=w1, 2=pw, 1=A, 0=C`;
  -- inside `∃ P`: `5=w, 4=w1, 3=pw, 2=A, 1=C, 0=P`;
  -- inside `∃ f`: `6=w, 5=w1, 4=pw, 3=A, 2=C, 1=P, 0=f`;
  -- inside `∀ n ∈ w`: `7=w, 6=w1, 5=pw, 4=A, 3=C, 2=P, 1=f, 0=n`;
  -- inside `∀ F`: `8=w, 7=w1, 6=pw, 5=A, 4=C, 3=P, 2=f, 1=n, 0=F`;
  -- inside `∃ r ∈ P`: `9=w, 8=w1, 7=pw, 6=A, 5=C, 4=P, 3=f, 2=n, 1=F, 0=r`;
  -- inside `∀ p ∈ F`: `10=w, ..., 2=F, 1=r, 0=p`.
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 2 0)
        (.ex (.and (isIncOmega1TowerF 3 1 2 0)
          (.all ((isClubF 3 0).imp
            (.ex (.and
              (.all (ZFFormula.iff (.mem 0 1) (memNSVPosetPF 6 4 5 3 2 0)))
              (.ex (.and (isFunc 1 6 0)
                (ball 6 (.all
                  ((ZFFormula.and (subset 0 3) (ZFFormula.and (nsvIsFiniteF 8 0)
                    (ball 0 (pairMemF 0 2 3)))).imp
                  (bex 3 (ball 1 (nsvLeF 1 0)))))))))))))))))))

theorem isSentence_existsSigmaCentredNSVTowerSentence :
    existsSigmaCentredNSVTowerSentence.IsSentence := by
  have h0 : (isOmega 0).freeBound ≤ 1 := by decide
  have h1 : (isCardSuccF 1 0).freeBound ≤ 2 := by decide
  have h2 : (isPowersetF 2 0).freeBound ≤ 3 := by decide
  have h3 : (isIncOmega1TowerF 3 1 2 0).freeBound ≤ 4 := by decide
  have h4 : (isClubF 3 0).freeBound ≤ 5 := by decide
  have h5 : (memNSVPosetPF 6 4 5 3 2 0).freeBound ≤ 7 := by decide
  have h6 : (isFunc 1 6 0).freeBound ≤ 7 := by decide
  have h7 : (subset 0 3).freeBound ≤ 9 := by decide
  have h8 : (nsvIsFiniteF 8 0).freeBound ≤ 9 := by decide
  have h9 : (pairMemF 0 2 3).freeBound ≤ 10 := by decide
  have h10 : (nsvLeF 1 0).freeBound ≤ 11 := by decide
  unfold IsSentence existsSigmaCentredNSVTowerSentence
  simp only [ZFFormula.all, ZFFormula.imp, ZFFormula.iff, ZFFormula.ball, ZFFormula.bex, freeBound]
  omega

theorem satisfies_existsSigmaCentredNSVTowerSentence {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M existsSigmaCentredNSVTowerSentence ↔ ExistsSigmaCentredNSVTowerIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies existsSigmaCentredNSVTowerSentence ExistsSigmaCentredNSVTowerIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, pw, hpwM, hPW', A, hAM, hTower, hAllC⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hW) hpwM] at hPW'
    simp only [envCons_zero, envCons_succ] at hPW'; subst hPW'
    rw [realize_isIncOmega1TowerF (w := 3) (pw := 1) (w1 := 2) (A := 0) rfl rfl rfl hAM] at hTower
    rw [realize_all] at hAllC
    refine ⟨A, hAM, hTower, fun C hCM hClub => ?_⟩
    have hC := hAllC C hCM
    rw [realize_imp, realize_isClubF (w1 := 3) (C := 0) rfl hCM] at hC
    obtain ⟨P, hPM, hPEq, f, hfM, hfFunc, hCent⟩ := hC hClub
    have hPeq : P = (nsvPoset M A C hAM hCM).P := by
      ext p
      rw [realize_all] at hPEq
      constructor
      · intro hp
        have h1 := hPEq p (hT hPM hp)
        rw [realize_iff, realize_mem,
          realize_memNSVPosetPF (w := 6) (pw := 4) (w1 := 5) (A := 3) (C := 2) (p := 0)
            rfl rfl rfl hAM hCM (hT hPM hp) hTower.1] at h1
        exact h1.mp hp
      · intro hp
        have hpM : p ∈ M := hT (nsvPoset M A C hAM hCM).P_mem hp
        have h1 := hPEq p hpM
        rw [realize_iff, realize_mem,
          realize_memNSVPosetPF (w := 6) (pw := 4) (w1 := 5) (A := 3) (C := 2) (p := 0)
            rfl rfl rfl hAM hCM hpM hTower.1] at h1
        exact h1.mpr hp
    subst hPeq
    rw [realize_isFunc hT hPM (by simpa only [envCons_succ, envCons_zero] using hW) hfM] at hfFunc
    simp only [envCons_zero, envCons_succ] at hfFunc
    rw [realize_ball_of_transitive hT (by simpa using hW)] at hCent
    refine ⟨f, hfM, hfFunc, fun n hnW F hFFin hAllF => ?_⟩
    obtain ⟨hFM, hFSub, hFFin'⟩ := (mem_finSubsetsIn (nsvPoset M A C hAM hCM).P_mem).mp hFFin
    have hCn := hCent n hnW
    rw [realize_all] at hCn
    have hCF := hCn F hFM
    rw [realize_imp, realize_and, realize_subset hT hFM, realize_and,
      realize_nsvIsFiniteF (w := 8) (F := 0) rfl hFM,
      realize_ball_of_transitive hT hFM,
      realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hPM)] at hCF
    have hHyp : F ⊆ (nsvPoset M A C hAM hCM).P ∧ IsFiniteIn M F ∧
        ∀ p ∈ F, Realize M (pairMemF 0 2 3) (envCons p (envCons F (envCons n (envCons f
          (envCons (nsvPoset M A C hAM hCM).P (envCons C (envCons A
            (envCons (TransitiveModel.powersetIn M ZFSet.omega)
              (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅))))))))))) :=
      ⟨hFSub, hFFin', fun p hp => by
        rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hfM)]
        exact hAllF p hp⟩
    obtain ⟨r, hrP, hrBall⟩ := hCF hHyp
    rw [realize_ball_of_transitive hT (by simpa using hFM)] at hrBall
    refine ⟨r, hrP, fun p hp => ?_⟩
    have hle := hrBall p hp
    rwa [realize_nsvLeF (p := 1) (q := 0) rfl rfl hAM hCM hrP (hFSub hp)] at hle
  · rintro ⟨A, hAM, hTower, hAllC⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hW) hPW).mpr rfl,
      A, hAM,
      (realize_isIncOmega1TowerF (w := 3) (pw := 1) (w1 := 2) (A := 0) rfl rfl rfl hAM).mpr hTower,
      ?_⟩
    rw [realize_all]
    intro C hCM
    rw [realize_imp, realize_isClubF (w1 := 3) (C := 0) rfl hCM]
    intro hClub
    obtain ⟨f, hfM, hfFunc, hCent⟩ := hAllC C hCM hClub
    let P := (nsvPoset M A C hAM hCM).P
    have hPM : P ∈ M := (nsvPoset M A C hAM hCM).P_mem
    refine ⟨P, hPM, ?_, f, hfM, ?_, ?_⟩
    · rw [realize_all]
      intro p hpM
      rw [realize_iff, realize_mem,
        realize_memNSVPosetPF (w := 6) (pw := 4) (w1 := 5) (A := 3) (C := 2) (p := 0)
          rfl rfl rfl hAM hCM hpM hTower.1]
      exact Iff.rfl
    · rw [realize_isFunc hT hPM (by simpa only [envCons_succ, envCons_zero] using hW) hfM]
      exact hfFunc
    · rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hW)]
      intro n hnW
      rw [realize_all]
      intro F hFM
      rw [realize_imp, realize_and, realize_subset hT hFM, realize_and,
        realize_nsvIsFiniteF (w := 8) (F := 0) rfl hFM,
        realize_ball_of_transitive hT hFM,
        realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hPM)]
      rintro ⟨hFSub, hFFin', hAllF⟩
      have hFFin : F ∈ finSubsetsIn M P :=
        (mem_finSubsetsIn hPM).mpr ⟨hFM, hFSub, hFFin'⟩
      obtain ⟨r, hrP, hrLe⟩ := hCent n hnW F hFFin fun p hp => by
        have h1 := hAllF p hp
        rwa [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hfM)] at h1
      refine ⟨r, hrP, ?_⟩
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hFM)]
      intro p hp
      rw [realize_nsvLeF (p := 1) (q := 0) rfl rfl hAM hCM hrP (hFSub hp)]
      exact hrLe p hp

end

end TopologyByExample.Forcing
