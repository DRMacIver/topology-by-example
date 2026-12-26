/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Product.Extension
public import TopologyByExample.Forcing.Examples.NSVGammaNModel
public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# Model 6b: `ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠 + ExistsSigmaCentredNSVTower`

This file proves the relative consistency of the joint axiom profile for Model 6b (needed for
the Bucket 11 Suslin + NSV compacta):

1. **Formalized axiom and first-order sentence** (`ExistsSigmaCentredNSVTowerIn`,
   `existsSigmaCentredNSVTowerSentence`):
   existence of an increasing `ω₁`-tower `A` on `ℕ` such that every NSV poset `P(A, C)` over a
   club `C ⊆ ω₁` is `σ`-centred (`nsvIsSigmaCentredIn`), together with `isSentence` and
   `satisfies_iff`.
2. **Product forcing commutativity & Souslin-tree preservation for `nsvProdPoset`**
   (`nsvProdPoset_preserves_binarySouslinTree`):
   After adding one Cohen real `c` over `M₀ ⊨ GCH + ⋄` (carrying a normal binary Souslin tree `T₀`
   and an increasing `ω₁`-tower `B`), the finite-support NSV product `Q = nsvProdPoset M₀ M₁`
   preserves `T₀` as a binary Souslin tree. The proof reduces `HasCCC M₁ (Q × T₀)` via
   `ccc_countable_approx` to `HasCCC M₁[G_T] Q` for every `M₁`-generic branch `G_T` of `T₀`,
   commutes the extensions `M₀[c][G_T] = M₀[G_T][c]`, and invokes `nsvProdPoset_hasCCC` directly
   over `M₀[G_T]`.
3. **Model 6b** (`exists_ctm_model6b_st_ma_sigma_centred_nsv`):
   Over `M₂ = M₁[H]` (which satisfies `2^{ℵ₁} = ℵ₂`, preserves `T₀`, and makes every ground-model
   club poset `nsvPoset M₂ A C₀` `σ`-centred), forcing with a length-`ω₂` finite-support iteration
   of `σ`-centred posets of size `≤ ℵ₁` yields a CTM `M₆b` satisfying
   `ExistsBinarySouslinTreeIn`, `MartinAxiomSigmaCentredIn`, `¬ CHIn`, `ContinuumEqAleph2In`,
   `PowerAleph1EqContinuumIn`, and `ExistsSigmaCentredNSVTowerIn`.

This file was written by Gemini (Google's AI model) and revised by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ## Section 1: `ExistsSigmaCentredNSVTowerIn` and its first-order sentence -/

section SigmaCentredNSVTowerSentence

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
    obtain ⟨hFM, hFSub, hFFin'⟩ := (mem_nsvFinSubsetsIn (nsvPoset M A C hAM hCM).P_mem).mp hFFin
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
      have hFFin : F ∈ nsvFinSubsetsIn M P :=
        (mem_nsvFinSubsetsIn hPM).mpr ⟨hFM, hFSub, hFFin'⟩
      obtain ⟨r, hrP, hrLe⟩ := hCent n hnW F hFFin fun p hp => by
        have h1 := hAllF p hp
        rwa [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hfM)] at h1
      refine ⟨r, hrP, ?_⟩
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hFM)]
      intro p hp
      rw [realize_nsvLeF (p := 1) (q := 0) rfl rfl hAM hCM hrP (hFSub hp)]
      exact hrLe p hp

end SigmaCentredNSVTowerSentence

/-! ## Section 2: Minimality of generic extensions and product-forcing commutativity -/

section GenericExtensionMinimalityAndProductComm

/-- If `p ∈ M` is a function with finite domain in `M`, then `p` itself is finite in `M`. -/
private theorem isFiniteIn_of_isFunction_dom_finite {M : Set ZFSet.{u}} [TransitiveModel M]
    {p : ZFSet.{u}} (hpM : p ∈ M) (hpFn : IsFunction p) (hpFin : IsFiniteIn M (dom p)) :
    IsFiniteIn M p := by
  obtain ⟨n, hnW, hDomInj⟩ := (isFiniteIn_iff_exists_hasInjectionIn_omega (dom_mem hpM)).mp hpFin
  have hnM : n ∈ M := TransitiveModel.trans TransitiveModel.omega_mem hnW
  let π := ZFSet.sep (fun pr => ∃ x ∈ dom p, ∃ y ∈ ran p,
      ZFSet.pair x y ∈ p ∧ pr = ZFSet.pair (ZFSet.pair x y) x)
    (ZFSet.prod p (dom p))
  have hπM : π ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ y ∈ ρ 2, ∃ z ∈ ρ 3, z = ZFSet.pair x y ∧ ρ 0 = ZFSet.pair z x) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 0 2 3))))
    have hD1 := hRaw.toDefinable1 (M := M) [dom p, ran p, p] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact dom_mem hpM
      · exact ran_mem hpM
      · exact hpM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨x, hx, y, hy, z, hzp, hzEq, hEq⟩ => ⟨x, hx, y, hy, hzEq ▸ hzp, hzEq ▸ hEq⟩,
        fun ⟨x, hx, y, hy, hxy, hEq⟩ => ⟨x, hx, y, hy, ZFSet.pair x y, hxy, rfl, hEq⟩⟩)
      (TransitiveModel.prod_mem hpM (dom_mem hpM))
  have hπInj : HasInjectionIn M p (dom p) := by
    refine ⟨π, hπM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ x _ h1 h2 => ?_⟩
    · obtain ⟨x, y, rfl⟩ := hpFn.1 z hz
      have hx : x ∈ dom p := mem_dom.mpr ⟨y, hz⟩
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hx⟩,
        x, hx, y, mem_ran.mpr ⟨x, hz⟩, hz, rfl⟩, fun x' hx' => ?_⟩
      obtain ⟨_, x₁, _, y₁, _, _, hEq⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨hPair, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (ZFSet.pair_inj.mp hPair).1.symm
    · obtain ⟨_, x₁, _, y₁, _, hxy₁, hEq1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, x₂, _, y₂, _, hxy₂, hEq2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      rw [hpFn.2 x y₁ y₂ hxy₁ hxy₂]
  exact (isFiniteIn_iff_exists_hasInjectionIn_omega hpM).mpr
    ⟨n, hnW, hasInjectionIn_trans hpM (dom_mem hpM) hnM hπInj hDomInj⟩

/-- `Add(ω, 1)` is absolute between transitive models `M₀ ⊆ M₀'`. -/
theorem cohenPoset_one_eq_of_subset {M₀ M₀' : Set ZFSet.{u}}
    [TransitiveModel M₀] [TransitiveModel M₀'] (hSub : M₀ ⊆ M₀') :
    let h1₀ : zfNat.{u} 1 ∈ M₀ :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
    let h1' : zfNat.{u} 1 ∈ M₀' :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
    (cohenPoset M₀ (zfNat 1) h1₀).P = (cohenPoset M₀' (zfNat 1) h1').P ∧
    (cohenPoset M₀ (zfNat 1) h1₀).le = (cohenPoset M₀' (zfNat 1) h1').le ∧
    (cohenPoset M₀ (zfNat 1) h1₀).one = (cohenPoset M₀' (zfNat 1) h1').one := by
  intro h1₀ h1'
  have h2₀ : zfNat.{u} 2 ∈ M₀ := TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h1W₀ : ZFSet.prod (zfNat.{u} 1) ZFSet.omega ∈ M₀ :=
    TransitiveModel.prod_mem h1₀ TransitiveModel.omega_mem
  have hDomM₀ : ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) ∈ M₀ :=
    TransitiveModel.prod_mem h1W₀ h2₀
  have hPEq : (cohenPoset M₀ (zfNat 1) h1₀).P = (cohenPoset M₀' (zfNat 1) h1').P := by
    ext p
    rw [mem_cohenPoset_P h1₀, mem_cohenPoset_P h1']
    constructor
    · rintro ⟨hpM₀, hpSub, hpFn, hpFin⟩
      refine ⟨hSub hpM₀, hpSub, hpFn, ?_⟩
      have hFinMem : dom p ∈ nsvFinSubsetsIn M₀ (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) :=
        (mem_nsvFinSubsetsIn h1W₀).mpr
          ⟨dom_mem hpM₀, fun x hx =>
            let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpSub hy)).1, hpFin⟩
      rw [← nsvFinSubsetsIn_eq_of_subset hSub h1W₀] at hFinMem
      exact ((mem_nsvFinSubsetsIn (hSub h1W₀)).mp hFinMem).2.2
    · rintro ⟨hpM', hpSub, hpFn, hpFin⟩
      have hpFin' : IsFiniteIn M₀' p := isFiniteIn_of_isFunction_dom_finite hpM' hpFn hpFin
      have hpMem : p ∈ nsvFinSubsetsIn M₀'
          (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
        (mem_nsvFinSubsetsIn (hSub hDomM₀)).mpr ⟨hpM', hpSub, hpFin'⟩
      rw [nsvFinSubsetsIn_eq_of_subset hSub hDomM₀] at hpMem
      have hpM₀ : p ∈ M₀ := ((mem_nsvFinSubsetsIn hDomM₀).mp hpMem).1
      have hDomMem : dom p ∈ nsvFinSubsetsIn M₀' (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) :=
        (mem_nsvFinSubsetsIn (hSub h1W₀)).mpr
          ⟨dom_mem hpM', fun x hx =>
            let ⟨y, hy⟩ := mem_dom.mp hx; (ZFSet.pair_mem_prod.mp (hpSub hy)).1, hpFin⟩
      rw [nsvFinSubsetsIn_eq_of_subset hSub h1W₀] at hDomMem
      exact ⟨hpM₀, hpSub, hpFn, ((mem_nsvFinSubsetsIn h1W₀).mp hDomMem).2.2⟩
  refine ⟨hPEq, ?_, rfl⟩
  have hPEq' : finPartialFunsIn M₀ (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) =
      finPartialFunsIn M₀' (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) := hPEq
  ext pr
  simp only [cohenPoset, ZFSet.mem_sep, hPEq']

/-- **Product Forcing Commutativity:** given forcing posets `P, Q` in `M₀`, an `M₀`-generic `G₁`
for `P` yielding `M₁ = M₀[G₁]`, a poset `Q₁` in `M₁` with the same underlying `(P, le, one)` as
`Q`, an `M₁`-generic `G₂` for `Q₁`, and a poset `P'` in `M₀' = M₀[G₂]` with the same `(P, le, one)`
as `P`: `G₂` is `M₀`-generic for `Q`, `G₁` is `M₀'`-generic for `P'`, and the two iterated
extensions coincide (`M₀[G₁][G₂] = M₀[G₂][G₁]`). -/
theorem prod_generic_comm (M₀ : CTM.{u})
    (P Q : ForcingPoset M₀.carrier)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric P G₁)
    (Q₁ : ForcingPoset (M₀.extend P hG₁).carrier)
    (hQ₁P : Q₁.P = Q.P) (hQ₁le : Q₁.le = Q.le) (hQ₁one : Q₁.one = Q.one)
    {G₂ : Set ZFSet.{u}} (hG₂ : IsGeneric Q₁ G₂) :
    ∃ (hG₂₀ : IsGeneric Q G₂),
      ∀ (P' : ForcingPoset (M₀.extend Q hG₂₀).carrier),
        P'.P = P.P → P'.le = P.le → P'.one = P.one →
        ∃ (hG₁' : IsGeneric P' G₁),
          ((M₀.extend P hG₁).extend Q₁ hG₂).carrier =
            ((M₀.extend Q hG₂₀).extend P' hG₁').carrier := by
  have he : Q₁ = Q.after hG₁ := ForcingPoset.ext hQ₁P hQ₁le hQ₁one
  subst Q₁
  obtain ⟨hG₂₀, hG₁', he⟩ := Product.commute hG₁ hG₂
  refine ⟨hG₂₀, fun P' hp hl ho ↦ ?_⟩
  have he' : P' = P.after hG₂₀ := ForcingPoset.ext hp hl ho
  subst P'
  exact ⟨hG₁', he⟩

end GenericExtensionMinimalityAndProductComm

/-! ## Section 3: `nsvProdPoset` preserves every ground-model binary Souslin tree -/

section NSVProdPreservesBinarySouslinTree

/-- Any countable forcing poset in `M` is `σ`-centred in `M` (partition into singletons). -/
theorem isSigmaCentredIn_of_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hCnt : IsCountableIn M poset.P) :
    IsSigmaCentredIn M poset := by
  let 𝒞 := ZFSet.sep (fun s => ∃ p ∈ poset.P, s = ({p} : ZFSet.{u}))
    (TransitiveModel.powersetIn M poset.P)
  have h𝒞M : 𝒞 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, p ∈ ρ 0 ∧ ∀ z ∈ ρ 0, z = p) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.eq 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨p, hp, hpm, hall⟩ => ⟨p, hp, ZFSet.ext fun z =>
          ⟨fun hz => ZFSet.mem_singleton.mpr (hall z hz),
           fun hz => ZFSet.mem_singleton.mp hz ▸ hpm⟩⟩,
        fun ⟨p, hp, hEq⟩ => ⟨p, hp, hEq ▸ ZFSet.mem_singleton.mpr rfl,
          fun z hz => ZFSet.mem_singleton.mp (hEq ▸ hz)⟩⟩)
      (TransitiveModel.powersetIn_mem poset.P_mem)
  have h𝒞Cnt : IsCountableIn M 𝒞 := by
    obtain ⟨f, hfM, hfFunc, hfInj⟩ := hCnt
    let g := ZFSet.sep (fun pr => ∃ p ∈ poset.P, ∃ n ∈ ZFSet.omega,
        ZFSet.pair p n ∈ f ∧ pr = ZFSet.pair ({p} : ZFSet.{u}) n)
      (ZFSet.prod 𝒞 ZFSet.omega)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ n ∈ ρ 2, ZFSet.pair p n ∈ ρ 3 ∧
            ∃ s ∈ ρ 4, p ∈ s ∧ (∀ z ∈ s, z = p) ∧ ρ 0 = ZFSet.pair s n) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
          (PureDelta0.bex 6 ((PureDelta0.mem 2 0).and
            ((PureDelta0.ball 0 (PureDelta0.eq 0 3)).and (PureDelta0.isPair 0 1 3))))))
      have hD1 := hRaw.toDefinable1 (M := M) [poset.P, ZFSet.omega, f, 𝒞] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact poset.P_mem
        · exact TransitiveModel.omega_mem
        · exact hfM
        · exact h𝒞M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
        constructor
        · rintro ⟨p, hp, n, hn, hpn, s, _, hps, hall, hEq⟩
          have hsEq : s = {p} := ZFSet.ext fun z =>
            ⟨fun hz => ZFSet.mem_singleton.mpr (hall z hz),
             fun hz => ZFSet.mem_singleton.mp hz ▸ hps⟩
          exact ⟨p, hp, n, hn, hpn, hsEq ▸ hEq⟩
        · rintro ⟨p, hp, n, hn, hpn, hEq⟩
          have hsC : ({p} : ZFSet.{u}) ∈ 𝒞 := ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
              ⟨TransitiveModel.singleton_mem (TransitiveModel.trans poset.P_mem hp),
               fun z hz => ZFSet.mem_singleton.mp hz ▸ hp⟩, p, hp, rfl⟩
          exact ⟨p, hp, n, hn, hpn, {p}, hsC, ZFSet.mem_singleton.mpr rfl,
            fun z hz => ZFSet.mem_singleton.mp hz, hEq⟩)
        (TransitiveModel.prod_mem h𝒞M TransitiveModel.omega_mem)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun s₁ _ s₂ _ n _ h1 h2 => ?_⟩
    · obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨n, hpn, hU⟩ := hfFunc.2 p hp
      have hnW := (ZFSet.pair_mem_prod.mp (hfFunc.1 hpn)).2
      refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hnW⟩, p, hp, n, hnW, hpn, rfl⟩,
        fun n' hn' => ?_⟩
      obtain ⟨_, p', _, _, _, hp'n', hEq⟩ := ZFSet.mem_sep.mp hn'
      obtain ⟨hSing, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hpp' : p' = p := ZFSet.mem_singleton.mp (hSing ▸ ZFSet.mem_singleton.mpr rfl)
      exact hU n' (hpp' ▸ hp'n')
    · obtain ⟨_, p₁, hp₁, _, hnW, hp₁n, hEq1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, p₂, hp₂, _, _, hp₂n, hEq2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      rw [hfInj p₁ hp₁ p₂ hp₂ n hnW hp₁n hp₂n]
  refine ⟨𝒞, h𝒞M, h𝒞Cnt, fun s hs => ?_, fun p hp => ?_⟩
  · obtain ⟨_, p, hp, rfl⟩ := ZFSet.mem_sep.mp hs
    refine ⟨fun z hz => ZFSet.mem_singleton.mp hz ▸ hp, fun F _ hFSub _ =>
      ⟨p, hp, fun q hq => (ZFSet.mem_singleton.mp (hFSub hq)) ▸ poset.le_refl p hp⟩⟩
  · refine ⟨{p}, ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨TransitiveModel.singleton_mem (TransitiveModel.trans poset.P_mem hp),
       fun z hz => ZFSet.mem_singleton.mp hz ▸ hp⟩, p, hp, rfl⟩, ZFSet.mem_singleton.mpr rfl⟩

/-- Adding a single Cohen real (`Add(ω, 1)`) preserves any normal binary Souslin tree. -/
theorem cohenPoset_one_preserves_binarySouslinTree (M₀ : CTM.{u})
    {T₀ : ZFSet.{u}} (hT₀M : T₀ ∈ M₀.carrier) (hST₀ : IsBinarySouslinTreeIn M₀.carrier T₀)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc) :
    IsBinarySouslinTreeIn (M₀.extend _ hGc).carrier T₀ := by
  have : TransitiveModel M₀.carrier := M₀.model
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCnt : IsCountableIn M₀.carrier poset.P := by
    have hProd : IsCountableIn M₀.carrier
        (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
      isCountableIn_prod
        (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
        (isCountableIn_prod h1NatM TransitiveModel.omega_mem
          (hasInjectionIn_of_subset h1NatM (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 1)))
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun _ h => h))
        (hasInjectionIn_of_subset
          (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
    have hFinCnt : IsCountableIn M₀.carrier
        (nsvFinSubsetsIn M₀.carrier
          (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2))) :=
      isCountableIn_nsvFinSubsetsIn
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem)
          (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)))
        hProd
    have hDomP : ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) ∈
        M₀.carrier :=
      TransitiveModel.prod_mem (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    refine isCountableIn_of_subset poset.P_mem (nsvFinSubsetsIn_mem hDomP) (fun p hp => ?_) hFinCnt
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P h1NatM).mp hp
    exact (mem_nsvFinSubsetsIn hDomP).mpr
      ⟨hpM, hpSub, isFiniteIn_of_isFunction_dom_finite hpM hpFn hpFin⟩
  exact b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M₀ poset hT₀M hST₀
    (b3_prod_hasCCC_of_sigmaCentred poset (b3SouslinTreePoset T₀ hT₀M hST₀)
      (isSigmaCentredIn_of_isCountableIn poset hCnt) (b3SouslinTreePoset_hasCCC T₀ hT₀M hST₀))
    hGc

/-- Helper: in `b3SouslinTreePoset T`, compatibility is equivalent to `⊆`-comparability. -/
private theorem souslin_compat_iff_comparable {M : Set ZFSet.{u}} [TransitiveModel M]
    {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}}
    (hs : s ∈ T) (ht : t ∈ T) :
    (b3SouslinTreePoset T hTM hST).Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
  constructor
  · rintro ⟨u, huT, hus, hut⟩
    have hsu : s ⊆ u := ((b3SouslinTreePoset_le_iff hTM hST).mp hus).2.2
    have htu : t ⊆ u := ((b3SouslinTreePoset_le_iff hTM hST).mp hut).2.2
    obtain ⟨α, hα1, hsF⟩ := hST.1 s hs
    obtain ⟨β, hβ1, htF⟩ := hST.1 t ht
    obtain ⟨γ, _, huF⟩ := hST.1 u huT
    have h1Ord := isOrdinal_aleph1In (M := M)
    rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hα1) (h1Ord.mem hβ1) with hlt | rfl | hgt
    · refine Or.inl fun z hz => ?_
      obtain ⟨ξ, hξα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      have hξβ : ξ ∈ β := (h1Ord.mem hβ1).isTransitive _ hlt hξα
      obtain ⟨b', hξb', _⟩ := htF.2 ξ hξβ
      have hbEq : b = b' := (isFunction_of_isFunc huF).2 ξ b b' (hsu hz) (htu hξb')
      exact hbEq ▸ hξb'
    · refine Or.inl fun z hz => ?_
      obtain ⟨ξ, hξα, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      obtain ⟨b', hξb', _⟩ := htF.2 ξ hξα
      have hbEq : b = b' := (isFunction_of_isFunc huF).2 ξ b b' (hsu hz) (htu hξb')
      exact hbEq ▸ hξb'
    · refine Or.inr fun z hz => ?_
      obtain ⟨ξ, hξβ, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hz)
      have hξα : ξ ∈ α := (h1Ord.mem hα1).isTransitive _ hgt hξβ
      obtain ⟨b', hξb', _⟩ := hsF.2 ξ hξα
      have hbEq : b = b' := (isFunction_of_isFunc huF).2 ξ b b' (htu hz) (hsu hξb')
      exact hbEq ▸ hξb'
  · rintro (hst | hts)
    · exact ⟨t, ht, (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨ht, hs, hst⟩,
        (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨ht, ht, fun _ h => h⟩⟩
    · exact ⟨s, hs, (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨hs, hs, fun _ h => h⟩,
        (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨hs, ht, hts⟩⟩

private def prodSlice (Q_P T A t : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x => ∃ q ∈ Q_P, ∃ s ∈ T, x = ZFSet.pair q s ∧ (s ⊆ t ∨ t ⊆ s)) A

private theorem prodSlice_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {Q_P T A t : ZFSet.{u}} (hQM : Q_P ∈ M) (hTM : T ∈ M) (hAM : A ∈ M) (htM : t ∈ M) :
    prodSlice Q_P T A t ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ q ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair q s ∧ (s ⊆ ρ 3 ∨ ρ 3 ⊆ s)) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.subset 0 5).or (PureDelta0.subset 5 0))))
  have hD1 := hRaw.toDefinable1 (M := M) [Q_P, T, t] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) hAM

private theorem prod_ccc_D_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {Q_P T A : ZFSet.{u}} (hQM : Q_P ∈ M) (hTM : T ∈ M) (hAM : A ∈ M) :
    ZFSet.sep (fun t => IsCountableIn M (prodSlice Q_P T A t)) T ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ x ∈ ρ 2, (∃ q ∈ ρ 3, ∃ s ∈ ρ 4, x = ZFSet.pair q s ∧ (s ⊆ ρ 1 ∨ ρ 1 ⊆ s)) →
        ∃ n ∈ ρ 5, ZFSet.pair x n ∈ ρ 0) ∧
      (∀ x₁ ∈ ρ 2, ∀ x₂ ∈ ρ 2, ∀ n ∈ ρ 5,
        ZFSet.pair x₁ n ∈ ρ 0 → ZFSet.pair x₂ n ∈ ρ 0 → x₁ = x₂)) :=
    (PureDelta0.ball 2 ((PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.subset 0 4).or (PureDelta0.subset 4 0))))).imp
        (PureDelta0.bex 6 (PureDelta0.pair_mem 1 0 2)))).and
    (PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 7
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1))))))
  have hD2 : DefinablePred M (fun η =>
      (∀ x ∈ A, (∃ q ∈ Q_P, ∃ s ∈ T, x = ZFSet.pair q s ∧ (s ⊆ η 1 ∨ η 1 ⊆ s)) →
        ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ η 0) ∧
      (∀ x₁ ∈ A, ∀ x₂ ∈ A, ∀ n ∈ ZFSet.omega,
        ZFSet.pair x₁ n ∈ η 0 → ZFSet.pair x₂ n ∈ η 0 → x₁ = x₂)) := by
    have hSpec := (PureDelta0.toDefinablePred (M := M) hRaw).reindex
      (fun | 0 => 4 | 1 => 5 | 2 => 0 | 3 => 1 | 4 => 2 | _ => 3)
    exact ((((hSpec.spec hAM).spec hQM).spec hTM).spec hW).of_iff fun η _ => by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
  have hD1 : Definable1 M (fun t => IsCountableIn M (prodSlice Q_P T A t)) :=
    hD2.ex.of_iff fun η hη => by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨f, hfM, hCov, hInj⟩
        let Sl := prodSlice Q_P T A (η 0)
        have hSlM : Sl ∈ M := prodSlice_mem hQM hTM hAM (hη 0)
        let g := ZFSet.sep (fun pr => ∃ x ∈ Sl, ∃ n ∈ ZFSet.omega,
            pr = ZFSet.pair x n ∧ ZFSet.pair x n ∈ f ∧ ∀ m ∈ n, ZFSet.pair x m ∉ f)
          (ZFSet.prod Sl ZFSet.omega)
        have hgM : g ∈ M := by
          have hRawG : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ x ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair x n ∧ ZFSet.pair x n ∈ ρ 3 ∧
                ∀ m ∈ n, ZFSet.pair x m ∉ ρ 3) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              ((PureDelta0.pair_mem 1 0 5).and
                (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 6).not))))
          have hDG := hRawG.toDefinable1 (M := M) [Sl, ZFSet.omega, f] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl <;> assumption)
          exact TransitiveModel.sep_mem_of_definable (hDG.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]) (TransitiveModel.prod_mem hSlM hW)
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ n hnW h1 h2 => ?_⟩
        · obtain ⟨hxA, hxIn⟩ := ZFSet.mem_sep.mp hx
          let S : Set Ordinal.{u} :=
            { o | ∃ n ∈ ZFSet.omega, o = n.rank ∧ ZFSet.pair x n ∈ f }
          have hSne : S.Nonempty := by
            obtain ⟨n, hnW, hxn⟩ := hCov x hxA hxIn
            exact ⟨n.rank, n, hnW, rfl, hxn⟩
          obtain ⟨n₀, hn₀W, hn₀r, hxn₀⟩ :=
            WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
          have hMin : ∀ m ∈ n₀, ZFSet.pair x m ∉ f := fun m hm hxm =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨m, isOrdinal_omega.isTransitive _ hn₀W hm, rfl, hxm⟩
              (hn₀r ▸ ZFSet.rank_lt_of_mem hm)
          refine ⟨n₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hn₀W⟩,
            x, hx, n₀, hn₀W, rfl, hxn₀, hMin⟩, fun n₁ hn₁ => ?_⟩
          obtain ⟨_, _, _, _, hn₁W, hEq, hxn₁, hMin₁⟩ := ZFSet.mem_sep.mp hn₁
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn₁W)
              (isOrdinal_omega.mem hn₀W) with hlt | hEq' | hgt
          · exact (hMin n₁ hlt hxn₁).elim
          · exact hEq'
          · exact (hMin₁ n₀ hgt hxn₀).elim
        · obtain ⟨_, _, _, _, _, hEq1, h1f, _⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨_, _, _, _, _, hEq2, h2f, _⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
          exact hInj x₁ (ZFSet.mem_sep.mp hx₁).1 x₂ (ZFSet.mem_sep.mp hx₂).1 n hnW h1f h2f
      · rintro ⟨f, hfM, hfFunc, hfInj⟩
        refine ⟨f, hfM, fun x hxA hxIn => ?_, fun x₁ hx₁ x₂ hx₂ n hnW h1 h2 => ?_⟩
        · have hxS : x ∈ prodSlice Q_P T A (η 0) := ZFSet.mem_sep.mpr ⟨hxA, hxIn⟩
          obtain ⟨n, hxn, _⟩ := hfFunc.2 x hxS
          exact ⟨n, (ZFSet.pair_mem_prod.mp (hfFunc.1 hxn)).2, hxn⟩
        · exact hfInj x₁ (ZFSet.pair_mem_prod.mp (hfFunc.1 h1)).1
            x₂ (ZFSet.pair_mem_prod.mp (hfFunc.1 h2)).1 n hnW h1 h2
  exact TransitiveModel.sep_mem_of_definable hD1 hTM

private theorem prod_ccc_ground_cover (M₁ : CTM.{u}) (poset : ForcingPoset M₁.carrier)
    (hCCC : HasCCC M₁.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {B AG : ZFSet.{u}} (hBM : B ∈ M₁.carrier)
    (hAGMG : AG ∈ (M₁.extend poset hG).carrier) (hAGSub : AG ⊆ B)
    (hAGCnt : IsCountableIn (M₁.extend poset hG).carrier AG) :
    ∃ S ∈ M₁.carrier, IsCountableIn M₁.carrier S ∧ AG ⊆ S := by
  have : TransitiveModel M₁.carrier := M₁.model
  let MG := M₁.extend poset hG
  have : TransitiveModel MG.carrier := MG.model
  have hSubG : M₁.carrier ⊆ MG.carrier := subset_genericExtension poset hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M₁.carrier := TransitiveModel.omega_mem
  by_cases hAGne : ∃ q₀, q₀ ∈ AG
  · obtain ⟨q₀, hq₀AG⟩ := hAGne
    have hq₀B : q₀ ∈ B := hAGSub hq₀AG
    obtain ⟨g, hgMG, hgFunc, hgInj⟩ := hAGCnt
    let h := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ q ∈ B,
        pr = ZFSet.pair n q ∧
        ((q ∈ AG ∧ ZFSet.pair q n ∈ g) ∨
         (q = q₀ ∧ ∀ q' ∈ AG, ZFSet.pair q' n ∉ g))) (ZFSet.prod ZFSet.omega B)
    have hhMG : h ∈ MG.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair n q ∧
            ((q ∈ ρ 3 ∧ ZFSet.pair q n ∈ ρ 4) ∨
             (q = ρ 5 ∧ ∀ q' ∈ ρ 3, ZFSet.pair q' n ∉ ρ 4))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (((PureDelta0.mem 0 5).and (PureDelta0.pair_mem 0 1 6)).or
           ((PureDelta0.eq 0 7).and (PureDelta0.ball 5 (PureDelta0.pair_mem 0 2 7).not)))))
      have hD1 := hRaw.toDefinable1 (M := MG.carrier) [ZFSet.omega, B, AG, g, q₀]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact TransitiveModel.omega_mem
          · exact hSubG hBM
          · exact hAGMG
          · exact hgMG
          · exact TransitiveModel.trans hAGMG hq₀AG)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ])
        (TransitiveModel.prod_mem TransitiveModel.omega_mem (hSubG hBM))
    have hhFunc : ZFSet.IsFunc ZFSet.omega B h := by
      refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
      by_cases hEx : ∃ q ∈ AG, ZFSet.pair q n ∈ g
      · obtain ⟨q, hqAG, hqn⟩ := hEx
        have hqB : q ∈ B := hAGSub hqAG
        refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hqB⟩,
          n, hnW, q, hqB, rfl, Or.inl ⟨hqAG, hqn⟩⟩, fun q' hq' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hDisj⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rcases hDisj with ⟨hq'AG, hq'n⟩ | ⟨_, hNo⟩
        · exact hgInj q' hq'AG q hqAG n hnW hq'n hqn
        · exact (hNo q hqAG hqn).elim
      · push Not at hEx
        refine ⟨q₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hq₀B⟩,
          n, hnW, q₀, hq₀B, rfl, Or.inr ⟨rfl, hEx⟩⟩, fun q' hq' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hDisj⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rcases hDisj with ⟨hq'AG, hq'n⟩ | ⟨rfl, _⟩
        · exact (hEx q' hq'AG hq'n).elim
        · rfl
    obtain ⟨F, hFM₁, hFFn, hFDom, hFCnt, hFMem⟩ :=
      ccc_countable_approx M₁ poset hCCC hG hW hBM hhMG hhFunc
    have hRanFCnt : IsCountableIn M₁.carrier (ran F) := by
      have hFFunc : ZFSet.IsFunc ZFSet.omega (ran F) F :=
        ⟨fun pr hpr => by
          obtain ⟨x, y, rfl⟩ := hFFn.1 pr hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hFDom ▸ mem_dom.mpr ⟨y, hpr⟩, mem_ran.mpr ⟨x, hpr⟩⟩,
         fun x hx => by
          obtain ⟨y, hxy⟩ := mem_dom.mp (hFDom.symm ▸ hx)
          exact ⟨y, hxy, fun y' hy' => hFFn.2 x y' y hy' hxy⟩⟩
      exact isCountableIn_of_hasSurjectionIn (ran_mem hFM₁) hW
        ⟨F, hFM₁, hFFunc, fun y hy => let ⟨x, hxy⟩ := mem_ran.mp hy
          ⟨x, hFDom ▸ mem_dom.mpr ⟨y, hxy⟩, hxy⟩⟩
        (hasInjectionIn_of_subset hW fun _ h => h)
    refine ⟨ZFSet.sUnion (ran F), TransitiveModel.sUnion_mem (ran_mem hFM₁),
      isCountableIn_sUnion_of_isCountableIn (ran_mem hFM₁) hRanFCnt fun C hC => by
        obtain ⟨n, hnp⟩ := mem_ran.mp hC
        have hnW : n ∈ ZFSet.omega := hFDom ▸ mem_dom.mpr ⟨C, hnp⟩
        have hEq : apply F n = C := apply_eq_of_mem hFFn hnp
        exact hEq ▸ (hFCnt n hnW).2,
      fun q hqAG => ?_⟩
    obtain ⟨n, hqn, _⟩ := hgFunc.2 q hqAG
    have hnW : n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgFunc.1 hqn)).2
    have hqB : q ∈ B := hAGSub hqAG
    have hhnq : ZFSet.pair n q ∈ h := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hqB⟩, n, hnW, q, hqB, rfl, Or.inl ⟨hqAG, hqn⟩⟩
    have hEq : apply h n = q := apply_eq_of_mem (isFunction_of_isFunc hhFunc) hhnq
    exact ZFSet.mem_sUnion.mpr ⟨apply F n,
      mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFDom.symm ▸ hnW)⟩, hEq ▸ hFMem n hnW⟩
  · push Not at hAGne
    exact ⟨∅, TransitiveModel.empty_mem M₁.carrier, isCountableIn_empty,
      fun q hq => (hAGne q hq).elim⟩

private theorem prod_ccc_slice_countable_of_sub {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q : ForcingPoset M) {T A S t₁ : ZFSet.{u}}
    (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T)
    (hAM : A ∈ M) (hAAnti : (b3ProdPoset Q (b3SouslinTreePoset T hTM hST)).IsAntichain A)
    (hSM : S ∈ M) (hSCnt : IsCountableIn M S) (ht₁M : t₁ ∈ M)
    (hSubS : ∀ x ∈ prodSlice Q.P T A t₁, ∀ q s, x = ZFSet.pair q s → q ∈ S) :
    IsCountableIn M (prodSlice Q.P T A t₁) := by
  let Tpos := b3SouslinTreePoset T hTM hST
  have hTCCC : HasCCC M Tpos := b3SouslinTreePoset_hasCCC T hTM hST
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hT₁ := TransitiveModel.trans (M := M)
  let Fib (q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x => ∃ s ∈ T, x = ZFSet.pair q s) A
  have hFibM : ∀ q ∈ S, Fib q ∈ M := fun q hqS => by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ s ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) s) :=
      PureDelta0.bex 1 (PureDelta0.isPair 3 0 1)
    have hD1 := hRaw.toDefinable1 (M := M) [T, q] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hTM
      · exact hT₁ hSM hqS)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  have hFibCnt : ∀ q ∈ S, IsCountableIn M (Fib q) := fun q hqS => by
    let Ts := ZFSet.sep (fun s => ZFSet.pair q s ∈ A) T
    have hTsM : Ts ∈ M := by
      have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := M) [q, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hT₁ hSM hqS
        · exact hAM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hTM
    have hTsAnti : Tpos.IsAntichain Ts := by
      refine ⟨ZFSet.sep_subset, fun s₁ hs₁ s₂ hs₂ hne hComp => ?_⟩
      obtain ⟨hs₁T, h1A⟩ := ZFSet.mem_sep.mp hs₁
      obtain ⟨hs₂T, h2A⟩ := ZFSet.mem_sep.mp hs₂
      have hqP : q ∈ Q.P := (ZFSet.pair_mem_prod.mp (hAAnti.1 h1A)).1
      obtain ⟨u, huT, hus₁, hus₂⟩ := hComp
      have hProdComp : (b3ProdPoset Q Tpos).Compat (ZFSet.pair q s₁) (ZFSet.pair q s₂) :=
        ⟨ZFSet.pair q u, ZFSet.pair_mem_prod.mpr ⟨hqP, huT⟩,
          b3ProdPoset_le_iff.mpr ⟨hqP, huT, hqP, hs₁T, Q.le_refl q hqP, hus₁⟩,
          b3ProdPoset_le_iff.mpr ⟨hqP, huT, hqP, hs₂T, Q.le_refl q hqP, hus₂⟩⟩
      exact hAAnti.2 _ h1A _ h2A (fun hEq => hne (ZFSet.pair_inj.mp hEq).2) hProdComp
    have hTsCnt : IsCountableIn M Ts := hTCCC Ts hTsM hTsAnti
    let π := ZFSet.sep (fun pr => ∃ s ∈ Ts, pr = ZFSet.pair (ZFSet.pair q s) s)
      (ZFSet.prod (Fib q) Ts)
    have hπM : π ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ x ∈ ρ 2, x = ZFSet.pair (ρ 3) s ∧ ρ 0 = ZFSet.pair x s) :=
        PureDelta0.bex 1 (PureDelta0.bex 3
          ((PureDelta0.isPair 5 1 0).and (PureDelta0.isPair 0 1 2)))
      have hD1 := hRaw.toDefinable1 (M := M) [Ts, Fib q, q] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hTsM
        · exact hFibM q hqS
        · exact hT₁ hSM hqS)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
        exact ⟨fun ⟨s, hs, x, _, hxEq, hEq⟩ => ⟨s, hs, hxEq ▸ hEq⟩,
          fun ⟨s, hs, hEq⟩ => ⟨s, hs, ZFSet.pair q s,
            ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hs).2, s, (ZFSet.mem_sep.mp hs).1, rfl⟩,
            rfl, hEq⟩⟩) (TransitiveModel.prod_mem (hFibM q hqS) hTsM)
    have hπInj : HasInjectionIn M (Fib q) Ts := by
      refine ⟨π, hπM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ _ x₂ _ s _ h1 h2 => ?_⟩
      · obtain ⟨hxA, s, hsT, rfl⟩ := ZFSet.mem_sep.mp hx
        have hsTs : s ∈ Ts := ZFSet.mem_sep.mpr ⟨hsT, hxA⟩
        refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hsTs⟩, s, hsTs, rfl⟩,
          fun s' hs' => ?_⟩
        obtain ⟨_, s₁, _, hEq⟩ := ZFSet.mem_sep.mp hs'
        obtain ⟨hPair, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ZFSet.pair_inj.mp hPair).2.symm
      · obtain ⟨_, s₁, _, hEq1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, s₂, _, hEq2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
        rfl
    exact hasInjectionIn_trans (hFibM q hqS) hTsM hW hπInj hTsCnt
  have hFibDef : Definable2 M (fun q B => B = Fib q) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ x ∈ ρ 1, x ∈ ρ 2 ∧ ∃ s ∈ ρ 3, x = ZFSet.pair (ρ 0) s) ∧
        (∀ x ∈ ρ 2, (∃ s ∈ ρ 3, x = ZFSet.pair (ρ 0) s) → x ∈ ρ 1)) :=
      (PureDelta0.ball 1
        ((PureDelta0.mem 0 3).and (PureDelta0.bex 4 (PureDelta0.isPair 2 0 1)))).and
      (PureDelta0.ball 2 ((PureDelta0.bex 4 (PureDelta0.isPair 2 0 1)).imp (PureDelta0.mem 0 2)))
    have hSpec := (PureDelta0.toDefinablePred (M := M) hRaw).reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 0 | _ => 1)
    exact ((hSpec.spec hAM).spec hTM).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      constructor
      · rintro ⟨h1, h2⟩
        ext x; rw [ZFSet.mem_sep]
        exact ⟨fun hx => h1 x hx, fun ⟨hxA, hEx⟩ => h2 x hxA hEx⟩
      · intro hEq; rw [hEq]
        exact ⟨fun x hx => ZFSet.mem_sep.mp hx, fun x hxA hEx => ZFSet.mem_sep.mpr ⟨hxA, hEx⟩⟩
  obtain ⟨Fam, hFamM, hFamSpec⟩ := TransitiveModel.replacement_of_definable hFibDef hSM
    (fun q hqS => ⟨Fib q, ⟨hFibM q hqS, rfl⟩, fun _ ⟨_, h⟩ => h⟩)
  have hFamCnt : IsCountableIn M Fam := by
    let g := ZFSet.sep (fun pr => ∃ q ∈ S, pr = ZFSet.pair q (Fib q)) (ZFSet.prod S Fam)
    have hgM : g ∈ M := by
      have hNe := TransitiveModel.nonempty (M := M)
      have hD1 : Definable1 M (fun pr => ∃ q ∈ S, ∃ B ∈ Fam,
          B = Fib q ∧ pr = ZFSet.pair q B) :=
        DefinablePred.bex_const hT₁ hSM (DefinablePred.bex_const hT₁ hFamM
          ((hFibDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Delta0Pred.isPair hT₁ hNe 1 0 2).toDefinable))
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ =>
        ⟨fun ⟨q, hq, B, _, hB, hEq⟩ => ⟨q, hq, hB ▸ hEq⟩,
          fun ⟨q, hq, hEq⟩ => ⟨q, hq, Fib q, (hFamSpec _).mpr ⟨hFibM q hq, q, hq, rfl⟩,
            rfl, hEq⟩⟩) (TransitiveModel.prod_mem hSM hFamM)
    have hgSurj : HasSurjectionIn M S Fam := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun q hq => ?_⟩, fun B hB => ?_⟩
      · refine ⟨Fib q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hq, (hFamSpec _).mpr ⟨hFibM q hq, q, hq, rfl⟩⟩, q, hq, rfl⟩, fun B' hB' => ?_⟩
        obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hB'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
      · obtain ⟨_, q, hq, rfl⟩ := (hFamSpec B).mp hB
        exact ⟨q, hq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hB⟩, q, hq, rfl⟩⟩
    exact isCountableIn_of_hasSurjectionIn hFamM hSM hgSurj hSCnt
  refine isCountableIn_of_subset (prodSlice_mem Q.P_mem hTM hAM ht₁M)
    (TransitiveModel.sUnion_mem hFamM) (fun x hx => ?_)
    (isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt fun B hB => by
      obtain ⟨_, q, hqS, rfl⟩ := (hFamSpec B).mp hB
      exact hFibCnt q hqS)
  obtain ⟨hxA, q, _, s, hsT, hxEq, _⟩ := ZFSet.mem_sep.mp hx
  have hqS : q ∈ S := hSubS x hx q s hxEq
  exact ZFSet.mem_sUnion.mpr ⟨Fib q, (hFamSpec _).mpr ⟨hFibM q hqS, q, hqS, rfl⟩,
    ZFSet.mem_sep.mpr ⟨hxA, s, hsT, hxEq⟩⟩

private theorem prod_ccc_D_dense (M₁ : CTM.{u}) (Q : ForcingPoset M₁.carrier)
    {T A : ZFSet.{u}} (hTM : T ∈ M₁.carrier) (hST : IsBinarySouslinTreeIn M₁.carrier T)
    (hAM : A ∈ M₁.carrier)
    (hAAnti : (b3ProdPoset Q (b3SouslinTreePoset T hTM hST)).IsAntichain A)
    (hGenCCC : ∀ (G_T : Set ZFSet.{u}) (hG_T : IsGeneric (b3SouslinTreePoset T hTM hST) G_T),
      ∀ U ∈ (M₁.extend (b3SouslinTreePoset T hTM hST) hG_T).carrier,
        U ⊆ Q.P → (∀ q₁ ∈ U, ∀ q₂ ∈ U, q₁ ≠ q₂ → ¬ Q.Compat q₁ q₂) →
        IsCountableIn (M₁.extend (b3SouslinTreePoset T hTM hST) hG_T).carrier U) :
    (b3SouslinTreePoset T hTM hST).IsDense
      (ZFSet.sep (fun t => IsCountableIn M₁.carrier (prodSlice Q.P T A t)) T) := by
  have : TransitiveModel M₁.carrier := M₁.model
  let Tpos := b3SouslinTreePoset T hTM hST
  have hTCCC : HasCCC M₁.carrier Tpos := b3SouslinTreePoset_hasCCC T hTM hST
  have hT₁ := TransitiveModel.trans (M := M₁.carrier)
  intro t htT
  obtain ⟨G_T, hG_T, htG⟩ := exists_generic M₁ Tpos htT
  let MG := M₁.extend Tpos hG_T
  have : TransitiveModel MG.carrier := MG.model
  have hSubG : M₁.carrier ⊆ MG.carrier := subset_genericExtension Tpos hG_T.one_mem
  let GSet := genericSet Tpos G_T
  have hGSetMG : GSet ∈ MG.carrier := genericSet_mem_genericExtension Tpos hG_T.toIsFilter
  let AG := ZFSet.sep (fun q => ∃ s ∈ GSet, ZFSet.pair q s ∈ A) Q.P
  have hAGMG : AG ∈ MG.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ s ∈ ρ 1, ZFSet.pair (ρ 0) s ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := MG.carrier) [GSet, A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hGSetMG
      · exact hSubG hAM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubG Q.P_mem)
  have hAGAnti : ∀ q₁ ∈ AG, ∀ q₂ ∈ AG, q₁ ≠ q₂ → ¬ Q.Compat q₁ q₂ := by
    intro q₁ hq₁ q₂ hq₂ hne hQComp
    obtain ⟨hq₁P, s₁, hs₁G, h1A⟩ := ZFSet.mem_sep.mp hq₁
    obtain ⟨hq₂P, s₂, hs₂G, h2A⟩ := ZFSet.mem_sep.mp hq₂
    have hs₁G' : s₁ ∈ G_T := (mem_genericSet hG_T.subset).mp hs₁G
    have hs₂G' : s₂ ∈ G_T := (mem_genericSet hG_T.subset).mp hs₂G
    obtain ⟨u, huG, hus₁, hus₂⟩ := hG_T.directed hs₁G' hs₂G'
    obtain ⟨r, hrQ, hr1, hr2⟩ := hQComp
    have hProdComp : (b3ProdPoset Q Tpos).Compat (ZFSet.pair q₁ s₁) (ZFSet.pair q₂ s₂) :=
      ⟨ZFSet.pair r u, ZFSet.pair_mem_prod.mpr ⟨hrQ, hG_T.subset huG⟩,
        b3ProdPoset_le_iff.mpr ⟨hrQ, hG_T.subset huG, hq₁P, hG_T.subset hs₁G', hr1, hus₁⟩,
        b3ProdPoset_le_iff.mpr ⟨hrQ, hG_T.subset huG, hq₂P, hG_T.subset hs₂G', hr2, hus₂⟩⟩
    exact hAAnti.2 _ h1A _ h2A (fun hEq => hne (ZFSet.pair_inj.mp hEq).1) hProdComp
  have hAGCnt : IsCountableIn MG.carrier AG := hGenCCC G_T hG_T AG hAGMG ZFSet.sep_subset hAGAnti
  obtain ⟨S, hSM₁, hSCnt, hAGSubS⟩ :=
    prod_ccc_ground_cover M₁ Tpos hTCCC hG_T Q.P_mem hAGMG ZFSet.sep_subset hAGCnt
  let φ_sub : ZFFormula :=
    ball 0 (ball 2 (ball 4 ((isPair 1 0 2).imp ((ZFFormula.mem 0 7).imp (ZFFormula.mem 1 6)))))
  let ρN : ℕ → ZFSet.{u} := fun
    | 0 => check Tpos.one A
    | 1 => check Tpos.one Q.P
    | 2 => check Tpos.one T
    | 3 => check Tpos.one S
    | 4 => gDot Tpos.P Tpos.one
    | _ => check Tpos.one ∅
  have hρM : ∀ i, ρN i ∈ M₁.carrier := fun
    | 0 => check_mem Tpos.one_mem hAM
    | 1 => check_mem Tpos.one_mem Q.P_mem
    | 2 => check_mem Tpos.one_mem hTM
    | 3 => check_mem Tpos.one_mem hSM₁
    | 4 => gDot_mem Tpos
    | _ + 5 => check_mem Tpos.one_mem (TransitiveModel.empty_mem M₁.carrier)
  have hρN : ∀ i, IsName Tpos.P (ρN i) := fun
    | 0 | 1 | 2 | 3 | _ + 5 => isName_check Tpos.one_mem_P _
    | 4 => isName_gDot Tpos.one_mem_P
  have hTG := TransitiveModel.trans (M := MG.carrier)
  have hRealSub : Realize MG.carrier φ_sub (val G_T ∘ ρN) := by
    dsimp only [φ_sub]
    rw [realize_ball_of_transitive hTG
      (by simpa only [Function.comp_apply, val_check hG_T.one_mem, ρN] using hSubG hAM)]
    intro x hxA
    simp only [Function.comp_apply, ρN, val_check hG_T.one_mem] at hxA
    rw [realize_ball_of_transitive hTG
      (by simpa [ρN, val_check hG_T.one_mem] using hSubG Q.P_mem)]
    intro q hqP
    simp only [envCons_succ, Function.comp_apply, ρN, val_check hG_T.one_mem] at hqP
    rw [realize_ball_of_transitive hTG
      (by simpa [ρN, val_check hG_T.one_mem] using hSubG hTM)]
    intro s hsT
    simp only [envCons_succ, Function.comp_apply, ρN, val_check hG_T.one_mem] at hsT
    rw [realize_imp, realize_isPair hTG (by simpa using hTG (hSubG hAM) hxA),
      realize_imp, realize_mem, realize_mem]
    simp only [envCons_zero, envCons_succ, Function.comp_apply, ρN,
      val_check hG_T.one_mem, val_gDot hG_T.toIsFilter]
    intro hxEq hsG
    exact hAGSubS (ZFSet.mem_sep.mpr ⟨hqP, s, hsG, hxEq ▸ hxA⟩)
  obtain ⟨t₀, ht₀G, ht₀Forc⟩ := (truth_lemma hG_T φ_sub hρM hρN).mp hRealSub
  obtain ⟨t₁, ht₁G, ht₁t, ht₁t₀⟩ := hG_T.directed htG ht₀G
  have ht₁T : t₁ ∈ T := hG_T.subset ht₁G
  have hSliceSubS : ∀ x ∈ prodSlice Q.P T A t₁, ∀ q s, x = ZFSet.pair q s → q ∈ S := by
    intro x hxS q s hxEq
    obtain ⟨hxA, q', hq'P, s', hs'T, hxEq', hComp⟩ := ZFSet.mem_sep.mp hxS
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hxEq.symm.trans hxEq')
    obtain ⟨u, huT, hus, hut₁⟩ := (souslin_compat_iff_comparable hTM hST hs'T ht₁T).mpr hComp
    obtain ⟨H_T, hH_T, huH⟩ := exists_generic M₁ Tpos huT
    have hsH : s ∈ H_T := hH_T.upward huH hs'T hus
    have ht₀H : t₀ ∈ H_T := hH_T.upward huH (hG_T.subset ht₀G) (hut₁.trans ht₁t₀)
    let MH := M₁.extend Tpos hH_T
    have : TransitiveModel MH.carrier := MH.model
    have hSubH : M₁.carrier ⊆ MH.carrier := subset_genericExtension Tpos hH_T.one_mem
    have hTH := TransitiveModel.trans (M := MH.carrier)
    have hR : Realize MH.carrier φ_sub (val H_T ∘ ρN) :=
      (truth_lemma hH_T φ_sub hρM hρN).mpr ⟨t₀, ht₀H, ht₀Forc⟩
    dsimp only [φ_sub] at hR
    rw [realize_ball_of_transitive hTH
      (by simpa only [Function.comp_apply, val_check hH_T.one_mem, ρN] using hSubH hAM)] at hR
    have h1 := hR x (by simpa only [Function.comp_apply, val_check hH_T.one_mem, ρN] using hxA)
    rw [realize_ball_of_transitive hTH
      (by simpa [ρN, val_check hH_T.one_mem] using hSubH Q.P_mem)] at h1
    have h2 := h1 q (by simpa [ρN, val_check hH_T.one_mem] using hq'P)
    rw [realize_ball_of_transitive hTH
      (by simpa [ρN, val_check hH_T.one_mem] using hSubH hTM)] at h2
    have h3 := h2 s (by simpa [ρN, val_check hH_T.one_mem] using hs'T)
    rw [realize_imp, realize_isPair hTH (by simpa using hTH (hSubH hAM) hxA),
      realize_imp, realize_mem, realize_mem] at h3
    simp only [envCons_zero, envCons_succ, Function.comp_apply, ρN,
      val_check hH_T.one_mem, val_gDot hH_T.toIsFilter] at h3
    exact h3 hxEq ((mem_genericSet hH_T.subset).mpr hsH)
  exact ⟨t₁, ZFSet.mem_sep.mpr ⟨ht₁T, prod_ccc_slice_countable_of_sub Q hTM hST hAM hAAnti
    hSM₁ hSCnt (hT₁ hTM ht₁T) hSliceSubS⟩, ht₁t⟩

/-- **Product-CCC Criterion over a Binary Souslin Tree:**
if `Q` is a forcing poset in `M₁` and `T` is a normal binary Souslin tree in `M₁` such that for
every `M₁`-generic branch `G_T` of `Tpos = b3SouslinTreePoset T`, every antichain of `Q` in
`M₁[G_T]` is countable in `M₁[G_T]`, then `b3ProdPoset Q Tpos` has ccc in `M₁`. -/
theorem prod_ccc_of_generic_ccc_for_souslin (M₁ : CTM.{u})
    (Q : ForcingPoset M₁.carrier) {T : ZFSet.{u}}
    (hTM : T ∈ M₁.carrier) (hST : IsBinarySouslinTreeIn M₁.carrier T)
    (hGenCCC : ∀ (G_T : Set ZFSet.{u}) (hG_T : IsGeneric (b3SouslinTreePoset T hTM hST) G_T),
      ∀ U ∈ (M₁.extend (b3SouslinTreePoset T hTM hST) hG_T).carrier,
        U ⊆ Q.P → (∀ q₁ ∈ U, ∀ q₂ ∈ U, q₁ ≠ q₂ → ¬ Q.Compat q₁ q₂) →
        IsCountableIn (M₁.extend (b3SouslinTreePoset T hTM hST) hG_T).carrier U) :
    HasCCC M₁.carrier (b3ProdPoset Q (b3SouslinTreePoset T hTM hST)) := by
  have : TransitiveModel M₁.carrier := M₁.model
  have hT₁ := TransitiveModel.trans (M := M₁.carrier)
  intro A hAM hAAnti
  let D := ZFSet.sep (fun t => IsCountableIn M₁.carrier (prodSlice Q.P T A t)) T
  have hDM : D ∈ M₁.carrier := prod_ccc_D_mem Q.P_mem hTM hAM
  have hDDense := prod_ccc_D_dense M₁ Q hTM hST hAM hAAnti hGenCCC
  let MinD := ZFSet.sep (fun t => ∀ s ∈ D, s ⊆ t → s = t) D
  have hMinDM : MinD ∈ M₁.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ s ∈ ρ 1, s ⊆ ρ 0 → s = ρ 0) :=
      PureDelta0.ball 1 ((PureDelta0.subset 0 1).imp (PureDelta0.eq 0 1))
    have hD1 := hRaw.toDefinable1 (M := M₁.carrier) [D] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ hDM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hDM
  have hMinDCnt : IsCountableIn M₁.carrier MinD :=
    hST.2.2.2.2.2 MinD hMinDM (fun t ht => (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp ht).1).1)
      (fun s hs t ht hne hst => hne ((ZFSet.mem_sep.mp ht).2 s (ZFSet.mem_sep.mp hs).1 hst))
  have hSliceDef : Definable2 M₁.carrier (fun e B => B = prodSlice Q.P T A e) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ x ∈ ρ 1, x ∈ ρ 2 ∧ ∃ q ∈ ρ 3, ∃ s ∈ ρ 4, x = ZFSet.pair q s ∧ (s ⊆ ρ 0 ∨ ρ 0 ⊆ s)) ∧
        (∀ x ∈ ρ 2, (∃ q ∈ ρ 3, ∃ s ∈ ρ 4, x = ZFSet.pair q s ∧ (s ⊆ ρ 0 ∨ ρ 0 ⊆ s)) →
          x ∈ ρ 1)) :=
      (PureDelta0.ball 1 ((PureDelta0.mem 0 3).and
        (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.subset 0 3).or (PureDelta0.subset 3 0))))))).and
      (PureDelta0.ball 2 ((PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.subset 0 3).or (PureDelta0.subset 3 0))))).imp (PureDelta0.mem 0 2)))
    have hSpec := (PureDelta0.toDefinablePred (M := M₁.carrier) hRaw).reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | _ => 2)
    exact (((hSpec.spec hAM).spec Q.P_mem).spec hTM).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      constructor
      · rintro ⟨h1, h2⟩
        ext x; rw [prodSlice, ZFSet.mem_sep]
        exact ⟨fun hx => h1 x hx, fun ⟨hxA, hEx⟩ => h2 x hxA hEx⟩
      · intro hEq; rw [hEq]
        exact ⟨fun x hx => ZFSet.mem_sep.mp hx, fun x hxA hEx => ZFSet.mem_sep.mpr ⟨hxA, hEx⟩⟩
  obtain ⟨SFam, hSFamM, hSFamSpec⟩ := TransitiveModel.replacement_of_definable hSliceDef hMinDM
    (fun e he => ⟨prodSlice Q.P T A e, ⟨prodSlice_mem Q.P_mem hTM hAM (hT₁ hMinDM he), rfl⟩,
      fun _ ⟨_, h⟩ => h⟩)
  have hSFamCnt : IsCountableIn M₁.carrier SFam := by
    let g := ZFSet.sep (fun pr => ∃ e ∈ MinD, pr = ZFSet.pair e (prodSlice Q.P T A e))
      (ZFSet.prod MinD SFam)
    have hgM : g ∈ M₁.carrier := by
      have hNe₁ := TransitiveModel.nonempty (M := M₁.carrier)
      have hD1 : Definable1 M₁.carrier (fun pr => ∃ e ∈ MinD, ∃ B ∈ SFam,
          B = prodSlice Q.P T A e ∧ pr = ZFSet.pair e B) :=
        DefinablePred.bex_const hT₁ hMinDM (DefinablePred.bex_const hT₁ hSFamM
          ((hSliceDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Delta0Pred.isPair hT₁ hNe₁ 1 0 2).toDefinable))
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ =>
        ⟨fun ⟨e, he, B, _, hB, hEq⟩ => ⟨e, he, hB ▸ hEq⟩,
          fun ⟨e, he, hEq⟩ => ⟨e, he, prodSlice Q.P T A e,
            (hSFamSpec _).mpr ⟨prodSlice_mem Q.P_mem hTM hAM (hT₁ hMinDM he), e, he, rfl⟩,
            rfl, hEq⟩⟩) (TransitiveModel.prod_mem hMinDM hSFamM)
    have hgSurj : HasSurjectionIn M₁.carrier MinD SFam := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun e he => ?_⟩, fun B hB => ?_⟩
      · refine ⟨prodSlice Q.P T A e, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨he, (hSFamSpec _).mpr ⟨prodSlice_mem Q.P_mem hTM hAM (hT₁ hMinDM he), e, he, rfl⟩⟩,
          e, he, rfl⟩, fun B' hB' => ?_⟩
        obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hB'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
      · obtain ⟨_, e, he, rfl⟩ := (hSFamSpec B).mp hB
        exact ⟨e, he, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨he, hB⟩, e, he, rfl⟩⟩
    exact isCountableIn_of_hasSurjectionIn hSFamM hMinDM hgSurj hMinDCnt
  refine isCountableIn_of_subset hAM (TransitiveModel.sUnion_mem hSFamM) (fun x hxA => ?_)
    (isCountableIn_sUnion_of_isCountableIn hSFamM hSFamCnt fun B hB => by
      obtain ⟨_, e, heMinD, rfl⟩ := (hSFamSpec B).mp hB
      exact (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp heMinD).1).2)
  obtain ⟨q, hqP, s, hsT, rfl⟩ := ZFSet.mem_prod.mp (hAAnti.1 hxA)
  obtain ⟨t, htD, hts⟩ := hDDense s hsT
  have hst : s ⊆ t := ((b3SouslinTreePoset_le_iff hTM hST).mp hts).2.2
  -- Pick `e ∈ D` with `e ⊆ t` of minimal `(dom u).rank`: then `e ∈ MinD` and `s, e` are comparable!
  let RSet : Set Ordinal.{u} := { o | ∃ u ∈ D, u ⊆ t ∧ o = (dom u).rank }
  have hRne : RSet.Nonempty := ⟨(dom t).rank, t, htD, fun _ h => h, rfl⟩
  obtain ⟨e, heD, het, her⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) RSet hRne
  have heT : e ∈ T := (ZFSet.mem_sep.mp heD).1
  have heMinD : e ∈ MinD := ZFSet.mem_sep.mpr ⟨heD, fun u huD hue => by
    by_contra hne
    have huT : u ∈ T := (ZFSet.mem_sep.mp huD).1
    obtain ⟨α, hα1, huF⟩ := hST.1 u huT
    obtain ⟨β, hβ1, heF⟩ := hST.1 e heT
    have hDomU : dom u = α := dom_eq_of_isFunc huF
    have hDomE : dom e = β := dom_eq_of_isFunc heF
    have h1Ord := isOrdinal_aleph1In (M := M₁.carrier)
    have hlt : α ∈ β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (h1Ord.mem hα1) (h1Ord.mem hβ1) with h | h | h
      · exact h
      · subst h
        apply (hne (ZFSet.ext fun z => ⟨fun hz => hue hz, fun hz => ?_⟩)).elim
        obtain ⟨ξ, hξα, b, _, rfl⟩ := ZFSet.mem_prod.mp (heF.1 hz)
        obtain ⟨b', hξb', _⟩ := huF.2 ξ hξα
        have hbEq : b = b' := (isFunction_of_isFunc heF).2 ξ b b' hz (hue hξb')
        exact hbEq ▸ hξb'
      · exfalso
        have hβMem : β ∈ dom u := hDomU.symm ▸ h
        obtain ⟨b, hβb⟩ := mem_dom.mp hβMem
        have hβDomE : β ∈ dom e := mem_dom.mpr ⟨b, hue hβb⟩
        rw [hDomE] at hβDomE
        exact ZFSet.mem_irrefl β hβDomE
    have hRankLt : (dom u).rank < (dom e).rank := by
      rw [hDomU, hDomE]; exact ZFSet.rank_lt_of_mem hlt
    exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) RSet
      ⟨u, huD, fun z hz => het (hue hz), rfl⟩ (her ▸ hRankLt)⟩
  have htT : t ∈ T := (ZFSet.mem_sep.mp htD).1
  have hseComp : s ⊆ e ∨ e ⊆ s :=
    (souslin_compat_iff_comparable hTM hST hsT heT).mp
      ⟨t, htT,
       (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨htT, hsT, hst⟩,
       (b3SouslinTreePoset_le_iff hTM hST).mpr ⟨htT, heT, het⟩⟩
  exact ZFSet.mem_sUnion.mpr ⟨prodSlice Q.P T A e,
    (hSFamSpec _).mpr ⟨prodSlice_mem Q.P_mem hTM hAM (hT₁ hMinDM heMinD), e, heMinD, rfl⟩,
    ZFSet.mem_sep.mpr ⟨hxA, q, hqP, s, hsT, rfl, hseComp⟩⟩

/-- **Step 2 Souslin Tree Preservation (`nsvProdPoset`):**
After adding a single Cohen real `c` over `M₀` (carrying an increasing `ω₁`-tower `B` and a
normal binary Souslin tree `T₀`), forcing with the finite-support NSV product
`Q = nsvProdPoset M₀ M₁` preserves `T₀` as a normal binary Souslin tree in `M₂ = M₁[H]`. -/
theorem nsvProdPoset_preserves_binarySouslinTree (M₀ : CTM.{u})
    {B T₀ : ZFSet.{u}} (hBM : B ∈ M₀.carrier) (hB : IsIncOmega1TowerIn M₀.carrier B)
    (hT₀M : T₀ ∈ M₀.carrier) (hST₀ : IsBinarySouslinTreeIn M₀.carrier T₀)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc)
    {H : Set ZFSet.{u}}
    (hH : IsGeneric (nsvProdPoset M₀.carrier
      (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) hGc).carrier
      (subset_genericExtension _ hGc.one_mem) hBM (cohenReal1_mem M₀ hGc)) H) :
    IsBinarySouslinTreeIn
      ((M₀.extend (cohenPoset M₀.carrier (zfNat 1)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) hGc).extend
        (nsvProdPoset M₀.carrier
          (M₀.extend (cohenPoset M₀.carrier (zfNat 1)
            (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))) hGc).carrier
          (subset_genericExtension _ hGc.one_mem) hBM (cohenReal1_mem M₀ hGc)) hH).carrier T₀ := by
  have : TransitiveModel M₀.carrier := M₀.model
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have hST₁ : IsBinarySouslinTreeIn M₁.carrier T₀ :=
    cohenPoset_one_preserves_binarySouslinTree M₀ hT₀M hST₀ hGc
  have hT₀M₁ : T₀ ∈ M₁.carrier := hSub01 hT₀M
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM hcM₁
  let Tpos₀ := b3SouslinTreePoset T₀ hT₀M hST₀
  let Tpos₁ := b3SouslinTreePoset T₀ hT₀M₁ hST₁
  have hProdCCC : HasCCC M₁.carrier (b3ProdPoset Q Tpos₁) := by
    refine prod_ccc_of_generic_ccc_for_souslin M₁ Q hT₀M₁ hST₁ fun G_T hG_T U hUM hUSub hUAnti => ?_
    obtain ⟨hG_T₀, hComm⟩ := prod_generic_comm M₀ poset_c Tpos₀ hGc Tpos₁ rfl rfl rfl hG_T
    let M₀' := M₀.extend Tpos₀ hG_T₀
    have : TransitiveModel M₀'.carrier := M₀'.model
    have hSub0' : M₀.carrier ⊆ M₀'.carrier := subset_genericExtension Tpos₀ hG_T₀.one_mem
    have h1NatM' : zfNat.{u} 1 ∈ M₀'.carrier :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
    let poset_c' := cohenPoset M₀'.carrier (zfNat 1) h1NatM'
    obtain ⟨hPcP, hPcLe, hPcOne⟩ := cohenPoset_one_eq_of_subset hSub0'
    obtain ⟨hGc', hExtEq⟩ := hComm poset_c' hPcP.symm hPcLe.symm hPcOne.symm
    let M₂' := M₀'.extend poset_c' hGc'
    have : TransitiveModel M₂'.carrier := M₂'.model
    have hSub0'2' : M₀'.carrier ⊆ M₂'.carrier := subset_genericExtension poset_c' hGc'.one_mem
    have h1Eq0' : aleph1In M₀'.carrier = aleph1In M₀.carrier :=
      ccc_aleph1In_eq M₀ Tpos₀ (b3SouslinTreePoset_hasCCC T₀ hT₀M hST₀) hG_T₀
    have hBTower' : IsIncOmega1TowerIn M₀'.carrier B := by
      refine ⟨⟨fun pr hpr => ?_, fun α hα => hB.1.2 α (h1Eq0' ▸ hα)⟩,
        fun α hα => hB.2.1 α (h1Eq0' ▸ hα),
        fun α hα β hβ => hB.2.2 α (h1Eq0' ▸ hα) β (h1Eq0' ▸ hβ)⟩
      obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hB.1.1 hpr)
      obtain ⟨haM₀, haSub⟩ :=
        (TransitiveModel.mem_powersetIn (M := M₀.carrier) TransitiveModel.omega_mem).mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq0'.symm ▸ hα,
        (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub0' haM₀, haSub⟩⟩
    have hcEq : cohenReal1 M₀' hGc' = c := by
      ext n; rw [mem_cohenReal1_iff M₀' hGc', mem_cohenReal1_iff M₀ hGc]
    let Q' := nsvProdPoset M₀'.carrier M₂'.carrier hSub0'2' (hSub0' hBM) (cohenReal1_mem M₀' hGc')
    have hQ'CCC : HasCCC M₂'.carrier Q' :=
      nsvProdPoset_hasCCC M₀' (hSub0' hBM) hBTower' hGc'
    -- `Q.P ⊆ Q'.P` and compatibility matches!
    have hPSub : Q.P ⊆ Q'.P := by
      intro q hq
      obtain ⟨hqRaw, hqBad⟩ := mem_nsvProdP.mp hq
      refine mem_nsvProdP.mpr ⟨?_, hcEq.symm ▸ hqBad⟩
      obtain ⟨hqFin, hqTr⟩ := mem_nsvProdRaw.mp hqRaw
      have hClubsSub : clubsIn M₀.carrier ⊆ clubsIn M₀'.carrier := fun C hC => by
        obtain ⟨hCM₀, hC1, hC2, hC3⟩ := mem_clubsIn.mp hC
        exact mem_clubsIn.mpr ⟨hSub0' hCM₀, h1Eq0'.symm ▸ hC1,
          fun α hα => hC2 α (h1Eq0' ▸ hα), fun α hα => hC3 α (h1Eq0' ▸ hα)⟩
      have hIdxSub : nsvProdIdx M₀.carrier ⊆ nsvProdIdx M₀'.carrier := fun i hi => by
        obtain ⟨C, hC, n, hn, rfl⟩ := ZFSet.mem_prod.mp hi
        exact ZFSet.pair_mem_prod.mpr ⟨hClubsSub hC, hn⟩
      have hAllTrEq : nsvAllTriples M₀.carrier = nsvAllTriples M₀'.carrier := by
        unfold nsvAllTriples; rw [h1Eq0']
      have hAllCondEq : nsvAllConds M₀.carrier = nsvAllConds M₀'.carrier := by
        unfold nsvAllConds
        rw [hAllTrEq, nsvFinSubsetsIn_eq_of_subset hSub0' (hAllTrEq.symm ▸ nsvAllTriples_mem)]
      obtain ⟨hqM₀, hqSub, hqFn, hqDomFin⟩ :=
        (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp hqFin
      have hqDomFin' : IsFiniteIn M₀'.carrier (dom q) := by
        have hMem : dom q ∈ nsvFinSubsetsIn M₀.carrier (nsvProdIdx M₀.carrier) :=
          (mem_nsvFinSubsetsIn nsvProdIdx_mem).mpr
            ⟨dom_mem hqM₀, fun i hi => let ⟨y, hy⟩ := mem_dom.mp hi
              (ZFSet.pair_mem_prod.mp (hqSub hy)).1, hqDomFin⟩
        rw [← nsvFinSubsetsIn_eq_of_subset hSub0' nsvProdIdx_mem] at hMem
        exact ((mem_nsvFinSubsetsIn (hSub0' nsvProdIdx_mem)).mp hMem).2.2
      refine mem_nsvProdRaw.mpr ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr
        ⟨hSub0' hqM₀, fun pr hpr => by
          obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hqSub hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hIdxSub hi, hAllCondEq ▸ hv⟩,
         hqFn, hqDomFin'⟩, fun i hi C n hEq F₀ F₁ hpr => ?_⟩
      have hTrEq : nsvTriplesIn M₀'.carrier C = nsvTriplesIn M₀.carrier C := by
        unfold nsvTriplesIn; rw [h1Eq0']
      rw [hTrEq]; exact hqTr i hi C n hEq F₀ F₁ hpr
    have hUAnti' : Q'.IsAntichain U := by
      refine ⟨fun q hq => hPSub (hUSub hq), fun q₁ hq₁ q₂ hq₂ hne hComp => ?_⟩
      have hCross : ∀ n ∈ nsvCrossBad B q₁ q₂, n ∉ c := by
        rw [← hcEq]
        exact (nsvProdPoset_compat_iff hSub0'2' (hSub0' hBM) (cohenReal1_mem M₀' hGc')
          (hPSub (hUSub hq₁)) (hPSub (hUSub hq₂))).mp hComp
      exact hUAnti q₁ hq₁ q₂ hq₂ hne
        ((nsvProdPoset_compat_iff hSub01 hBM hcM₁ (hUSub hq₁) (hUSub hq₂)).mpr hCross)
    have hUCnt' : IsCountableIn M₂'.carrier U := hQ'CCC U (hExtEq ▸ hUM) hUAnti'
    -- Transfer `IsCountableIn` across `hExtEq : (M₁.extend Tpos₁ hG_T).carrier = M₂'.carrier`!
    obtain ⟨f, hfM₂', hfFunc, hfInj⟩ := hUCnt'
    exact ⟨f, hExtEq.symm ▸ hfM₂', hfFunc, hfInj⟩
  exact b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M₁ Q hT₀M₁ hST₁ hProdCCC hH

end NSVProdPreservesBinarySouslinTree

/-! ## Section 4: `σ`-centred FS iteration over `2^{ℵ₁} = ℵ₂` and Model 6b -/

section M6bSigmaCentredIter

-- Self-contained `σ`-centred FS iteration helpers (adapted from `SigmaCentredAndCompletion.lean`,
-- generalized from `GCHIn` to `2^{ℵ₁} ≤ ℵ₂` via `exists_fsBookkeeping_of_pow1To2`).
-- On integration, these can be exposed directly from `SigmaCentredAndCompletion.lean`.

/-- Raw `PureDelta0` form of `FSStageGood` with env `0=α, 1=leα, 2=F, 3=ω₁, 4=P₂, 5=CntFuns, 6=∅`.
-/
private theorem b3_pureDelta0_fsStageGood :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ ξ ∈ ρ 3,
          ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ ξ ∈ ρ 3,
          ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ (ρ 6)) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ p ∈ ρ 4, dom p ⊆ ρ 0 → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair η ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1))) ∧
      (∀ g ∈ ρ 5, ∀ p ∈ ρ 4, dom p ⊆ ρ 0 →
        ¬ ((∀ γ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
              ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
                ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                  ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                    ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
           (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
              ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                ∀ r ∈ ρ 4, dom r ⊆ ρ 0 → ZFSet.pair r q ∈ ρ 1 → ∀ ζ ∈ ρ 3,
                  ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
                     (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ η) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1)))))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let shPre : ℕ → ℕ | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 6
  let shInA1 : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 5 | 3 => 1 | 4 => 0 | _ => 10
  let shInA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 2 | _ => 9
  let shInA3 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 1 | _ => 9
  let shM1 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 4 | _ => 11
  let shM2 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 11
  have hCCC : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 5 ((hDomSub 0 2).imp
      (((PureDelta0.ball 5 (PureDelta0.ball 7 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 2 5).imp
          (PureDelta0.bex 8 ((hDomSub 0 5).and ((PureDelta0.pair_mem 0 1 6).and
            (PureDelta0.bex 8 ((PureDelta0.mem 3 0).and
              (pureDelta0_fsInA.reindex shInA1)))))))))).and
        (PureDelta0.ball 5 (PureDelta0.ball 6 (((PureDelta0.eq 1 0).not).imp
          (PureDelta0.ball 8 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 3 6).imp
            ((pureDelta0_fsInA.reindex shInA2).imp ((pureDelta0_fsInA.reindex shInA3).imp
              (PureDelta0.ball 9 ((hDomSub 0 6).imp ((PureDelta0.pair_mem 0 1 7).imp
                (PureDelta0.ball 9 (((pureDelta0_fsNameMem.reindex shM1).and
                  (pureDelta0_fsNameMem.reindex shM2)).not)))))))))))))).not)))
  exact (b3_pureDelta0_fsIsPreorder.reindex shPre).and hCCC

/-- Under `2^{ℵ₁} ≤ ℵ₂` in `M`, there exists a filtered bookkeeping function
`book : ω₂^M → fsNicePreorders M` such that every active stage (`FSStageGood`) satisfies
`b3FSIsSigmaCentred`, and every `F` forced to be a `σ`-centred preorder above `α₀` is accepted
cofinally in `ω₂^M`. -/
private theorem b3_exists_sigmaCentred_book {M : Set ZFSet.{u}} [TransitiveModel M]
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ β ∈ aleph2In M, FSStageGood M β (fsIterLe M book β) (apply book β) →
        b3FSIsSigmaCentred M β (fsIterLe M book β) (apply book β)) ∧
      (∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        (∀ α ∈ aleph2In M, α₀ ∈ α →
          FSIsPreorder M α (fsIterLe M book α) F ∧ b3FSIsSigmaCentred M α (fsIterLe M book α) F) →
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F) := by
  obtain ⟨rawBook, hRawM, hRawFunc, hRawHit⟩ := exists_fsBookkeeping_of_pow1To2 (M := M) hPow1To2
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hNiceM : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hFin1M : b3FinSubsetsIn M (aleph1In M) ∈ M := b3FinSubsetsIn_mem h1M
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  let Fbad := b3FBad M
  have hFbadN : Fbad ∈ fsNicePreorders M := b3FBad_mem_fsNicePreorders
  have hFbadM : Fbad ∈ M := TransitiveModel.trans hNiceM hFbadN
  -- `Good(α, leα)` says `α ∈ ω₂^M` and `rawBook(α)` satisfies `FSIsPreorder ∧ b3FSIsSigmaCentred`!
  let GoodRaw (α leα F : ZFSet.{u}) : Prop :=
    α ∈ aleph2In M ∧ ZFSet.pair α F ∈ rawBook ∧
    FSIsPreorder M α leα F ∧ b3FSIsSigmaCentred M α leα F
  -- Helper: `Definable3 M` for `FSIsPreorder` and `b3FSIsSigmaCentred` on `(α, leα, F)` when `α ∈
  -- ω₂`
  -- and `F ∈ fsNicePreorders M`!
  have hPreDef : Definable3 M (fun α leα F =>
      α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ FSIsPreorder M α leα F) := by
    obtain ⟨φ, _, hReal⟩ := b3_pureDelta0_fsIsPreorder.exists_formula
    let σ : ℕ → ZFSet.{u} := fun | 0 => aleph1In M | 1 => P₂ | _ => ∅
    have hσ : ∀ i, σ i ∈ M := fun | 0 => h1M | 1 => hP2M | _ + 2 => h0M
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | _ => 5
    have hRawDef : DefinablePred M (fun ρ => Realize M φ (interleave ρ σ ∘ mp)) :=
      ⟨φ.reindex mp, σ, hσ, fun _ _ => by rw [realize_reindex]⟩
    refine ((DefinablePred.mem_const (i := 0) h2M).and
      ((DefinablePred.mem_const (i := 2) hNiceM).and hRawDef)).of_iff fun ρ hρ => ?_
    refine and_congr_right fun hα2 => and_congr_right fun hFN => ?_
    have hαM := TransitiveModel.trans h2M hα2
    have hαSub : ρ 0 ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
    have hFFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hFN).2
    have hDomIff : ∀ x, x ∈ fsDomain M (ρ 0) ↔ x ∈ P₂ ∧ dom x ⊆ ρ 0 :=
      fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub
    have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
        (FSNameMem (fsDomain M (ρ 0)) (ρ 1) (ρ 2) p ξ η ↔
          ∀ q ∈ P₂, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ P₂, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) := by
      intro p ξ η hξ hη
      have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
        ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
      simp only [FSNameMem, hDomIff, and_imp]
      refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr_right fun _ => exists_congr fun r =>
        ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
          ⟨hrP, hrD, hrq, apply (ρ 2) (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hApp⟩, hApp,
            t, ht, htP, htD, hrt⟩,
         fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
          ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht,
            ⟨htP, htD⟩, hrt⟩⟩
    refine Iff.trans (hReal M TransitiveModel.trans _ (fun i => interleave_mem hρ hσ (mp i))) ?_
    have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
    have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
    have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
    have h3 : interleave ρ σ (mp 3) = aleph1In M := interleave_odd ρ σ 0
    have h4 : interleave ρ σ (mp 4) = P₂ := interleave_odd ρ σ 1
    have h5 : interleave ρ σ (mp 5) = ∅ := interleave_odd ρ σ 2
    dsimp only [Function.comp_apply]
    rw [h0, h1, h2, h3, h4, h5]
    exact and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => (hMemIff ∅ ξ ξ hξ hξ).symm)
      (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
          (hMemIff ∅ ξ ∅ hξ (omega_subset_aleph1In ZFSet.omega_zero)).symm)
        (forall_congr' fun p => by
          rw [hDomIff, and_imp]
          exact imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun ξ => imp_congr_right fun hξ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            forall_congr' fun ζ => imp_congr_right fun hζ =>
            imp_congr (hMemIff p ξ η hξ hη).symm (imp_congr (hMemIff p η ζ hη hζ).symm
              (hMemIff p ξ ζ hξ hζ).symm)))
  have hSCDef : Definable3 M (fun α leα F =>
      α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ b3FSIsSigmaCentred M α leα F) :=
    b3_sigmaCentred_book_scDef
  have hPairRaw : Definable3 M (fun α _ F => ZFSet.pair α F ∈ rawBook) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
      PureDelta0.pair_mem 0 1 2
    obtain ⟨ψ, _, hR⟩ := hRaw.exists_formula
    let mp : ℕ → ℕ | 0 => 0 | 1 => 4 | _ => 1
    refine ⟨ψ.reindex mp, fun _ => rawBook, fun _ => hRawM, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hR M TransitiveModel.trans _ (fun i =>
      interleave_mem hρ (fun _ => hRawM) (mp i))).symm
    have h0 : interleave ρ (fun _ => rawBook) (mp 0) = ρ 0 := interleave_even ρ _ 0
    have h1 : interleave ρ (fun _ => rawBook) (mp 1) = ρ 2 := interleave_even ρ _ 2
    have h2 : interleave ρ (fun _ => rawBook) (mp 2) = rawBook := interleave_odd ρ _ 0
    dsimp only [Function.comp_apply]; rw [h0, h1, h2]
  have hGoodDef : Definable3 M GoodRaw :=
    ((DefinablePred.mem_const (i := 0) h2M).and
      (hPairRaw.and (hPreDef.and hSCDef))).of_iff fun ρ _ => by
      dsimp only [GoodRaw]; constructor
      · rintro ⟨hα, hPair, ⟨_, _, hPre⟩, ⟨_, _, hSC⟩⟩; exact ⟨hα, hPair, hPre, hSC⟩
      · rintro ⟨hα, hPair, hPre, hSC⟩
        have hFN : ρ 2 ∈ fsNicePreorders M := (ZFSet.pair_mem_prod.mp (hRawFunc.1 hPair)).2
        exact ⟨hα, hPair, ⟨hα, hFN, hPre⟩, ⟨hα, hFN, hSC⟩⟩
  have hExGoodDef : DefinablePred M (fun ρ => ∃ F ∈ M, GoodRaw (ρ 0) (ρ 1) F) :=
    (hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  let Choose (α leα F : ZFSet.{u}) : Prop :=
    GoodRaw α leα F ∨ (¬ (∃ F' ∈ M, GoodRaw α leα F') ∧ F = Fbad)
  have hChooseDef : Definable3 M Choose :=
    hGoodDef.or ((hExGoodDef.not).and (DefinablePred.eq_const (i := 2) hFbadM))
  have hChooseUniq : ∀ α ∈ M, ∀ leα ∈ M, ∃! F, F ∈ fsNicePreorders M ∧ Choose α leα F := by
    intro α _ leα _
    by_cases hEx : ∃ F' ∈ M, GoodRaw α leα F'
    · obtain ⟨F₀, _, hG₀⟩ := hEx
      have hF₀N : F₀ ∈ fsNicePreorders M := (ZFSet.pair_mem_prod.mp (hRawFunc.1 hG₀.2.1)).2
      refine ⟨F₀, ⟨hF₀N, Or.inl hG₀⟩, fun F ⟨_, hCh⟩ => ?_⟩
      rcases hCh with hG | ⟨hNo, _⟩
      · exact (isFunction_of_isFunc hRawFunc).2 α F F₀ hG.2.1 hG₀.2.1
      · exact (hNo ⟨F₀, TransitiveModel.trans hNiceM hF₀N, hG₀⟩).elim
    · refine ⟨Fbad, ⟨hFbadN, Or.inr ⟨hEx, rfl⟩⟩, fun F ⟨hFN, hCh⟩ => ?_⟩
      rcases hCh with hG | ⟨_, hEq⟩
      · exact (hEx ⟨F, TransitiveModel.trans hNiceM hFN, hG⟩).elim
      · exact hEq
  obtain ⟨book, hBookM, hBookFunc, hBookSpec⟩ := b3_exists_dynamic_fsBook hChooseDef hChooseUniq
  refine ⟨book, hBookM, hBookFunc, fun β hβ2 hGoodβ => ?_, fun F hFN α₀ hα₀2 hAll => ?_⟩
  · rcases hBookSpec β hβ2 with ⟨_, _, _, hSC⟩ | ⟨_, hEq⟩
    · exact hSC
    · let hPβ := fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
      rw [hEq] at hGoodβ
      exact (b3_not_fsIsPreorder_fBad hPβ.one_mem_P (hPβ.le_refl ∅ hPβ.one_mem_P) hGoodβ.1).elim
  · obtain ⟨α, hα2, hα₀α, hRawα⟩ := hRawHit F hFN α₀ hα₀2
    have hPair : ZFSet.pair α F ∈ rawBook :=
      hRawα ▸ pair_apply_mem (isFunction_of_isFunc hRawFunc) ((dom_eq_of_isFunc hRawFunc).symm ▸
        hα2)
    have hGoodF : GoodRaw α (fsIterLe M book α) F :=
      ⟨hα2, hPair, (hAll α hα2 hα₀α).1, (hAll α hα2 hα₀α).2⟩
    refine ⟨α, hα2, hα₀α, ?_⟩
    rcases hBookSpec α hα2 with hG | ⟨hNo, _⟩
    · exact (isFunction_of_isFunc hRawFunc).2 α _ F hG.2.1 hPair
    · exact (hNo ⟨F, TransitiveModel.trans hNiceM hFN, hGoodF⟩).elim

/-- Helper: a single Cohen condition `p ∈ Add(ω, 1)` leaves some `n ∈ ω` outside its domain, so it
can be extended to disagree with any fixed `r ∈ 𝒫^M(ω)`. -/
private theorem m6b_cohen1_exists_disagree {M : Set ZFSet.{u}} [TransitiveModel M]
    {p r : ZFSet.{u}}
    (hp : p ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P) :
    ∃ q ∈ (cohenPoset M (zfNat 1)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).P,
      (cohenPoset M (zfNat 1)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))).Le q p ∧
      ∃ n ∈ ZFSet.omega,
        (n ∈ r ∧ ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ q) ∨
        (n ∉ r ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈ q) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨hpM, hpSub, hpFn, hpDomFin⟩ := (mem_cohenPoset_P h1M).mp hp
  -- Find `n ∈ ω` with `(0, n) ∉ dom p` (since `dom p` is finite while `ω` is infinite).
  have hexN : ∃ n ∈ ZFSet.omega, ZFSet.pair ∅ n ∉ dom p := by
    by_contra hAll; push Not at hAll
    have hInj : HasInjectionIn M ZFSet.omega (dom p) := by
      let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, pr = ZFSet.pair n (ZFSet.pair ∅ n))
        (ZFSet.prod ZFSet.omega (dom p))
      have hfM : f ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ n ∈ ρ 1, ∃ u ∈ ρ 2, u = ZFSet.pair (ρ 3) n ∧ ρ 0 = ZFSet.pair n u) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
            (PureDelta0.isPair 1 0 2)))
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, dom p, ∅] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hW
          · exact dom_mem hpM
          · exact TransitiveModel.empty_mem M)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          exact ⟨fun ⟨n, hn, u, _, hu, hEq⟩ => ⟨n, hn, hu ▸ hEq⟩,
            fun ⟨n, hn, hEq⟩ => ⟨n, hn, ZFSet.pair ∅ n, hAll n hn, rfl, hEq⟩⟩)
          (TransitiveModel.prod_mem hW (dom_mem hpM))
      refine ⟨f, hfM, ⟨ZFSet.sep_subset, fun n hn => ?_⟩, fun n₁ _ n₂ _ u _ h1 h2 => ?_⟩
      · refine ⟨ZFSet.pair ∅ n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hAll n hn⟩,
          n, hn, rfl⟩, fun u hu => ?_⟩
        obtain ⟨_, n', _, hEq⟩ := ZFSet.mem_sep.mp hu
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
      · obtain ⟨_, n₁', _, hEq1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, n₂', _, hEq2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, hEq3⟩ := ZFSet.pair_inj.mp hEq2
        exact (ZFSet.pair_inj.mp hEq3).2
    obtain ⟨k, hkW, hkInj⟩ := (isFiniteIn_iff_exists_hasInjectionIn_omega (dom_mem hpM)).mp hpDomFin
    have hWk : HasInjectionIn M ZFSet.omega k :=
      hasInjectionIn_trans hW (dom_mem hpM) (TransitiveModel.trans hW hkW) hInj hkInj
    exact (isCardinalIn_alephNatIn (M := M) 0).2 k hkW hWk
  obtain ⟨n, hnW, hnNotDom⟩ := hexN
  have hnM : n ∈ M := TransitiveModel.trans hW hnW
  classical
  let b : ZFSet.{u} := if n ∈ r then ∅ else zfNat.{u} 1
  have hb2 : b ∈ zfNat.{u} 2 := by
    dsimp only [b]; split_ifs
    · change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
    · exact zfNat_mem_iff.mpr (by omega)
  have hbM : b ∈ M := TransitiveModel.trans h2M hb2
  let q := insert (ZFSet.pair (ZFSet.pair ∅ n) b) p
  have h01 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := by
    change zfNat.{u} 0 ∈ zfNat.{u} 1; exact zfNat_mem_iff.mpr (by omega)
  have hqP : q ∈ (cohenPoset M (zfNat 1) h1M).P := by
    rw [mem_cohenPoset_P h1M]
    refine ⟨TransitiveModel.insert_mem
        (TransitiveModel.pair_mem (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) hnM) hbM)
        hpM,
      fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
        (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, hnW⟩, hb2⟩)
        (fun h => hpSub h),
      ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
          (fun h => ⟨ZFSet.pair ∅ n, b, h⟩) (fun h => hpFn.1 z h),
       fun x y₁ y₂ h1 h2 => by
         rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
           rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
         · obtain ⟨_, hy⟩ := ZFSet.pair_inj.mp (h1'.trans h2'.symm); exact hy
         · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
           exact (hnNotDom (mem_dom.mpr ⟨y₂, h2'⟩)).elim
         · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
           exact (hnNotDom (mem_dom.mpr ⟨y₁, h1'⟩)).elim
         · exact hpFn.2 x y₁ y₂ h1' h2'⟩,
      ?_⟩
    have hDomEq : dom q = insert (ZFSet.pair ∅ n) (dom p) := by
      ext x; simp only [mem_dom, ZFSet.mem_insert_iff, q]
      constructor
      · rintro ⟨y, hEq | hp'⟩
        · exact Or.inl (ZFSet.pair_inj.mp hEq).1
        · exact Or.inr ⟨y, hp'⟩
      · rintro (rfl | ⟨y, hp'⟩)
        · exact ⟨b, Or.inl rfl⟩
        · exact ⟨y, Or.inr hp'⟩
    rw [hDomEq]
    exact isFiniteIn_insert (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) hnM)
      (dom_mem hpM) hpDomFin
  refine ⟨q, hqP, (cohenPoset_le_iff h1M).mpr ⟨hqP, hp, fun z hz => ZFSet.mem_insert_of_mem _ hz⟩,
    n, hnW, ?_⟩
  by_cases hnr : n ∈ r
  · left; refine ⟨hnr, ?_⟩
    have hbEq : b = ∅ := by simp only [hnr, ↓reduceIte, b]
    simp only [hbEq, ZFSet.mem_insert_iff, true_or, q]
  · right; refine ⟨hnr, ?_⟩
    have hbEq : b = zfNat.{u} 1 := by simp only [hnr, ↓reduceIte, b]
    simp only [hbEq, ZFSet.mem_insert_iff, true_or, q]

/-- `b3MAaleph1SigmaCentred M` implies `¬ CHIn M` (via the countable `σ`-centred poset `Add(ω, 1)`).
-/
private theorem m6b_ma_aleph1_sigmaCentred_implies_not_chIn
    {M : Set ZFSet.{u}} [TransitiveModel M] (hMA : b3MAaleph1SigmaCentred M) :
    ¬ CHIn M := by
  intro hCH
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  let poset := cohenPoset M (zfNat 1) h1M
  have hCnt : IsCountableIn M poset.P := by
    have hDomP : ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) ∈ M :=
      TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M hW) h2M
    have hProd : IsCountableIn M
        (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
      isCountableIn_prod (TransitiveModel.prod_mem h1M hW) h2M
        (isCountableIn_prod h1M hW
          (hasInjectionIn_of_subset h1M (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 1)))
          (hasInjectionIn_of_subset hW fun _ h => h))
        (hasInjectionIn_of_subset h2M (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
    refine isCountableIn_of_subset poset.P_mem (nsvFinSubsetsIn_mem hDomP) (fun p hp => ?_)
      (isCountableIn_nsvFinSubsetsIn hDomP hProd)
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P h1M).mp hp
    exact (mem_nsvFinSubsetsIn hDomP).mpr
      ⟨hpM, hpSub, isFiniteIn_of_isFunction_dom_finite hpM hpFn hpFin⟩
  have hSC : IsSigmaCentredIn M poset := isSigmaCentredIn_of_isCountableIn poset hCnt
  have hPInj : HasInjectionIn M poset.P (aleph1In M) :=
    hasInjectionIn_trans poset.P_mem hW aleph1In_mem hCnt
      (hasInjectionIn_of_subset hW omega_subset_aleph1In)
  -- For each `r ∈ 𝒫^M(ω)`, let `Dr r = { p ∈ poset.P | ∃ n ∈ ω, (n ∈ r ∧ ((0,n),0) ∈ p) ∨ ... }`.
  let Dr (r : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun p =>
    ∃ n ∈ ZFSet.omega,
      (n ∈ r ∧ ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p) ∨
      (n ∉ r ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈ p)) poset.P
  have hDrM : ∀ r ∈ TransitiveModel.powersetIn M ZFSet.omega, Dr r ∈ M := fun r hr => by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ u ∈ ρ 0, ∃ a ∈ u, ∃ c ∈ a, c = ZFSet.pair (ρ 3) n ∧
          ((n ∈ ρ 2 ∧ u = ZFSet.pair c (ρ 3)) ∨ (n ∉ ρ 2 ∧ u = ZFSet.pair c (ρ 4)))) :=
      PureDelta0.bex 1 (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
        ((PureDelta0.isPair 7 3 0).and
          (((PureDelta0.mem 3 6).and (PureDelta0.isPair 0 7 2)).or
           (((PureDelta0.mem 3 6).not).and (PureDelta0.isPair 0 8 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, r, ∅, zfNat 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact TransitiveModel.trans hPW hr
      · exact TransitiveModel.empty_mem M
      · exact h1M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨n, hn, u, hu, _, _, c, _, rfl, (⟨hnr, rfl⟩ | ⟨hnr, rfl⟩)⟩
        · exact ⟨n, hn, Or.inl ⟨hnr, hu⟩⟩
        · exact ⟨n, hn, Or.inr ⟨hnr, hu⟩⟩
      · rintro ⟨n, hn, (⟨hnr, hu⟩ | ⟨hnr, hu⟩)⟩
        · exact ⟨n, hn, ZFSet.pair (ZFSet.pair ∅ n) ∅, hu, {ZFSet.pair ∅ n},
            ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ∅ n, ZFSet.mem_singleton.mpr rfl,
            rfl, Or.inl ⟨hnr, rfl⟩⟩
        · exact ⟨n, hn, ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1), hu, {ZFSet.pair ∅ n},
            ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ∅ n, ZFSet.mem_singleton.mpr rfl,
            rfl, Or.inr ⟨hnr, rfl⟩⟩) poset.P_mem
  have hDrDef : Definable2 M (fun r D => D = Dr r) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ p ∈ ρ 1, p ∈ ρ 2 ∧ ∃ n ∈ ρ 3, ∃ u ∈ p, ∃ a ∈ u, ∃ c ∈ a, c = ZFSet.pair (ρ 4) n ∧
          ((n ∈ ρ 0 ∧ u = ZFSet.pair c (ρ 4)) ∨ (n ∉ ρ 0 ∧ u = ZFSet.pair c (ρ 5)))) ∧
        (∀ p ∈ ρ 2, (∃ n ∈ ρ 3, ∃ u ∈ p, ∃ a ∈ u, ∃ c ∈ a, c = ZFSet.pair (ρ 4) n ∧
          ((n ∈ ρ 0 ∧ u = ZFSet.pair c (ρ 4)) ∨ (n ∉ ρ 0 ∧ u = ZFSet.pair c (ρ 5)))) →
          p ∈ ρ 1)) :=
      (PureDelta0.ball 1 ((PureDelta0.mem 0 3).and
        (PureDelta0.bex 4 (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 9 3 0).and
            (((PureDelta0.mem 3 5).and (PureDelta0.isPair 0 9 2)).or
             (((PureDelta0.mem 3 5).not).and (PureDelta0.isPair 0 10 2)))))))))).and
      (PureDelta0.ball 2 ((PureDelta0.bex 4 (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
        ((PureDelta0.isPair 9 3 0).and
          (((PureDelta0.mem 3 5).and (PureDelta0.isPair 0 9 2)).or
           (((PureDelta0.mem 3 5).not).and (PureDelta0.isPair 0 10 2)))))))).imp
        (PureDelta0.mem 0 2)))
    have hSpec := (PureDelta0.toDefinablePred (M := M) hRaw).reindex
      (fun | 0 => 4 | 1 => 5 | 2 => 0 | 3 => 1 | 4 => 2 | _ => 3)
    exact ((((hSpec.spec poset.P_mem).spec hW).spec (TransitiveModel.empty_mem M)).spec h1M).of_iff
      fun ρ _ => by
        simp only [envCons_zero, envCons_succ, Function.comp_apply]
        have hEquiv : ∀ p : ZFSet.{u}, (∃ n ∈ ZFSet.omega, ∃ u ∈ p, ∃ a ∈ u, ∃ c ∈ a,
            c = ZFSet.pair ∅ n ∧
              ((n ∈ ρ 0 ∧ u = ZFSet.pair c ∅) ∨ (n ∉ ρ 0 ∧ u = ZFSet.pair c (zfNat 1)))) ↔
            ∃ n ∈ ZFSet.omega,
              (n ∈ ρ 0 ∧ ZFSet.pair (ZFSet.pair ∅ n) ∅ ∈ p) ∨
              (n ∉ ρ 0 ∧ ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈ p) := fun p => by
          constructor
          · rintro ⟨n, hn, u, hu, _, _, c, _, rfl, (⟨hnr, rfl⟩ | ⟨hnr, rfl⟩)⟩
            · exact ⟨n, hn, Or.inl ⟨hnr, hu⟩⟩
            · exact ⟨n, hn, Or.inr ⟨hnr, hu⟩⟩
          · rintro ⟨n, hn, (⟨hnr, hu⟩ | ⟨hnr, hu⟩)⟩
            · exact ⟨n, hn, ZFSet.pair (ZFSet.pair ∅ n) ∅, hu, {ZFSet.pair ∅ n},
                ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ∅ n, ZFSet.mem_singleton.mpr rfl,
                rfl, Or.inl ⟨hnr, rfl⟩⟩
            · exact ⟨n, hn, ZFSet.pair (ZFSet.pair ∅ n) (zfNat 1), hu, {ZFSet.pair ∅ n},
                ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ∅ n, ZFSet.mem_singleton.mpr rfl,
                rfl, Or.inr ⟨hnr, rfl⟩⟩
        constructor
        · rintro ⟨h1, h2⟩
          ext p; rw [ZFSet.mem_sep]
          exact ⟨fun hp => let ⟨hpP, hE⟩ := h1 p hp; ⟨hpP, (hEquiv p).mp hE⟩,
            fun ⟨hpP, hE⟩ => h2 p hpP ((hEquiv p).mpr hE)⟩
        · intro hEq; rw [hEq]
          exact ⟨fun p hp => let ⟨hpP, hE⟩ := ZFSet.mem_sep.mp hp; ⟨hpP, (hEquiv p).mpr hE⟩,
            fun p hpP hE => ZFSet.mem_sep.mpr ⟨hpP, (hEquiv p).mp hE⟩⟩
  obtain ⟨𝒟, h𝒟M, h𝒟Spec⟩ := TransitiveModel.replacement_of_definable hDrDef hPW
    (fun r hr => ⟨Dr r, ⟨hDrM r hr, rfl⟩, fun _ ⟨_, h⟩ => h⟩)
  -- `𝒟` injects into `ω₁^M` via surjection `𝒫^M(ω) → 𝒟` and `hCH`!
  have h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M) := by
    let mapD := ZFSet.sep (fun pr => ∃ r ∈ TransitiveModel.powersetIn M ZFSet.omega,
        pr = ZFSet.pair r (Dr r)) (ZFSet.prod (TransitiveModel.powersetIn M ZFSet.omega) 𝒟)
    have hMapDM : mapD ∈ M := by
      have hT := TransitiveModel.trans (M := M)
      have hNe := TransitiveModel.nonempty (M := M)
      have hD1 : Definable1 M (fun pr => ∃ r ∈ TransitiveModel.powersetIn M ZFSet.omega,
          ∃ D ∈ 𝒟, D = Dr r ∧ pr = ZFSet.pair r D) :=
        DefinablePred.bex_const hT hPW (DefinablePred.bex_const hT h𝒟M
          ((hDrDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (Delta0Pred.isPair hT hNe 1 0 2).toDefinable))
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ =>
        ⟨fun ⟨r, hr, D, _, hD, hEq⟩ => ⟨r, hr, hD ▸ hEq⟩,
         fun ⟨r, hr, hEq⟩ => ⟨r, hr, Dr r, (h𝒟Spec _).mpr ⟨hDrM r hr, r, hr, rfl⟩, rfl, hEq⟩⟩)
        (TransitiveModel.prod_mem hPW h𝒟M)
    have hSurj : HasSurjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) 𝒟 := by
      refine ⟨mapD, hMapDM, ⟨ZFSet.sep_subset, fun r hr => ?_⟩, fun D hD => ?_⟩
      · refine ⟨Dr r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hr, (h𝒟Spec _).mpr ⟨hDrM r hr, r, hr, rfl⟩⟩, r, hr, rfl⟩, fun D' hD' => ?_⟩
        obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hD'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
      · obtain ⟨_, r, hr, rfl⟩ := (h𝒟Spec D).mp hD
        exact ⟨r, hr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hD⟩, r, hr, rfl⟩⟩
    exact hasInjectionIn_trans h𝒟M hPW aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn h𝒟M hPW hSurj) hCH
  have h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD p hp => by
    obtain ⟨_, r, _, rfl⟩ := (h𝒟Spec D).mp hD
    obtain ⟨q, hqP, hqp, hDis⟩ := m6b_cohen1_exists_disagree (r := r) hp
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, hDis⟩, hqp⟩
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hSC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  -- Assemble the generic real `g = { n ∈ ω | ∃ p ∈ H, ((0, n), 1) ∈ p } ∈ 𝒫^M(ω)`!
  let g := ZFSet.sep (fun n => ∃ p ∈ H, ZFSet.pair (ZFSet.pair ∅ n) (zfNat.{u} 1) ∈ p) ZFSet.omega
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ u ∈ p, ∃ a ∈ u, ∃ c ∈ a, c = ZFSet.pair (ρ 2) (ρ 0) ∧
          u = ZFSet.pair c (ρ 3)) :=
      PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0 (PureDelta0.bex 0
        ((PureDelta0.isPair 6 4 0).and (PureDelta0.isPair 0 7 2)))))
    have hD1 := hRaw.toDefinable1 (M := M) [H, ∅, zfNat 1] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hHM
      · exact TransitiveModel.empty_mem M
      · exact h1M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨p, hp, u, hup, _, _, c, _, hc, hu⟩ => ⟨p, hp, hc ▸ hu ▸ hup⟩,
        fun ⟨p, hp, hup⟩ => ⟨p, hp, ZFSet.pair (ZFSet.pair ∅ (ρ 0)) (zfNat 1), hup,
          {ZFSet.pair ∅ (ρ 0)}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ∅ (ρ 0),
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩) hW
  have hgPW : g ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hgM, ZFSet.sep_subset⟩
  obtain ⟨p, hpH, hpDg⟩ := hHMeet (Dr g) ((h𝒟Spec _).mpr ⟨hDrM g hgPW, g, hgPW, rfl⟩)
  obtain ⟨_, n, hnW, (⟨hng, hp0⟩ | ⟨hng, hp1⟩)⟩ := ZFSet.mem_sep.mp hpDg
  · obtain ⟨_, q, hqH, hq1⟩ := ZFSet.mem_sep.mp hng
    obtain ⟨r, hrH, hrp, hrq⟩ := hHDir p hpH q hqH
    have hrFn := ((mem_cohenPoset_P h1M).mp (hHSub hrH)).2.2.1
    have hpr : p ⊆ r := ((cohenPoset_le_iff h1M).mp hrp).2.2
    have hqr : q ⊆ r := ((cohenPoset_le_iff h1M).mp hrq).2.2
    have h01 : (∅ : ZFSet.{u}) = zfNat.{u} 1 := hrFn.2 _ _ _ (hpr hp0) (hqr hq1)
    have h0ne1 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h => by have := zfNat_injective h; omega
    exact h0ne1 h01
  · exact hng (ZFSet.mem_sep.mpr ⟨hnW, p, hpH, hp1⟩)

end M6bSigmaCentredIter

/-! ## Section 5: Model 6b (`ST + MA(σ-centred) + ¬CH + ExistsSigmaCentredNSVTower`) -/

section Model6bNSV

/-- **Model 6b (`ST + MA(σ-centred) + ¬CH + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠 + ExistsSigmaCentredNSVTower`):**
there exists a countable transitive model `M₆b` of ZFC simultaneously satisfying:
* a normal binary Souslin tree (`ExistsBinarySouslinTreeIn`),
* full `MA(σ-centred)` (`MartinAxiomSigmaCentredIn`),
* `¬ CH`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`,
* `𝔭 = 𝔠`, `𝔱 = 𝔠`, `¬ MA(ℵ₁)`,
* an increasing `ω₁`-tower whose NSV club posets `P(A, C)` are all `σ`-centred
  (`ExistsSigmaCentredNSVTowerIn`, hence also `ExistsNSVTowerIn`).

Constructed in three ccc forcing steps over `M₀ = L ⊨ GCH + ⋄`:
1. Add one Cohen real `c` via `Add(ω, 1)`, preserving `T₀` and `2^{ℵ₁} = ℵ₂`.
2. Force with the finite-support NSV product `Q = nsvProdPoset M₀ M₁`, which preserves `T₀`
   (`nsvProdPoset_preserves_binarySouslinTree`), preserves `2^{ℵ₁} = ℵ₂`, and makes every
   ground-model club poset `nsvPoset M₁ A C₀` `σ`-centred.
3. Force with the length-`ω₂` finite-support iteration of `σ`-centred posets of size `≤ ℵ₁` over
   `M₂`, which preserves `T₀` (`fsIter_sigmaCentred_preserves_binarySouslinTree`), forces
   `MA(σ-centred) + ¬CH + 𝔠 = ℵ₂ + 2^{ℵ₁} = 𝔠`, and keeps every club poset `nsvPoset M₆b A C`
   `σ`-centred via `ccc_club_contains_ground_club` and
   `nsvPoset_isSigmaCentredIn_of_separating_seq`. -/
theorem exists_ctm_model6b_st_ma_sigma_centred_nsv :
    ∃ M₆b : CTM.{u},
      ExistsBinarySouslinTreeIn M₆b.carrier ∧
      MartinAxiomSigmaCentredIn M₆b.carrier ∧
      ¬ CHIn M₆b.carrier ∧
      ContinuumEqAleph2In M₆b.carrier ∧
      PowerAleph1EqContinuumIn M₆b.carrier ∧
      ExistsSigmaCentredNSVTowerIn M₆b.carrier := by
  -- Step 0: Constructible ground model `M₀ ⊨ GCH + ⋄` carrying `B` (tower) and `T₀` (Souslin tree).
  obtain ⟨M₀, _, hGCH₀, hDiam₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  obtain ⟨B, hBM₀, hBTower₀⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH₀)
  obtain ⟨T₀, hT₀M₀, hST₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hDiam₀.2
  -- Step 1: Add one Cohen real `c` to obtain `M₁ = M₀[c]`.
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have hcCnt : IsCountableIn M₀.carrier poset_c.P := by
    have h2NatM : zfNat.{u} 2 ∈ M₀.carrier :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
    have hDomP : ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2) ∈ M₀.carrier :=
      TransitiveModel.prod_mem (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2NatM
    have hProd : IsCountableIn M₀.carrier
        (ZFSet.prod (ZFSet.prod (zfNat.{u} 1) ZFSet.omega) (zfNat.{u} 2)) :=
      isCountableIn_prod (TransitiveModel.prod_mem h1NatM TransitiveModel.omega_mem) h2NatM
        (isCountableIn_prod h1NatM TransitiveModel.omega_mem
          (hasInjectionIn_of_subset h1NatM (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 1)))
          (hasInjectionIn_of_subset TransitiveModel.omega_mem fun _ h => h))
        (hasInjectionIn_of_subset h2NatM (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)))
    refine isCountableIn_of_subset poset_c.P_mem (nsvFinSubsetsIn_mem hDomP) (fun p hp => ?_)
      (isCountableIn_nsvFinSubsetsIn hDomP hProd)
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P h1NatM).mp hp
    exact (mem_nsvFinSubsetsIn hDomP).mpr
      ⟨hpM, hpSub, isFiniteIn_of_isFunction_dom_finite hpM hpFn hpFin⟩
  have hcInj : HasInjectionIn M₀.carrier poset_c.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans poset_c.P_mem TransitiveModel.omega_mem aleph2In_mem hcCnt
      (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ poset_c poset_c.one_mem_P
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have h1Eq01 : aleph1In M₁.carrier = aleph1In M₀.carrier :=
    ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  have h2Eq01 : aleph2In M₁.carrier = aleph2In M₀.carrier :=
    ccc_aleph2In_eq M₀ poset_c hCCC_c hGc
  have hPow1To2_1 : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) (aleph2In M₁.carrier) :=
    (ccc_aleph2_poset_cardinal_bounds M₀ poset_c hCCC_c hcInj hGCH₀ hGc).2.1
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hBM₀ hBTower₀ hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  have hcSub : c ⊆ ZFSet.omega := fun n hn => ((mem_cohenReal1_iff M₀ hGc).mp hn).1
  -- Step 2: Force with `Q = nsvProdPoset M₀ M₁`, preserving `T₀` and `2^{ℵ₁} = ℵ₂`.
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  have hCCC_Q : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hBM₀ hBTower₀ hGc
  have hQInj : HasInjectionIn M₁.carrier Q.P (aleph2In M₁.carrier) :=
    hasInjectionIn_nsvProdPoset_aleph2 hSub01 hGCH₀ h2Eq01 hBM₀ hcM₁
  obtain ⟨H, hH, _⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hCCC_Q hH
  have hST₂ : IsBinarySouslinTreeIn M₂.carrier T₀ :=
    nsvProdPoset_preserves_binarySouslinTree M₀ hBM₀ hBTower₀ hT₀M₀ hST₀ hGc hH
  have hPow1To2_2 : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph1In M₂.carrier)) (aleph2In M₂.carrier) :=
    (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hCCC_Q hQInj hPow1To2_1 hH).2
  -- Step 3: Length-`ω₂` FS iteration of `σ`-centred posets of size `≤ ℵ₁` over `M₂`.
  obtain ⟨book, hBookM, hBookFunc, hBookSC, hBookHit⟩ :=
    b3_exists_sigmaCentred_book (M := M₂.carrier) hPow1To2_2
  let P₂ := fsIterPoset M₂.carrier book hBookM hBookFunc (aleph2In M₂.carrier)
    (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₂.carrier P₂ :=
    fsIter_hasCCC M₂ hBookM hBookFunc (aleph2In M₂.carrier) (ZFSet.mem_insert _ _)
  have hP₂Inj : HasInjectionIn M₂.carrier P₂.P (aleph2In M₂.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₂.carrier)
  obtain ⟨K, hK, _⟩ := exists_generic M₂ P₂ P₂.one_mem_P
  let M₆b := M₂.extend P₂ hK
  have : TransitiveModel M₆b.carrier := M₆b.model
  have hSub26 : M₂.carrier ⊆ M₆b.carrier := subset_genericExtension P₂ hK.one_mem
  have h1Eq26 : aleph1In M₆b.carrier = aleph1In M₂.carrier := ccc_aleph1In_eq M₂ P₂ hCCC₂ hK
  obtain ⟨hPowWTo2, hPow1To2⟩ :=
    ccc_aleph2_poset_pow1To2_of_pow1To2 M₂ P₂ hCCC₂ hP₂Inj hPow1To2_2 hK
  -- Verify all Model 6b properties!
  have hST : ExistsBinarySouslinTreeIn M₆b.carrier :=
    ⟨T₀, hSub26 (hSub12 (hSub01 hT₀M₀)),
      fsIter_sigmaCentred_preserves_binarySouslinTree M₂ hBookM hBookFunc
        (fun β hβ2 hGood Gβ hGβ => (b3_fsIter_isSigmaCentred_iff M₂ hBookM hBookFunc
          (ZFSet.mem_insert_of_mem _ hβ2) (apply_mem_codomain hBookFunc hβ2) hGood.1).mp
          (hBookSC β hβ2 hGood) Gβ hGβ)
        (ZFSet.mem_insert _ _) hK (hSub12 (hSub01 hT₀M₀)) hST₂⟩
  have hMA1SC : b3MAaleph1SigmaCentred M₆b.carrier :=
    b3_fsIter_satisfies_MA_aleph1_sigmaCentred M₂ hBookM hBookFunc hBookHit hK
  have hNotCH : ¬ CHIn M₆b.carrier := m6b_ma_aleph1_sigmaCentred_implies_not_chIn hMA1SC
  have h2ToPowW : HasInjectionIn M₆b.carrier (aleph2In M₆b.carrier)
      (TransitiveModel.powersetIn M₆b.carrier ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have hC2 : ContinuumEqAleph2In M₆b.carrier := ⟨h2ToPowW, hPowWTo2⟩
  have hMASC : MartinAxiomSigmaCentredIn M₆b.carrier :=
    b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA1SC hC2
  have hP1 : PowerAleph1EqContinuumIn M₆b.carrier :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hSub16 : M₁.carrier ⊆ M₆b.carrier := fun _ hx => hSub26 (hSub12 hx)
  have h1Eq16 : aleph1In M₆b.carrier = aleph1In M₁.carrier := h1Eq26.trans h1Eq12
  have hAM₆ : A ∈ M₆b.carrier := hSub16 hAM₁
  have hATower₆ : IsIncOmega1TowerIn M₆b.carrier A := by
    refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq16 ▸ hα)⟩,
      fun α hα => hATower₁.2.1 α (h1Eq16 ▸ hα),
      fun α hα β hβ => hATower₁.2.2 α (h1Eq16 ▸ hα) β (h1Eq16 ▸ hβ)⟩
    obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
    obtain ⟨haM₁, haSub⟩ :=
      (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨h1Eq16.symm ▸ hα,
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub16 haM₁, haSub⟩⟩
  have hNSVSC : ExistsSigmaCentredNSVTowerIn M₆b.carrier := by
    refine ⟨A, hAM₆, hATower₆, fun C hCM₆ hClub₆ => ?_⟩
    obtain ⟨C₂, hC₂M₂, hClub₂, hC₂Sub⟩ :=
      ccc_club_contains_ground_club M₂ P₂ hCCC₂ hK hCM₆ hClub₆
    obtain ⟨C₁, hC₁M₁, hClub₁, hC₁Sub⟩ :=
      ccc_club_contains_ground_club M₁ Q hCCC_Q hH hC₂M₂ hClub₂
    obtain ⟨C₀, hC₀M₀, hClub₀, hC₀Sub⟩ :=
      ccc_club_contains_ground_club M₀ poset_c hCCC_c hGc hC₁M₁ hClub₁
    have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hClub₀⟩
    obtain ⟨XSeq, hXSeqM₂, hSep⟩ :=
      nsvProdPoset_generic_separates M₁ hSub01 h1Eq01 hBM₀ hcM₁ hcSub hAM₁ hAEq hH hC₀In
    have hC₀M₁ : C₀ ∈ M₁.carrier := hSub01 hC₀M₀
    have hC₀M₆ : C₀ ∈ M₆b.carrier := hSub16 hC₀M₁
    have hC₀SubC : C₀ ⊆ C := fun x hx => hC₂Sub (hC₁Sub (hC₀Sub hx))
    have hPEq : nsvPosetP M₆b.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub16 h1Eq16 hC₀M₁
    refine nsvPoset_isSigmaCentredIn_of_separating_seq hAM₆ hCM₆ (hSub26 hXSeqM₂)
      fun F₀ F₁ hF => hSep F₀ F₁ (hPEq ▸ ?_)
    obtain ⟨F₀', hF₀', F₁', hF₁', hEq, hDisj⟩ := (mem_nsvPoset_P hAM₆ hCM₆).mp hF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨hF₀M, hF₀S, hF₀Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM₆)).mp hF₀'
    obtain ⟨hF₁M, hF₁S, hF₁Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM₆)).mp hF₁'
    exact (mem_nsvPoset_P hAM₆ hC₀M₆).mpr
      ⟨F₀, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M₆)).mpr
        ⟨hF₀M, fun t ht => nsvTriplesIn_anti hC₀SubC (hF₀S ht), hF₀Fin⟩,
       F₁, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M₆)).mpr
        ⟨hF₁M, fun t ht => nsvTriplesIn_anti hC₀SubC (hF₁S ht), hF₁Fin⟩, rfl, hDisj⟩
  exact ⟨M₆b, hST, hMASC, hNotCH, hC2, hP1, hNSVSC⟩

/-- Relative consistency of `ExistsSigmaCentredNSVTowerIn` with ZFC (expressed via
`existsSigmaCentredNSVTowerSentence`). -/
theorem not_provable_zfc_not_existsSigmaCentredNSVTower :
    ¬ Provable zfcTheory (.not existsSigmaCentredNSVTowerSentence) := by
  apply not_provable_zfc_not_of_ctm
  obtain ⟨M, _, _, _, _, _, hNSVSC⟩ := exists_ctm_model6b_st_ma_sigma_centred_nsv.{0}
  exact ⟨M, satisfies_existsSigmaCentredNSVTowerSentence.mpr hNSVSC⟩

end Model6bNSV

end TopologyByExample.Forcing
