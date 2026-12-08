/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.NSVGammaNModel
public import TopologyByExample.Forcing.Examples.SigmaCentredAndCompletion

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

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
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
    rw [realize_bex_of_transitive hT (by simpa using hpM')] at ha
    obtain ⟨b, hbp, hb⟩ := ha
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hap)] at hb
    obtain ⟨F₀', hF₀'a, hF₀'⟩ := hb
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hbp)] at hF₀'
    obtain ⟨F₁', hF₁'b, hF₁'⟩ := hF₀'
    rw [realize_and, realize_isPair hT (by simpa using hpM'),
      realize_bex_of_transitive hT (by simpa using hqM')] at hF₁'
    obtain ⟨hpEq', c, hcq, hc⟩ := hF₁'
    simp only [envCons_zero, envCons_succ, hp] at hpEq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpEq'.symm.trans hpEq)
    rw [realize_bex_of_transitive hT (by simpa using hqM')] at hc
    obtain ⟨d, hdq, hd⟩ := hc
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hcq)] at hd
    obtain ⟨G₀', hG₀'c, hG₀'⟩ := hd
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hdq)] at hG₀'
    obtain ⟨G₁', hG₁'d, hG₁'⟩ := hG₀'
    rw [realize_and, realize_isPair hT (by simpa using hqM'), realize_and,
      realize_subset hT (by simpa using hT (hT hqM' hcq) hG₀'c),
      realize_subset hT (by simpa using hT (hT hqM' hdq) hG₁'d)] at hG₁'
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
    rw [realize_bex_of_transitive hT (by simpa using hpM')]
    refine ⟨{F₀, F₁}, hbP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' haP)]
    refine ⟨F₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hbP)]
    refine ⟨F₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_isPair hT (by simpa using hpM'),
      realize_bex_of_transitive hT (by simpa using hqM')]
    refine ⟨by simpa [hp] using hpEq, {G₀}, hcQ, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hqM')]
    refine ⟨{G₀, G₁}, hdQ, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hcQ)]
    refine ⟨G₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hdQ)]
    refine ⟨G₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_isPair hT (by simpa using hqM'), realize_and,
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
    rw [realize_isPowersetF (by simpa using hW) hpwM] at hPW'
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
    rw [realize_isFunc hT hPM (by simpa using hW) hfM] at hfFunc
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
      realize_bex_of_transitive hT (by simpa using hPM)] at hCF
    have hHyp : F ⊆ (nsvPoset M A C hAM hCM).P ∧ IsFiniteIn M F ∧
        ∀ p ∈ F, Realize M (pairMemF 0 2 3) (envCons p (envCons F (envCons n (envCons f
          (envCons (nsvPoset M A C hAM hCM).P (envCons C (envCons A
            (envCons (TransitiveModel.powersetIn M ZFSet.omega)
              (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅))))))))))) :=
      ⟨hFSub, hFFin', fun p hp => by
        rw [realize_pairMemF (by simpa using hfM)]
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
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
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
    · rw [realize_isFunc hT hPM (by simpa using hW) hfM]
      exact hfFunc
    · rw [realize_ball_of_transitive hT (by simpa using hW)]
      intro n hnW
      rw [realize_all]
      intro F hFM
      rw [realize_imp, realize_and, realize_subset hT hFM, realize_and,
        realize_nsvIsFiniteF (w := 8) (F := 0) rfl hFM,
        realize_ball_of_transitive hT hFM,
        realize_bex_of_transitive hT (by simpa using hPM)]
      rintro ⟨hFSub, hFFin', hAllF⟩
      have hFFin : F ∈ nsvFinSubsetsIn M P :=
        (mem_nsvFinSubsetsIn hPM).mpr ⟨hFM, hFSub, hFFin'⟩
      obtain ⟨r, hrP, hrLe⟩ := hCent n hnW F hFFin fun p hp => by
        have h1 := hAllF p hp
        rwa [realize_pairMemF (by simpa using hfM)] at h1
      refine ⟨r, hrP, ?_⟩
      rw [realize_ball_of_transitive hT (by simpa using hFM)]
      intro p hp
      rw [realize_nsvLeF (p := 1) (q := 0) rfl rfl hAM hCM hrP (hFSub hp)]
      exact hrLe p hp

end SigmaCentredNSVTowerSentence

/-! ## Section 2: Minimality of generic extensions and product-forcing commutativity -/

section GenericExtensionMinimalityAndProductComm

private theorem pureDelta0_toDefinablePred {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : (ℕ → ZFSet.{u}) → Prop} (h : PureDelta0 P) : DefinablePred M P := by
  obtain ⟨φ, _, hR⟩ := h.exists_formula
  refine ⟨φ.reindex (fun n => 2 * n), fun _ => ∅, fun _ => TransitiveModel.empty_mem M,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hEq : (interleave ρ (fun _ => ∅) ∘ fun n => 2 * n) = ρ := by
    funext i; exact interleave_even ρ _ i
  rw [hEq]
  exact (hR M TransitiveModel.trans ρ hρ).symm

private def valRecStep (GSet x r : ZFSet.{u}) : ZFSet.{u} :=
  let prev := ZFSet.sUnion (ran r)
  let valx := ZFSet.sep
    (fun v => ∃ σ ∈ dom prev, ∃ p ∈ GSet, ZFSet.pair σ p ∈ x ∧ ZFSet.pair σ v ∈ prev)
    (ran prev)
  insert (ZFSet.pair x valx) prev

private theorem valRecStep_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {GSet x r : ZFSet.{u}} (hGN : GSet ∈ N) (hxN : x ∈ N) (hrN : r ∈ N) :
    valRecStep GSet x r ∈ N := by
  let prev := ZFSet.sUnion (ran r)
  have hPrevN : prev ∈ N := TransitiveModel.sUnion_mem (ran_mem hrN)
  have hDomN : dom prev ∈ N := dom_mem hPrevN
  have hRanN : ran prev ∈ N := ran_mem hPrevN
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ σ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair σ p ∈ ρ 3 ∧ ZFSet.pair σ (ρ 0) ∈ ρ 4) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
      (PureDelta0.pair_mem 1 2 6)))
  have hD1 := hRaw.toDefinable1 (M := N) [dom prev, GSet, x, prev] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl <;> assumption)
  have hValxN : ZFSet.sep
      (fun v => ∃ σ ∈ dom prev, ∃ p ∈ GSet, ZFSet.pair σ p ∈ x ∧ ZFSet.pair σ v ∈ prev)
      (ran prev) ∈ N :=
    TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hRanN
  exact TransitiveModel.insert_mem (TransitiveModel.pair_mem hxN hValxN) hPrevN

private theorem definable3_valRecStep {N : Set ZFSet.{u}} [TransitiveModel N]
    {GSet : ZFSet.{u}} (hGN : GSet ∈ N) :
    Definable3 N (fun x r y => y = valRecStep GSet x r) := by
  have hPrevDef : Definable2 N (fun r prev => prev = ZFSet.sUnion (ran r)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 1, ∃ pr ∈ ρ 0, ∃ u ∈ pr, ∃ a ∈ u, ∃ v ∈ pr, ∃ b ∈ v,
          pr = ZFSet.pair a b ∧ z ∈ b) ∧
        (∀ pr ∈ ρ 0, ∀ u ∈ pr, ∀ a ∈ u, ∀ v ∈ pr, ∀ b ∈ v,
          pr = ZFSet.pair a b → ∀ z ∈ b, z ∈ ρ 1)) :=
      (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
        (PureDelta0.bex 2 (PureDelta0.bex 0 ((PureDelta0.isPair 2 0 4).and
          (PureDelta0.mem 5 0)))))))).and
      (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.ball 0
        (PureDelta0.ball 2 (PureDelta0.ball 0 ((PureDelta0.isPair 2 0 4).imp
          (PureDelta0.ball 0 (PureDelta0.mem 0 7))))))))
    exact (pureDelta0_toDefinablePred (M := N) hRaw).of_iff fun ρ _ => by
      constructor
      · rintro ⟨h1, h2⟩
        ext z
        rw [ZFSet.mem_sUnion]
        constructor
        · intro hz
          obtain ⟨pr, hpr, u, _, a, _, v, _, b, _, rfl, hzb⟩ := h1 z hz
          exact ⟨b, mem_ran.mpr ⟨a, hpr⟩, hzb⟩
        · rintro ⟨b, hb, hzb⟩
          obtain ⟨a, hab⟩ := mem_ran.mp hb
          exact h2 (ZFSet.pair a b) hab {a} (ZFSet.mem_pair.mpr (Or.inl rfl)) a
            (ZFSet.mem_singleton.mpr rfl) {a, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
            (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl z hzb
      · rintro hEq
        change ρ 1 = ZFSet.sUnion (ran (ρ 0)) at hEq
        rw [hEq]
        refine ⟨fun z hz => ?_, fun pr hpr u _ a _ v _ b _ hprEq z hzb => ?_⟩
        · obtain ⟨b, hb, hzb⟩ := ZFSet.mem_sUnion.mp hz
          obtain ⟨a, hab⟩ := mem_ran.mp hb
          exact ⟨ZFSet.pair a b, hab, {a}, ZFSet.mem_pair.mpr (Or.inl rfl), a,
            ZFSet.mem_singleton.mpr rfl, {a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b,
            ZFSet.mem_pair.mpr (Or.inr rfl), rfl, hzb⟩
        · exact ZFSet.mem_sUnion.mpr ⟨b, mem_ran.mpr ⟨a, hprEq ▸ hpr⟩, hzb⟩
  -- Definability of `valx = sep (...) (ran prev)` (env `0=x, 1=prev, 2=valx, 3=GSet`).
  have hValxDef : DefinablePred N (fun ρ =>
      ρ 2 = ZFSet.sep (fun v => ∃ σ ∈ dom (ρ 1), ∃ p ∈ GSet,
        ZFSet.pair σ p ∈ ρ 0 ∧ ZFSet.pair σ v ∈ ρ 1) (ran (ρ 1))) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ v ∈ ρ 2, ∃ pr ∈ ρ 1, ∃ u ∈ pr, ∃ σ ∈ u, ∃ p ∈ ρ 3,
          pr = ZFSet.pair σ v ∧ ZFSet.pair σ p ∈ ρ 0) ∧
        (∀ pr ∈ ρ 1, ∀ u ∈ pr, ∀ σ ∈ u, ∀ w ∈ pr, ∀ v ∈ w,
          pr = ZFSet.pair σ v → (∃ p ∈ ρ 3, ZFSet.pair σ p ∈ ρ 0) → v ∈ ρ 2)) :=
      (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.bex 0 (PureDelta0.bex 0
        (PureDelta0.bex 7 ((PureDelta0.isPair 1 4 3).and (PureDelta0.pair_mem 1 0 5))))))).and
      (PureDelta0.ball 1 (PureDelta0.ball 0 (PureDelta0.ball 0 (PureDelta0.ball 2 (PureDelta0.ball 0
        ((PureDelta0.isPair 2 0 4).imp
          ((PureDelta0.bex 8 (PureDelta0.pair_mem 3 0 6)).imp (PureDelta0.mem 0 7))))))))
    have hD := (pureDelta0_toDefinablePred (M := N) hRaw).reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)
    exact (hD.spec hGN).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      constructor
      · rintro ⟨h1, h2⟩
        ext v
        rw [ZFSet.mem_sep]
        constructor
        · intro hv
          obtain ⟨pr, hpr, u, _, σ, _, p, hpG, rfl, hσp⟩ := h1 v hv
          exact ⟨mem_ran.mpr ⟨σ, hpr⟩, σ, mem_dom.mpr ⟨v, hpr⟩, p, hpG, hσp, hpr⟩
        · rintro ⟨_, σ, _, p, hpG, hσp, hσv⟩
          exact h2 (ZFSet.pair σ v) hσv {σ} (ZFSet.mem_pair.mpr (Or.inl rfl)) σ
            (ZFSet.mem_singleton.mpr rfl) {σ, v} (ZFSet.mem_pair.mpr (Or.inr rfl)) v
            (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl ⟨p, hpG, hσp⟩
      · intro hEq
        rw [hEq]
        refine ⟨fun v hv => ?_, fun pr hpr u _ σ _ w _ v _ hprEq ⟨p, hpG, hσp⟩ => ?_⟩
        · obtain ⟨_, σ, _, p, hpG, hσp, hσv⟩ := ZFSet.mem_sep.mp hv
          exact ⟨ZFSet.pair σ v, hσv, {σ}, ZFSet.mem_pair.mpr (Or.inl rfl), σ,
            ZFSet.mem_singleton.mpr rfl, p, hpG, rfl, hσp⟩
        · exact ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨σ, hprEq ▸ hpr⟩, σ,
            mem_dom.mpr ⟨v, hprEq ▸ hpr⟩, p, hpG, hσp, hprEq ▸ hpr⟩
  -- Definability of `y = insert (ZFSet.pair x valx) prev` (env `0=valx, 1=prev, 2=x, 3=r, 4=y`).
  have hInsDef : DefinablePred N (fun ρ =>
      ρ 4 = insert (ZFSet.pair (ρ 2) (ρ 0)) (ρ 1)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 4, z = ZFSet.pair (ρ 2) (ρ 0) ∨ z ∈ ρ 1) ∧
        ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 4 ∧ ρ 1 ⊆ ρ 4) :=
      (PureDelta0.ball 4 ((PureDelta0.isPair 3 1 0).or (PureDelta0.mem 0 2))).and
        ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.subset 1 4))
    exact (pureDelta0_toDefinablePred (M := N) hRaw).of_iff fun ρ _ => by
      constructor
      · rintro ⟨h1, h2, h3⟩
        ext z
        rw [ZFSet.mem_insert_iff]
        exact ⟨fun hz => h1 z hz, fun hz => hz.elim (fun h => h ▸ h2) (fun h => h3 h)⟩
      · rintro hEq
        rw [hEq]
        exact ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
          fun z hz => ZFSet.mem_insert_of_mem _ hz⟩
  -- Combine `∃ prev ∈ N, ∃ valx ∈ N, prev = sUnion (ran r) ∧ valx = sep ... ∧ y = insert ...`
  have hBody : DefinablePred N (fun ρ =>
      ρ 1 = ZFSet.sUnion (ran (ρ 3)) ∧
      ρ 0 = ZFSet.sep (fun v => ∃ σ ∈ dom (ρ 1), ∃ p ∈ GSet,
        ZFSet.pair σ p ∈ ρ 2 ∧ ZFSet.pair σ v ∈ ρ 1) (ran (ρ 1)) ∧
      ρ 4 = insert (ZFSet.pair (ρ 2) (ρ 0)) (ρ 1)) :=
    (hPrevDef.reindex (fun | 0 => 3 | 1 => 1 | n => n)).and
      ((hValxDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and hInsDef)
  exact (hBody.ex.ex).of_iff fun ρ hρ => by
    constructor
    · rintro ⟨prev, _, valx, _, h1, h2, h3⟩
      simp only [envCons_zero, envCons_succ] at h1 h2 h3
      unfold valRecStep; dsimp only
      rw [← h1, ← h2, h3]
    · intro hEq
      have hPrevN : ZFSet.sUnion (ran (ρ 1)) ∈ N := TransitiveModel.sUnion_mem (ran_mem (hρ 1))
      have hValxN : ZFSet.sep (fun v => ∃ σ ∈ dom (ZFSet.sUnion (ran (ρ 1))), ∃ p ∈ GSet,
          ZFSet.pair σ p ∈ ρ 0 ∧ ZFSet.pair σ v ∈ ZFSet.sUnion (ran (ρ 1)))
          (ran (ZFSet.sUnion (ran (ρ 1)))) ∈ N := by
        have hStep := valRecStep_mem hGN (hρ 0) (hρ 1)
        exact TransitiveModel.trans
          (TransitiveModel.trans
            (TransitiveModel.trans hStep (ZFSet.mem_insert _ _))
            (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact ⟨ZFSet.sUnion (ran (ρ 1)), hPrevN, _, hValxN, rfl, rfl, hEq⟩

private theorem wfRec_valRecStep_spec {G : Set ZFSet.{u}} {GSet : ZFSet.{u}}
    (hGSet : ∀ p, p ∈ GSet ↔ p ∈ G) (x : ZFSet.{u}) :
    ZFSet.pair x (val G x) ∈ wfRec (valRecStep GSet) x ∧
    (∀ y ∈ x, wfRec (valRecStep GSet) y ⊆ wfRec (valRecStep GSet) x) ∧
    (∀ pr ∈ wfRec (valRecStep GSet) x, ∃ u, pr = ZFSet.pair u (val G u)) := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    rw [wfRec_eq]
    dsimp only [valRecStep]
    set prev := ZFSet.sUnion (ran (wfRecGraph (valRecStep GSet) x))
    have hPrevSub : ∀ y ∈ x, wfRec (valRecStep GSet) y ⊆ prev := fun y hy z hz =>
      ZFSet.mem_sUnion.mpr ⟨wfRec (valRecStep GSet) y,
        mem_ran.mpr ⟨y, mem_wfRecGraph.mpr ⟨y, hy, rfl⟩⟩, hz⟩
    have hPrevPairs : ∀ pr ∈ prev, ∃ u, pr = ZFSet.pair u (val G u) := fun pr hpr => by
      obtain ⟨S, hSran, hprS⟩ := ZFSet.mem_sUnion.mp hpr
      obtain ⟨y, hy⟩ := mem_ran.mp hSran
      obtain ⟨y', hy'x, hEq⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (ih y.rank (hr ▸ ZFSet.rank_lt_of_mem hy'x) y rfl).2.2 pr hprS
    have hValEq : ZFSet.sep
        (fun v => ∃ σ ∈ dom prev, ∃ p ∈ GSet, ZFSet.pair σ p ∈ x ∧ ZFSet.pair σ v ∈ prev)
        (ran prev) = val G x := by
      ext v
      rw [ZFSet.mem_sep, mem_val]
      constructor
      · rintro ⟨_, σ, _, p, hpG, hσpx, hσv⟩
        obtain ⟨u, hu⟩ := hPrevPairs _ hσv
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu
        exact ⟨σ, p, hσpx, (hGSet p).mp hpG, rfl⟩
      · rintro ⟨σ, p, hσpx, hpG, rfl⟩
        have hltPair : (ZFSet.pair σ p).rank < α := hr ▸ ZFSet.rank_lt_of_mem hσpx
        have hltSing : ({σ} : ZFSet.{u}).rank < α :=
          (ZFSet.rank_lt_of_mem (ZFSet.mem_pair.mpr (Or.inl rfl))).trans hltPair
        have hltσ : σ.rank < α :=
          (ZFSet.rank_lt_of_mem (ZFSet.mem_singleton.mpr rfl)).trans hltSing
        have h1 : ZFSet.pair σ (val G σ) ∈ wfRec (valRecStep GSet) σ := (ih σ.rank hltσ σ rfl).1
        have h2 : ZFSet.pair σ (val G σ) ∈ wfRec (valRecStep GSet) ({σ} : ZFSet.{u}) :=
          (ih ({σ} : ZFSet.{u}).rank hltSing {σ} rfl).2.1 σ (ZFSet.mem_singleton.mpr rfl) h1
        have h3 : ZFSet.pair σ (val G σ) ∈ wfRec (valRecStep GSet) (ZFSet.pair σ p) :=
          (ih (ZFSet.pair σ p).rank hltPair (ZFSet.pair σ p) rfl).2.1 {σ}
            (ZFSet.mem_pair.mpr (Or.inl rfl)) h2
        have hσPair : ZFSet.pair σ (val G σ) ∈ prev := hPrevSub _ hσpx h3
        exact ⟨mem_ran.mpr ⟨σ, hσPair⟩, σ, mem_dom.mpr ⟨val G σ, hσPair⟩,
          p, (hGSet p).mpr hpG, hσpx, hσPair⟩
    rw [hValEq]
    refine ⟨ZFSet.mem_insert _ _, fun y hy z hz =>
      ZFSet.mem_insert_of_mem _ (hPrevSub y hy hz), fun pr hpr => ?_⟩
    rcases ZFSet.mem_insert_iff.mp hpr with rfl | hprPrev
    · exact ⟨x, rfl⟩
    · exact hPrevPairs pr hprPrev

/-- **Minimality of generic extensions:** if `N` is a transitive model containing a set `GSet`
representing `G` and containing `τ`, then `val G τ ∈ N`. -/
theorem val_mem_of_transitiveModel {N : Set ZFSet.{u}} [TransitiveModel N]
    {G : Set ZFSet.{u}} {GSet τ : ZFSet.{u}}
    (hGN : GSet ∈ N) (hGSet : ∀ p, p ∈ GSet ↔ p ∈ G) (hτN : τ ∈ N) :
    val G τ ∈ N := by
  have hFM : wfRec (valRecStep GSet) τ ∈ N :=
    wfRec_mem (fun _ hx _ hr => valRecStep_mem hGN hx hr) (definable3_valRecStep hGN) hτN
  have hPair : ZFSet.pair τ (val G τ) ∈ wfRec (valRecStep GSet) τ :=
    (wfRec_valRecStep_spec hGSet τ).1
  exact TransitiveModel.trans
    (TransitiveModel.trans (TransitiveModel.trans hFM hPair) (ZFSet.mem_pair.mpr (Or.inr rfl)))
    (ZFSet.mem_pair.mpr (Or.inr rfl))

/-- If `M ⊆ N` and `genericSet poset G ∈ N`, then `genericExtension M poset.P G ⊆ N`. -/
theorem genericExtension_subset_of_mem {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hGSub : G ⊆ poset.P)
    (hSub : M ⊆ N) (hGN : genericSet poset G ∈ N) :
    genericExtension M poset.P G ⊆ N := by
  rintro x ⟨τ, hτM, _, rfl⟩
  exact val_mem_of_transitiveModel hGN (fun p => mem_genericSet hGSub) (hSub hτM)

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
  have : TransitiveModel M₀.carrier := M₀.model
  let M₁ := M₀.extend P hG₁
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension P hG₁.one_mem
  have hG₂₀ : IsGeneric Q G₂ := by
    refine ⟨⟨hQ₁P ▸ hG₂.subset, hQ₁one ▸ hG₂.one_mem,
      fun p q hp hq hle => hG₂.upward hp (hQ₁P.symm ▸ hq)
        (show ZFSet.pair p q ∈ Q₁.le from hQ₁le.symm ▸ hle),
      fun p q hp hq => let ⟨r, hr, h1, h2⟩ := hG₂.directed hp hq
        ⟨r, hr, show ZFSet.pair r p ∈ Q.le from hQ₁le ▸ h1,
          show ZFSet.pair r q ∈ Q.le from hQ₁le ▸ h2⟩⟩, fun D hDM₀ hDDense => ?_⟩
    exact hG₂.meets_dense D (hSub01 hDM₀) fun q hq => by
      obtain ⟨r, hrD, hrq⟩ := hDDense q (hQ₁P ▸ hq)
      exact ⟨r, hrD, show ZFSet.pair r q ∈ Q₁.le from hQ₁le.symm ▸ hrq⟩
  refine ⟨hG₂₀, fun P' hP'P hP'le hP'one => ?_⟩
  let M₀' := M₀.extend Q hG₂₀
  have : TransitiveModel M₀'.carrier := M₀'.model
  have hSub0' : M₀.carrier ⊆ M₀'.carrier := subset_genericExtension Q hG₂₀.one_mem
  -- Prove `G₁` is `M₀'`-generic for `P'`.
  have hG₁' : IsGeneric P' G₁ := by
    refine ⟨⟨hP'P.symm ▸ hG₁.subset, hP'one.symm ▸ hG₁.one_mem,
      fun p q hp hq hle => hG₁.upward hp (hP'P ▸ hq)
        (show ZFSet.pair p q ∈ P.le from hP'le ▸ hle),
      fun p q hp hq => let ⟨r, hr, h1, h2⟩ := hG₁.directed hp hq
        ⟨r, hr, show ZFSet.pair r p ∈ P'.le from hP'le.symm ▸ h1,
          show ZFSet.pair r q ∈ P'.le from hP'le.symm ▸ h2⟩⟩, fun D hDM₀' hDDense => ?_⟩
    obtain ⟨τ, hτM₀, hτN, rfl⟩ := hDM₀'
    -- Formula `φ_dense` (`0=τ, 1=P.P, 2=P.le`): `∀ q ∈ P.P, ∃ r ∈ P.P, r ∈ τ ∧ (r, q) ∈ P.le`.
    let φ_dense : ZFFormula :=
      ball 1 (bex 2 (.and (.mem 0 2) (pairMemF 0 1 4)))
    let ρN : ℕ → ZFSet.{u} := fun
      | 0 => τ
      | 1 => check Q.one P.P
      | 2 => check Q.one P.le
      | _ => check Q.one ∅
    have hρM : ∀ i, ρN i ∈ M₀.carrier := fun
      | 0 => hτM₀
      | 1 => check_mem Q.one_mem P.P_mem
      | 2 => check_mem Q.one_mem P.le_mem
      | _ + 3 => check_mem Q.one_mem (TransitiveModel.empty_mem M₀.carrier)
    have hρN : ∀ i, IsName Q.P (ρN i) := fun
      | 0 => hτN
      | 1 | 2 | _ + 3 => isName_check Q.one_mem_P _
    have hT' := TransitiveModel.trans (M := M₀'.carrier)
    have hRealDense : Realize M₀'.carrier φ_dense (val G₂ ∘ ρN) := by
      dsimp only [φ_dense]
      rw [realize_ball_of_transitive hT'
        (by simpa [ρN, val_check hG₂₀.one_mem] using hSub0' P.P_mem)]
      intro q hq
      simp only [Function.comp_apply, ρN, val_check hG₂₀.one_mem] at hq
      rw [realize_bex_of_transitive hT'
        (by simpa [ρN, val_check hG₂₀.one_mem] using hSub0' P.P_mem)]
      obtain ⟨r, hrD, hrq⟩ := hDDense q (hP'P.symm ▸ hq)
      have hrP : r ∈ P.P := hP'P ▸ hrq.mem_left
      refine ⟨r, by simpa [ρN, val_check hG₂₀.one_mem] using hrP, ?_⟩
      rw [realize_and, realize_mem,
        realize_pairMemF (by simpa [ρN, val_check hG₂₀.one_mem] using hSub0' P.le_mem)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, ρN, val_check hG₂₀.one_mem]
      exact ⟨hrD, show ZFSet.pair r q ∈ P.le from hP'le ▸ hrq⟩
    obtain ⟨t₀, ht₀G₂, ht₀Forc⟩ := (truth_lemma hG₂₀ φ_dense hρM hρN).mp hRealDense
    have ht₀Q : t₀ ∈ Q.P := hG₂₀.subset ht₀G₂
    -- Collect `R_τ = { (t, p) ∈ Q.P × P.P | ForcesMem Q t (check Q.one p) τ } ∈ M₀`.
    let Rτ := ZFSet.sep (fun pr => ∃ t ∈ Q.P, ∃ p ∈ P.P, pr = ZFSet.pair t p ∧
        ForcesMem Q t (check Q.one p) τ) (ZFSet.prod Q.P P.P)
    have hRτM₀ : Rτ ∈ M₀.carrier := by
      have hT₀ := TransitiveModel.trans (M := M₀.carrier)
      have hNe₀ := TransitiveModel.nonempty (M := M₀.carrier)
      have hFM : DefinablePred M₀.carrier (fun η => ForcesMem Q (η 1) (check Q.one (η 0)) τ) := by
        have h1 : DefinablePred M₀.carrier (fun η =>
            ∃ c ∈ M₀.carrier, c = check Q.one (η 0) ∧ ForcesMem Q (η 1) c τ) :=
          DefinablePred.ex
            (((definable2_check Q.one_mem).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (((definable3_forcesMem Q).reindex
                (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).spec hτM₀))
        exact h1.of_iff fun η hη =>
          ⟨fun ⟨c, _, hc, hfm⟩ => hc ▸ hfm,
           fun hfm => ⟨check Q.one (η 0), check_mem Q.one_mem (hη 0), rfl, hfm⟩⟩
      have hD1 : Definable1 M₀.carrier (fun pr => ∃ t ∈ Q.P, ∃ p ∈ P.P,
          pr = ZFSet.pair t p ∧ ForcesMem Q t (check Q.one p) τ) :=
        DefinablePred.bex_const hT₀ Q.P_mem (DefinablePred.bex_const hT₀ P.P_mem
          ((Delta0Pred.isPair hT₀ hNe₀ 1 0 2).toDefinable.and hFM))
      exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem Q.P_mem P.P_mem)
    -- In `M₁ = M₀[G₁]`, let `E = { t ∈ Q.P | ∃ p ∈ genericSet P G₁, (t, p) ∈ Rτ } ∈ M₁`.
    let G₁Set := genericSet P G₁
    have hG₁SetM₁ : G₁Set ∈ M₁.carrier := genericSet_mem_genericExtension P hG₁.toIsFilter
    let E := ZFSet.sep (fun t => ∃ p ∈ G₁Set, ZFSet.pair t p ∈ Rτ) Q.P
    have hEM₁ : E ∈ M₁.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ZFSet.pair (ρ 0) p ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
      have hD1 := hRaw.toDefinable1 (M := M₁.carrier) [G₁Set, Rτ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hG₁SetM₁
        · exact hSub01 hRτM₀)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (hSub01 Q.P_mem)
    -- Show `E` is dense below `t₀` in `Q₁`!
    have hEDense : Q₁.IsDenseBelow t₀ E := by
      intro t htQ₁ htt₀
      have htQ : t ∈ Q.P := hQ₁P ▸ htQ₁
      have htt₀Q : Q.Le t t₀ := show ZFSet.pair t t₀ ∈ Q.le from hQ₁le ▸ htt₀
      have htM₀ : t ∈ M₀.carrier := TransitiveModel.trans Q.P_mem htQ
      -- In `M₀`, `Dt = { p ∈ P.P | ∃ s ∈ Q.P, Q.Le s t ∧ (s, p) ∈ Rτ } ∈ M₀` is dense in `P`.
      let Dt := ZFSet.sep (fun p => ∃ s ∈ Q.P, Q.Le s t ∧ ZFSet.pair s p ∈ Rτ) P.P
      have hDtM₀ : Dt ∈ M₀.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ s ∈ ρ 1, ZFSet.pair s (ρ 2) ∈ ρ 3 ∧ ZFSet.pair s (ρ 0) ∈ ρ 4) :=
          PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 5))
        have hD1 := hRaw.toDefinable1 (M := M₀.carrier) [Q.P, t, Q.le, Rτ] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact Q.P_mem
          · exact htM₀
          · exact Q.le_mem
          · exact hRτM₀)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ, ForcingPoset.Le]) P.P_mem
      have hDtDense : P.IsDense Dt := by
        intro q hqP
        obtain ⟨H, hH, htH⟩ := exists_generic M₀ Q htQ
        have ht₀H : t₀ ∈ H := hH.upward htH ht₀Q htt₀Q
        let MH := M₀.extend Q hH
        have : TransitiveModel MH.carrier := MH.model
        have hSubH : M₀.carrier ⊆ MH.carrier := subset_genericExtension Q hH.one_mem
        have hTH := TransitiveModel.trans (M := MH.carrier)
        have hR : Realize MH.carrier φ_dense (val H ∘ ρN) :=
          (truth_lemma hH φ_dense hρM hρN).mpr ⟨t₀, ht₀H, ht₀Forc⟩
        dsimp only [φ_dense] at hR
        rw [realize_ball_of_transitive hTH
          (by simpa [ρN, val_check hH.one_mem] using hSubH P.P_mem)] at hR
        have hRq := hR q (by simpa [ρN, val_check hH.one_mem] using hqP)
        rw [realize_bex_of_transitive hTH
          (by simpa [ρN, val_check hH.one_mem] using hSubH P.P_mem)] at hRq
        obtain ⟨r, hrP', hrAnd⟩ := hRq
        simp only [envCons_succ, Function.comp_apply, ρN, val_check hH.one_mem] at hrP'
        rw [realize_and, realize_mem,
          realize_pairMemF (by simpa [ρN, val_check hH.one_mem] using hSubH P.le_mem)] at hrAnd
        simp only [envCons_zero, envCons_succ, Function.comp_apply, ρN,
          val_check hH.one_mem] at hrAnd
        obtain ⟨hrTau, hrq⟩ := hrAnd
        have hrM₀ : r ∈ M₀.carrier := TransitiveModel.trans P.P_mem hrP'
        obtain ⟨s₁, hs₁H, hs₁Forc⟩ := (truth_mem hH (check_mem Q.one_mem hrM₀) hτM₀
          (isName_check Q.one_mem_P r) hτN).mp (by rwa [val_check hH.one_mem])
        obtain ⟨s, hsH, hst, hss₁⟩ := hH.directed htH hs₁H
        have hsQ : s ∈ Q.P := hH.subset hsH
        refine ⟨r, ZFSet.mem_sep.mpr ⟨hrP', s, hsQ, hst,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsQ, hrP'⟩, s, hsQ, r, hrP', rfl,
            hs₁Forc.mono hss₁⟩⟩, hrq⟩
      obtain ⟨p, hpG₁, hpDt⟩ := hG₁.meets_dense Dt hDtM₀ hDtDense
      obtain ⟨_, s, hsQ, hst, hsR⟩ := ZFSet.mem_sep.mp hpDt
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsQ, p, (mem_genericSet hG₁.subset).mpr hpG₁, hsR⟩,
        show ZFSet.pair s t ∈ Q₁.le from hQ₁le.symm ▸ hst⟩
    obtain ⟨s, hsG₂, hsE, _⟩ := hG₂.meets_denseBelow ht₀G₂ hEM₁ hEDense
    obtain ⟨_, p, hpG₁', hspR⟩ := ZFSet.mem_sep.mp hsE
    obtain ⟨_, s', _, p', hp'P, hEq, hForc⟩ := ZFSet.mem_sep.mp hspR
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hpG₁ : p ∈ G₁ := (mem_genericSet hG₁.subset).mp hpG₁'
    have hpM₀ : p ∈ M₀.carrier := TransitiveModel.trans P.P_mem hp'P
    have hpD : p ∈ val G₂ τ := by
      have h := (truth_mem hG₂₀ (check_mem Q.one_mem hpM₀) hτM₀
        (isName_check Q.one_mem_P p) hτN).mpr ⟨s, hsG₂, hForc⟩
      rwa [val_check hG₂₀.one_mem] at h
    exact ⟨p, hpG₁, hpD⟩
  -- Prove the two iterated generic extensions have the exact same carrier!
  refine ⟨hG₁', ?_⟩
  let M12 := (M₁.extend Q₁ hG₂).carrier
  let M21 := (M₀'.extend P' hG₁').carrier
  have : TransitiveModel M12 := (M₁.extend Q₁ hG₂).model
  have : TransitiveModel M21 := (M₀'.extend P' hG₁').model
  have hSub1_12 : M₁.carrier ⊆ M12 := subset_genericExtension Q₁ hG₂.one_mem
  have hSub0'_21 : M₀'.carrier ⊆ M21 := subset_genericExtension P' hG₁'.one_mem
  have hG₂SetEq : genericSet Q G₂ = genericSet Q₁ G₂ := by
    ext x; rw [mem_genericSet hG₂₀.subset, mem_genericSet hG₂.subset]
  have hG₁SetEq : genericSet P G₁ = genericSet P' G₁ := by
    ext x; rw [mem_genericSet hG₁.subset, mem_genericSet hG₁'.subset]
  have hSub0'_12 : M₀'.carrier ⊆ M12 :=
    genericExtension_subset_of_mem Q hG₂₀.subset (fun _ h => hSub1_12 (hSub01 h))
      (hG₂SetEq ▸ genericSet_mem_genericExtension Q₁ hG₂.toIsFilter)
  have hSub21_12 : M21 ⊆ M12 :=
    genericExtension_subset_of_mem P' hG₁'.subset hSub0'_12
      (hG₁SetEq ▸ hSub1_12 (genericSet_mem_genericExtension P hG₁.toIsFilter))
  have hSub1_21 : M₁.carrier ⊆ M21 :=
    genericExtension_subset_of_mem P hG₁.subset (fun _ h => hSub0'_21 (hSub0' h))
      (hG₁SetEq.symm ▸ genericSet_mem_genericExtension P' hG₁'.toIsFilter)
  have hSub12_21 : M12 ⊆ M21 :=
    genericExtension_subset_of_mem Q₁ hG₂.subset hSub1_21
      (hG₂SetEq.symm ▸ hSub0'_21 (genericSet_mem_genericExtension Q hG₂₀.toIsFilter))
  exact Set.Subset.antisymm hSub12_21 hSub21_12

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

private theorem souslinPoset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}} :
    (b3SouslinTreePoset T hTM hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := by
  change ZFSet.pair s t ∈ (b3SouslinTreePoset T hTM hST).le ↔ _
  dsimp only [b3SouslinTreePoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hs, ht⟩, _, _, _, _, hp, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hs, ht, hsub⟩
  · rintro ⟨hs, ht, hsub⟩; exact ⟨⟨hs, ht⟩, s, hs, t, ht, rfl, hsub⟩

private theorem prodPoset_le_iff' {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (b3ProdPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      p₁ ∈ P.P ∧ q₁ ∈ Q.P ∧ p₂ ∈ P.P ∧ q₂ ∈ Q.P ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (b3ProdPoset P Q).le ↔ _
  dsimp only [b3ProdPoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, p₁', hp₁, q₁', hq₁, p₂', hp₂, q₂', hq₂, hEq, hP, hQ⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hp₁, hq₁, hp₂, hq₂, hP, hQ⟩
  · rintro ⟨hp₁, hq₁, hp₂, hq₂, hP, hQ⟩
    exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, ZFSet.pair_mem_prod.mpr ⟨hp₂, hq₂⟩⟩,
      p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, rfl, hP, hQ⟩

/-- Helper: in `b3SouslinTreePoset T`, compatibility is equivalent to `⊆`-comparability. -/
private theorem souslin_compat_iff_comparable {M : Set ZFSet.{u}} [TransitiveModel M]
    {T : ZFSet.{u}} (hTM : T ∈ M) (hST : IsBinarySouslinTreeIn M T) {s t : ZFSet.{u}}
    (hs : s ∈ T) (ht : t ∈ T) :
    (b3SouslinTreePoset T hTM hST).Compat s t ↔ s ⊆ t ∨ t ⊆ s := by
  constructor
  · rintro ⟨u, huT, hus, hut⟩
    have hsu : s ⊆ u := ((souslinPoset_le_iff hTM hST).mp hus).2.2
    have htu : t ⊆ u := ((souslinPoset_le_iff hTM hST).mp hut).2.2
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
    · exact ⟨t, ht, (souslinPoset_le_iff hTM hST).mpr ⟨ht, hs, hst⟩,
        (souslinPoset_le_iff hTM hST).mpr ⟨ht, ht, fun _ h => h⟩⟩
    · exact ⟨s, hs, (souslinPoset_le_iff hTM hST).mpr ⟨hs, hs, fun _ h => h⟩,
        (souslinPoset_le_iff hTM hST).mpr ⟨hs, ht, hts⟩⟩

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
    have hSpec := (pureDelta0_toDefinablePred (M := M) hRaw).reindex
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
          prodPoset_le_iff'.mpr ⟨hqP, huT, hqP, hs₁T, Q.le_refl q hqP, hus₁⟩,
          prodPoset_le_iff'.mpr ⟨hqP, huT, hqP, hs₂T, Q.le_refl q hqP, hus₂⟩⟩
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
    have hSpec := (pureDelta0_toDefinablePred (M := M) hRaw).reindex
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
        prodPoset_le_iff'.mpr ⟨hrQ, hG_T.subset huG, hq₁P, hG_T.subset hs₁G', hr1, hus₁⟩,
        prodPoset_le_iff'.mpr ⟨hrQ, hG_T.subset huG, hq₂P, hG_T.subset hs₂G', hr2, hus₂⟩⟩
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
      (by simpa [ρN, val_check hG_T.one_mem] using hSubG hAM)]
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
      (by simpa [ρN, val_check hH_T.one_mem] using hSubH hAM)] at hR
    have h1 := hR x (by simpa [ρN, val_check hH_T.one_mem] using hxA)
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
    have hSpec := (pureDelta0_toDefinablePred (M := M₁.carrier) hRaw).reindex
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
  have hst : s ⊆ t := ((souslinPoset_le_iff hTM hST).mp hts).2.2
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
       (souslinPoset_le_iff hTM hST).mpr ⟨htT, hsT, hst⟩,
       (souslinPoset_le_iff hTM hST).mpr ⟨htT, heT, het⟩⟩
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

private theorem mem_b3FinSubsetsIn {M : Set ZFSet.{u}} [TransitiveModel M] {A s : ZFSet.{u}}
    (hA : A ∈ M) : s ∈ b3FinSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold b3FinSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hA]; tauto

private theorem b3FinSubsetsIn_mem {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hA : A ∈ M) : b3FinSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hA)

/-- Helper: removing `f(k)` from a finite bijection `f : zfNat (k+1) ↔ S` in `M`. -/
private theorem b3_isBijection_sdiff_singleton {M : Set ZFSet.{u}} [TransitiveModel M]
    {S f : ZFSet.{u}} {k : ℕ} (hSM : S ∈ M) (hfM : f ∈ M)
    (hfBij : IsBijection (zfNat.{u} (k + 1)) S f) :
    ∃ y₀ ∈ S, S \ {y₀} ∈ M ∧ restrict f (zfNat.{u} k) ∈ M ∧
      IsBijection (zfNat.{u} k) (S \ {y₀}) (restrict f (zfNat.{u} k)) := by
  have hkMem : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
  obtain ⟨y₀, hkY₀, _⟩ := hfBij.1.1.2 (zfNat.{u} k) hkMem
  have hy₀S : y₀ ∈ S := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hkY₀)).2
  let S' := S \ {y₀}
  have hS'M : S' ∈ M := TransitiveModel.sdiff_mem hSM
    (TransitiveModel.singleton_mem (TransitiveModel.trans hSM hy₀S))
  let f' := restrict f (zfNat.{u} k)
  have hf'M : f' ∈ M := restrict_mem hfM
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k))
  have hf'Func : ZFSet.IsFunc (zfNat.{u} k) S' f' :=
    ⟨fun pr hpr => by
      obtain ⟨hprF, i, hi, y, rfl⟩ := mem_restrict.mp hpr
      have hyS := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hprF)).2
      refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyS, fun hSing => ?_⟩⟩
      rw [ZFSet.mem_singleton.mp hSing] at hprF
      exact ZFSet.mem_irrefl i (hfBij.1.2 i (ZFSet.mem_insert_of_mem _ hi) (zfNat k) hkMem
        y₀ hy₀S hprF hkY₀ ▸ hi),
     fun i hi => let ⟨y, hiy, hu⟩ := hfBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
      ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
  refine ⟨y₀, hy₀S, hS'M, hf'M, ⟨hf'Func, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
    hfBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
      (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
    hf'Func, fun y hy => ?_⟩
  obtain ⟨hyS, hyne⟩ := ZFSet.mem_sdiff.mp hy
  obtain ⟨i, hi, hiy⟩ := hfBij.2.2 y hyS
  rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
  · exact (hyne (ZFSet.mem_singleton.mpr
      ((isFunction_of_isFunc hfBij.1.1).2 (zfNat k) y y₀ hiy hkY₀))).elim
  · exact ⟨i, hik, mem_restrict.mpr ⟨hiy, i, hik, y, rfl⟩⟩

/-- Every finite subset in an outer model `N ⊇ M` of a ground-model set `A ∈ M` belongs to
`b3FinSubsetsIn M A`. -/
private theorem b3_finSubset_mem_ground {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] {A F : ZFSet.{u}} (hAM : A ∈ M) (hFN : F ∈ N)
    (hFA : F ⊆ A) (hFin : IsFiniteIn N F) : F ∈ b3FinSubsetsIn M A := by
  obtain ⟨n, f, hfN, hfBij⟩ := hFin
  induction n generalizing F f with
  | zero =>
    have hF0 : F = ∅ := ZFSet.ext fun x => ⟨fun hx => by
      obtain ⟨i, hi, _⟩ := hfBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim,
      fun h => (ZFSet.notMem_empty _ h).elim⟩
    rw [hF0]
    exact (mem_b3FinSubsetsIn hAM).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩
  | succ k ih =>
    obtain ⟨y₀, hy₀F, hF'N, hf'N, hf'Bij⟩ := b3_isBijection_sdiff_singleton hFN hfN hfBij
    have hF'In : F \ {y₀} ∈ b3FinSubsetsIn M A :=
      ih (F := F \ {y₀}) hF'N (fun x hx =>
        hFA (ZFSet.mem_sdiff.mp hx).1) (f := restrict f (zfNat k))
        hf'N hf'Bij
    obtain ⟨hF'M, _, hF'Fin⟩ := (mem_b3FinSubsetsIn hAM).mp hF'In
    have hy₀M : y₀ ∈ M := TransitiveModel.trans hAM (hFA hy₀F)
    have hFEq : F = insert y₀ (F \ {y₀}) := by
      ext z; simp only [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
      exact ⟨fun hz => (Classical.em (z = y₀)).elim Or.inl (fun h => Or.inr ⟨hz, h⟩),
        fun h => h.elim (· ▸ hy₀F) And.left⟩
    rw [hFEq]
    exact (mem_b3FinSubsetsIn hAM).mpr ⟨TransitiveModel.insert_mem hy₀M hF'M,
      fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hFA hy₀F)
        (fun h => hFA (ZFSet.mem_sdiff.mp h).1),
      isFiniteIn_insert hy₀M hF'M hF'Fin⟩

/-- Finite directedness of a filter `G` on `poset` over any finite index set
`A ∈ b3FinSubsetsIn M X`. -/
private theorem b3_filter_finite_lower_bound {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {G : Set ZFSet.{u}} (hG : IsFilter poset G)
    {X A r : ZFSet.{u}} (hXM : X ∈ M) (hA : A ∈ b3FinSubsetsIn M X) (hrG : r ∈ G)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hEach : ∀ x ∈ A, ∃ t ∈ G, P x t) :
    ∃ q ∈ G, poset.Le q r ∧ ∀ x ∈ A, ∃ t ∈ G, P x t ∧ poset.Le q t := by
  obtain ⟨hAM, hAX, n, f, hfM, hfBij⟩ := (mem_b3FinSubsetsIn hXM).mp hA
  clear hA
  induction n generalizing A f with
  | zero =>
    refine ⟨r, hrG, poset.le_refl r (hG.subset hrG), fun x hx => ?_⟩
    obtain ⟨i, hi, _⟩ := hfBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim
  | succ k ih =>
    obtain ⟨y₀, hy₀A, hA'M, hf'M, hf'Bij⟩ := b3_isBijection_sdiff_singleton hAM hfM hfBij
    obtain ⟨q₁, hq₁G, hq₁r, hq₁Each⟩ := ih (A := A \ {y₀})
      (fun x hx => hEach x (ZFSet.mem_sdiff.mp hx).1) hA'M
      (fun x hx => hAX (ZFSet.mem_sdiff.mp hx).1) (f := restrict f (zfNat k)) hf'M hf'Bij
    obtain ⟨t₀, ht₀G, ht₀P⟩ := hEach y₀ hy₀A
    obtain ⟨q, hqG, hqq₁, hqt₀⟩ := hG.directed hq₁G ht₀G
    refine ⟨q, hqG, poset.le_trans hqq₁ hq₁r, fun x hx => ?_⟩
    by_cases hEq : x = y₀
    · exact ⟨t₀, ht₀G, hEq ▸ ht₀P, hqt₀⟩
    · obtain ⟨t, htG, htP, hq₁t⟩ := hq₁Each x
        (ZFSet.mem_sdiff.mpr ⟨hx, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
      exact ⟨t, htG, htP, poset.le_trans hqq₁ hq₁t⟩


private theorem b3_pureDelta0_fsIsPreorder :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ ξ ∈ ρ 3,
        ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 5) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
      (∀ ξ ∈ ρ 3,
        ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 5) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ (ρ 5)) S ∈ ρ 2 ∧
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
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let mRefl : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 6 | 4 => 0 | 5 => 0 | _ => 5
  let mTop : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 6 | 4 => 0 | 5 => 6 | _ => 5
  let m12 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 8
  let m23 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 1 | 5 => 0 | _ => 8
  let m13 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 0 | _ => 8
  exact (PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mRefl)).and
    ((PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mTop)).and
     (PureDelta0.ball 4 ((hDomSub 0 1).imp (PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 6
       ((pureDelta0_fsNameMem.reindex m12).imp
        ((pureDelta0_fsNameMem.reindex m23).imp (pureDelta0_fsNameMem.reindex m13)))))))))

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

/-- Raw `PureDelta0` form of `b3FSIsSigmaCentred` with env
`0=α, 1=leα, 2=F, 3=ω₁, 4=P₂, 5=NicePreorders, 6=ω, 7=FinSubsets(ω₁)`. -/
private theorem b3_pureDelta0_fsIsSigmaCentred :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 4, dom p ⊆ ρ 0 →
        ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r p ∈ ρ 1 ∧
          ∃ h ∈ ρ 5,
            (∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q r ∈ ρ 1 →
              ∃ s ∈ ρ 4, dom s ⊆ ρ 0 ∧ ZFSet.pair s q ∈ ρ 1 ∧
                ∃ n ∈ ρ 6,
                  ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' s ∈ ρ 1 →
                    ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                      ∃ S ∈ ran h, ZFSet.pair (ZFSet.pair ξ n) S ∈ h ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
            (∀ n ∈ ρ 6, ∀ A ∈ ρ 7, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q r ∈ ρ 1 →
              (∀ ξ ∈ A,
                ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran h, ZFSet.pair (ZFSet.pair ξ n) S ∈ h ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
              ∃ s ∈ ρ 4, dom s ⊆ ρ 0 ∧ ZFSet.pair s q ∈ ρ 1 ∧
                ∃ ζ ∈ ρ 3, ∀ ξ ∈ A,
                  ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' s ∈ ρ 1 →
                    ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                      ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 2 ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1)) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let shCov : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 0 | _ => 11
  let shHyp : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 4 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 11
  let shCon : ℕ → ℕ | 0 => 9 | 1 => 10 | 2 => 11 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 13
  exact PureDelta0.ball 4 ((hDomSub 0 1).imp
    (PureDelta0.bex 5 ((hDomSub 0 2).and ((PureDelta0.pair_mem 0 1 3).and
      (PureDelta0.bex 7
        ((PureDelta0.ball 6 (PureDelta0.ball 8 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 3 6).imp
          (PureDelta0.bex 9 ((hDomSub 0 6).and ((PureDelta0.pair_mem 0 1 7).and
            (PureDelta0.bex 12 (pureDelta0_fsNameMem.reindex shCov))))))))).and
         (PureDelta0.ball 9 (PureDelta0.ball 11 (PureDelta0.ball 9 ((hDomSub 0 6).imp
           ((PureDelta0.pair_mem 0 4 7).imp
             ((PureDelta0.ball 1 (pureDelta0_fsNameMem.reindex shHyp)).imp
               (PureDelta0.bex 10 ((hDomSub 0 7).and ((PureDelta0.pair_mem 0 1 8).and
                 (PureDelta0.bex 10 (PureDelta0.ball 3
                   (pureDelta0_fsNameMem.reindex shCon))))))))))))))))))


private def b3DynamicLeStepPred (M : Set ZFSet.{u}) [TransitiveModel M]
    (α r pr : ZFSet.{u}) : Prop :=
  let P₂ := fsDomain M (aleph2In M)
  ∃ p q, pr = ZFSet.pair p q ∧ dom p ⊆ α ∧ dom q ⊆ α ∧
    (∀ β ∈ dom q, β ∈ dom p) ∧
    ∀ β ∈ dom q, ∀ pairβ ∈ ran r, ZFSet.pair β pairβ ∈ r →
      ∀ leβ Fβ, pairβ = ZFSet.pair leβ Fβ →
        ∀ p' ∈ P₂,
          ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
           (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ p')) →
          (((∀ ξ ∈ aleph1In M, ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ ∅ ∈ leβ →
              ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                  ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
            (∀ ξ ∈ aleph1In M, ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ ∅ ∈ leβ →
              ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ∅) S ∈ Fβ ∧
                  ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
            (∀ p₀ ∈ P₂, dom p₀ ⊆ β → ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ ζ ∈ aleph1In M,
              (∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                  ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ η) S ∈ Fβ ∧
                    ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
              (∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                  ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair η ζ) S ∈ Fβ ∧
                    ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
              (∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                  ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ Fβ ∧
                    ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ))) ∧
           (∀ g ∈ fsCntFuns M, ∀ p₀ ∈ P₂, dom p₀ ⊆ β →
             ¬ ((∀ γ ∈ aleph1In M, ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                   ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                     ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧
                       ∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                         ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                           ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                             ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
                   ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                     (∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                       ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                         ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                           ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                     (∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                       ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                         ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                           ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                     ∀ r₀ ∈ P₂, dom r₀ ⊆ β → ZFSet.pair r₀ q₀ ∈ leβ → ∀ ζ ∈ aleph1In M,
                       ¬ ((∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ Fβ ∧
                                 ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                          (∀ q' ∈ P₂, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ P₂, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ η) S ∈ Fβ ∧
                                 ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ)))))) →
          ∀ ξp ∈ aleph1In M, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ aleph1In M, ZFSet.pair β ξq ∈ q →
            ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
              ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                  ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ

/-- Helper for `b3_exists_dynamic_fsBook`: `PureDelta0` definability of `b3DynamicLeStepPred`. -/
private theorem b3_dynamic_fsBook_leStep_raw (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ φ : ZFFormula,
      ∀ α ∈ M, ∀ r ∈ M, ∀ pr ∈ M,
        Realize M φ (envCons pr (envCons α (envCons r
          (envCons (aleph1In M) (envCons (fsDomain M (aleph2In M))
            (envCons (fsCntFuns M) (envCons ∅ (fun _ => ∅)))))))) ↔
          b3DynamicLeStepPred M α r pr := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hCntM : fsCntFuns M ∈ M := fsCntFuns_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hLeRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p q, ρ 0 = ZFSet.pair p q ∧ dom p ⊆ ρ 1 ∧ dom q ⊆ ρ 1 ∧
        (∀ β ∈ dom q, β ∈ dom p) ∧
        ∀ β ∈ dom q, ∀ pairβ ∈ ran (ρ 2), ZFSet.pair β pairβ ∈ ρ 2 →
          ∀ leβ Fβ, pairβ = ZFSet.pair leβ Fβ →
            ∀ p' ∈ ρ 4,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ p')) →
              (((∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 6) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 6) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ (ρ 6)) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ p₀ ∈ ρ 4, dom p₀ ⊆ β → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ η) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair η ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ))) ∧
               (∀ g ∈ ρ 5, ∀ p₀ ∈ ρ 4, dom p₀ ⊆ β →
                 ¬ ((∀ γ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                       ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                         ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                           ∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                                 ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
                       ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         ∀ r₀ ∈ ρ 4, dom r₀ ⊆ β → ZFSet.pair r₀ q₀ ∈ leβ → ∀ ζ ∈ ρ 3,
                           ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                              (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ η) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ)))))) →
              ∀ ξp ∈ ρ 3, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ ρ 3, ZFSet.pair β ξq ∈ q →
                ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) := by
    have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
      PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
    -- At depth inside `bex_pair 0` (p=1, q=0), `ball_dom 0` (β=0, q=1, p=2),
    -- `ball_ran 5` (pairβ=0, β=1, q=2, p=3), `ball_pair 0` (Fβ=0, leβ=1, pairβ=2, β=3, q=4, p=5),
    -- `ball 10` (p'=0, Fβ=1, leβ=2, pairβ=3, β=4, q=5, p=6, pr=7, α=8, r=9, ω₁=10, P₂=11, Cnt=12,
    -- ∅=13)
    have hRestrP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, z ∈ ρ 6 ∧ ∃ γ ∈ ρ 4, ∃ ξ ∈ ρ 10, z = ZFSet.pair γ ξ) ∧
        (∀ z ∈ ρ 6, (∃ γ ∈ ρ 4, ∃ ξ ∈ ρ 10, z = ZFSet.pair γ ξ) → z ∈ ρ 0)) :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 7).and
        (PureDelta0.bex 5 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))))).and
      (PureDelta0.ball 6 ((PureDelta0.bex 5 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))).imp
        (PureDelta0.mem 0 1)))
    let shGood : ℕ → ℕ | 0 => 4 | 1 => 2 | 2 => 1 | 3 => 10 | 4 => 11 | 5 => 12 | _ => 13
    let shMem : ℕ → ℕ | 0 => 6 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 13
    exact PureDelta0.bex_pair 0 ((hDomSub 1 3).and ((hDomSub 0 3).and
      ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).and
       (PureDelta0.ball_dom 0 (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
         (PureDelta0.ball_pair 0 (PureDelta0.ball 10 (hRestrP.imp
           ((b3_pureDelta0_fsStageGood.reindex shGood).imp
             (PureDelta0.ball 10 ((PureDelta0.pair_mem 5 0 7).imp
               (PureDelta0.ball 11 ((PureDelta0.pair_mem 6 0 7).imp
                 (pureDelta0_fsNameMem.reindex shMem)))))))))))))))
  obtain ⟨φ, _, hReal⟩ := hLeRaw.exists_formula
  refine ⟨φ, fun α hα r hr pr hpr => ?_⟩
  have hEnv : ∀ i, (envCons pr (envCons α (envCons r
      (envCons (aleph1In M) (envCons P₂ (envCons (fsCntFuns M) (envCons ∅ (fun _ =>
        ∅)))))))) i ∈ M := fun
    | 0 => hpr | 1 => hα | 2 => hr | 3 => h1M | 4 => hP2M | 5 => hCntM | 6 => h0M | _ + 7 => h0M
  rw [hReal M TransitiveModel.trans _ hEnv]
  simp only [envCons_zero, envCons_succ, b3DynamicLeStepPred]
  exact Iff.rfl

/-- Helper for `b3_exists_dynamic_fsBook`: forward direction of
`leStep' γ (f ↾ γ) ⊆ fsIterLe book γ`. -/
private theorem b3_dynamic_fsBook_leEq_fwd {M : Set ZFSet.{u}} [TransitiveModel M]
    {book f γ : ZFSet.{u}} (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hfFn : IsFunction f) (hω2Dom : ∀ α ∈ aleph2In M, α ∈ dom f)
    (hγ2 : γ ∈ aleph2In M)
    (hFAt : ∀ α ∈ aleph2In M,
      apply f α = ZFSet.pair (ZFSet.sep (b3DynamicLeStepPred M α (restrict f α))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)))) (apply book α))
    (ih : ∀ β ∈ γ, β ∈ aleph2In M →
      ZFSet.sep (b3DynamicLeStepPred M β (restrict f β))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M))) = fsIterLe M book β) :
    ∀ pr, pr ∈ ZFSet.sep (b3DynamicLeStepPred M γ (restrict f γ))
      (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M))) →
        pr ∈ fsIterLe M book γ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hγM := TransitiveModel.trans h2M hγ2
  have hγSub : γ ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hγ2
  let leStep' (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (b3DynamicLeStepPred M α r) (ZFSet.prod P₂ P₂)
  intro pr hpr
  rw [ZFSet.mem_sep] at hpr
  rcases hpr with ⟨hprProd, p, q, rfl, hpD, hqD, hqpD, hCoords⟩
  obtain ⟨hpP2, hqP2⟩ := ZFSet.pair_mem_prod.mp hprProd
  have hpγ : p ∈ fsDomain M γ := (mem_fsDomain_iff_dom_subset hγM h2M hγSub).mpr ⟨hpP2, hpD⟩
  have hqγ : q ∈ fsDomain M γ := (mem_fsDomain_iff_dom_subset hγM h2M hγSub).mpr ⟨hqP2, hqD⟩
  rw [mem_fsIterLe_iff hγSub hγM]
  refine ⟨hpγ, hqγ, hqpD, fun β hβq hGoodβ => ?_⟩
  have hβγ : β ∈ γ := hqD hβq
  have hβ2 : β ∈ aleph2In M := hγSub hβγ
  have hβM : β ∈ M := TransitiveModel.trans h2M hβ2
  have hβSub2 : β ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ2
  have hβSubγ : β ⊆ γ := (isOrdinal_aleph2In.mem hγ2).isTransitive _ hβγ
  have hleEqβ : leStep' β (restrict f β) = fsIterLe M book β := ih β hβγ hβ2
  have hFβN : apply book β ∈ fsNicePreorders M := apply_mem_codomain hBookFunc hβ2
  have hFβFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFβN).2
  have hMemR : ZFSet.pair β (ZFSet.pair (fsIterLe M book β) (apply book β)) ∈ restrict f γ :=
    mem_restrict.mpr ⟨hleEqβ ▸ (hFAt β hβ2) ▸ pair_apply_mem hfFn (hω2Dom β hβ2), β, hβγ, _, rfl⟩
  have hpRes : restrict p β ∈ P₂ := fsDomain_mono hβM h2M hβSub2
    (restrict_mem_fsDomain hγM hβM hβSubγ hpγ)
  have hResSpec : (∀ z ∈ restrict p β, z ∈ p ∧ ∃ δ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair δ ξ) ∧
      (∀ z ∈ p, (∃ δ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair δ ξ) → z ∈ restrict p β) :=
    ⟨fun z hz => let ⟨hzp, δ, hδβ, ξ, hE⟩ := mem_restrict.mp hz
      ⟨hzp, δ, hδβ, ξ, (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hpP2).2.1
        (hE ▸ hzp))).2, hE⟩,
     fun z hzp ⟨δ, hδβ, ξ, _, hE⟩ => mem_restrict.mpr ⟨hzp, δ, hδβ, ξ, hE⟩⟩
  have hMemIffβ : ∀ (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M) u ξ η,
      ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M β) (fsIterLe M book β) K u ξ η ↔
        ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ u ∈ fsIterLe M book β →
          ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ fsIterLe M book β ∧
            ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair ξ η) S ∈ K ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ fsIterLe M book β) := by
    intro K hKN u ξ η hξ hη
    have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hKN).2
    have hKApp := pair_apply_mem (isFunction_of_isFunc hKFn)
      ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, mem_fsDomain_iff_dom_subset hβM h2M hβSub2, and_imp]
    refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r₀ =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply K (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hKApp⟩, hKApp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hKFn).2 _ S _ hS hKApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIffβ : ∀ (g : ZFSet.{u}) (hgC : g ∈ fsCntFuns M) u ξ, ξ ∈ aleph1In M →
      (FSInA (fsDomain M β) (fsIterLe M book β) g u ξ ↔
        ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ u ∈ fsIterLe M book β →
          ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ fsIterLe M book β ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ fsIterLe M book β) := by
    intro g hgC u ξ hξ
    have hgFn := ((TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mp hgC).2
    have hgApp := pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hξ)
    simp only [FSInA, mem_fsDomain_iff_dom_subset hβM h2M hβSub2, and_imp]
    refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r₀ =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgApp⟩, hgApp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFn).2 _ S _ hS hgApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hβp : β ∈ dom p := hqpD β hβq
  have hξpMem := pair_apply_mem ((mem_fsDomain h2M).mp hpP2).2.2.1 hβp
  have hξqMem := pair_apply_mem ((mem_fsDomain h2M).mp hqP2).2.2.1 hβq
  have hξp1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hpP2).2.1 hξpMem)).2
  have hξq1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hqP2).2.1 hξqMem)).2
  refine (hMemIffβ _ hFβN (restrict p β) (apply p β) (apply q β) hξp1 hξq1).mpr
    (hCoords β hβq _ (mem_ran.mpr ⟨β, hMemR⟩) hMemR _ _ rfl (restrict p β) hpRes hResSpec ?_
      (apply p β) hξp1 hξpMem (apply q β) hξq1 hξqMem)
  exact ⟨⟨fun ξ hξ => (hMemIffβ _ hFβN _ ξ ξ hξ hξ).mp (hGoodβ.1.1 ξ hξ),
    fun ξ hξ => (hMemIffβ _ hFβN _ ξ ∅ hξ (omega_subset_aleph1In ZFSet.omega_zero)).mp
      (hGoodβ.1.2.1 ξ hξ),
    fun p₀ hp₀P hp₀D ξ hξ η hη ζ hζ h1 h2 => (hMemIffβ _ hFβN p₀ ξ ζ hξ hζ).mp
      (hGoodβ.1.2.2 p₀ ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hp₀P, hp₀D⟩)
        ξ hξ η hη ζ hζ ((hMemIffβ _ hFβN p₀ ξ η hξ hη).mpr h1)
        ((hMemIffβ _ hFβN p₀ η ζ hη hζ).mpr h2))⟩,
    fun g hgC p₀ hp₀P hp₀D ⟨hUnb, hInc⟩ => hGoodβ.2 g hgC p₀
      ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hp₀P, hp₀D⟩)
      ⟨fun δ hδ q₀ hq₀ hq₀p => by
        have hq₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hq₀
        obtain ⟨r₀, hr₀P, hr₀D, hr₀q, ξ, hξ, hδξ, hInA⟩ := hUnb δ hδ q₀ hq₀'.1 hq₀'.2 hq₀p
        exact ⟨r₀, (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hr₀P, hr₀D⟩, hr₀q,
          ξ, hξ, hδξ, (hInAIffβ g hgC r₀ ξ hξ).mpr hInA⟩,
       fun ξ hξ η hη hne q₀ hq₀ hq₀p hAξ hAη r₀ hr₀ hr₀q ζ hζ ⟨hM1, hM2⟩ => by
        have hq₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hq₀
        have hr₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hr₀
        exact hInc ξ hξ η hη hne q₀ hq₀'.1 hq₀'.2 hq₀p
          ((hInAIffβ g hgC q₀ ξ hξ).mp hAξ) ((hInAIffβ g hgC q₀ η hη).mp hAη)
          r₀ hr₀'.1 hr₀'.2 hr₀q ζ hζ
          ⟨(hMemIffβ _ hFβN r₀ ζ ξ hζ hξ).mp hM1, (hMemIffβ _ hFβN r₀ ζ η hζ hη).mp hM2⟩⟩⟩

/-- Helper for `b3_exists_dynamic_fsBook`: reverse direction of
`fsIterLe book γ ⊆ leStep' γ (f ↾ γ)`. -/
private theorem b3_dynamic_fsBook_leEq_bwd {M : Set ZFSet.{u}} [TransitiveModel M]
    {book f γ : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hfFn : IsFunction f) (hω2Dom : ∀ α ∈ aleph2In M, α ∈ dom f)
    (hγ2 : γ ∈ aleph2In M)
    (hFAt : ∀ α ∈ aleph2In M,
      apply f α = ZFSet.pair (ZFSet.sep (b3DynamicLeStepPred M α (restrict f α))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)))) (apply book α))
    (ih : ∀ β ∈ γ, β ∈ aleph2In M →
      ZFSet.sep (b3DynamicLeStepPred M β (restrict f β))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M))) = fsIterLe M book β) :
    ∀ pr, pr ∈ fsIterLe M book γ →
      pr ∈ ZFSet.sep (b3DynamicLeStepPred M γ (restrict f γ))
        (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M))) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hγM := TransitiveModel.trans h2M hγ2
  have hγSub : γ ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hγ2
  let leStep' (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (b3DynamicLeStepPred M α r) (ZFSet.prod P₂ P₂)
  intro pr hMem
  rw [ZFSet.mem_sep]
  -- Extract `p, q` from `pr ∈ fsIterLe M book γ ⊆ P_γ × P_γ`!
  have hprSub : pr ∈ ZFSet.prod (fsDomain M γ) (fsDomain M γ) :=
    (fsIterPoset M book hBookM hBookFunc γ (ZFSet.mem_insert_of_mem _ hγ2)).le_subset hMem
  obtain ⟨p, hpγ, q, hqγ, rfl⟩ := ZFSet.mem_prod.mp hprSub
  obtain ⟨_, _, hqpD, hCoords⟩ := (mem_fsIterLe_iff hγSub hγM).mp hMem
  have hp' := (mem_fsDomain_iff_dom_subset hγM h2M hγSub).mp hpγ
  have hq' := (mem_fsDomain_iff_dom_subset hγM h2M hγSub).mp hqγ
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨hp'.1, hq'.1⟩, p, q, rfl, hp'.2, hq'.2, hqpD, ?_⟩
  intro β hβq pairβ _ hβPair leβ Fβ hPairEq p' hp'P2 hResSpec hGoodRaw ξp hξp1 hβξp ξq hξq1 hβξq
  have hβγ : β ∈ γ := hq'.2 hβq
  have hβ2 : β ∈ aleph2In M := hγSub hβγ
  have hβM : β ∈ M := TransitiveModel.trans h2M hβ2
  have hβSub2 : β ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ2
  have hβSubγ : β ⊆ γ := (isOrdinal_aleph2In.mem hγ2).isTransitive _ hβγ
  have hleEqβ : leStep' β (restrict f β) = fsIterLe M book β := ih β hβγ hβ2
  have hPairEq2 : pairβ = ZFSet.pair (fsIterLe M book β) (apply book β) := by
    have h1 := (mem_restrict.mp hβPair).1
    have h2 : ZFSet.pair β (ZFSet.pair (leStep' β (restrict f β)) (apply book β)) ∈ f :=
      (hFAt β hβ2) ▸ pair_apply_mem hfFn (hω2Dom β hβ2)
    rw [hleEqβ] at h2
    exact hfFn.2 β pairβ _ h1 h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hPairEq.symm.trans hPairEq2)
  have hp'Eq : p' = restrict p β := ZFSet.ext fun z =>
    ⟨fun hz => let ⟨hzp, δ, hδβ, ξ, _, hE⟩ := hResSpec.1 z hz
      mem_restrict.mpr ⟨hzp, δ, hδβ, ξ, hE⟩,
     fun hz => let ⟨hzp, δ, hδβ, ξ, hE⟩ := mem_restrict.mp hz
      hResSpec.2 z hzp ⟨δ, hδβ, ξ, (ZFSet.pair_mem_prod.mp (((mem_fsDomain h2M).mp hp'.1).2.1
        (hE ▸ hzp))).2, hE⟩⟩
  subst hp'Eq
  have hFβN : apply book β ∈ fsNicePreorders M := apply_mem_codomain hBookFunc hβ2
  have hMemIffβ : ∀ (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M) u ξ η,
      ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M β) (fsIterLe M book β) K u ξ η ↔
        ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ u ∈ fsIterLe M book β →
          ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ fsIterLe M book β ∧
            ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair ξ η) S ∈ K ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ fsIterLe M book β) := by
    intro K hKN u ξ η hξ hη
    have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hKN).2
    have hKApp := pair_apply_mem (isFunction_of_isFunc hKFn)
      ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, mem_fsDomain_iff_dom_subset hβM h2M hβSub2, and_imp]
    refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r₀ =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply K (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hKApp⟩, hKApp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hKFn).2 _ S _ hS hKApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIffβ : ∀ (g : ZFSet.{u}) (hgC : g ∈ fsCntFuns M) u ξ, ξ ∈ aleph1In M →
      (FSInA (fsDomain M β) (fsIterLe M book β) g u ξ ↔
        ∀ q₀ ∈ P₂, dom q₀ ⊆ β → ZFSet.pair q₀ u ∈ fsIterLe M book β →
          ∃ r₀ ∈ P₂, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ fsIterLe M book β ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ fsIterLe M book β) := by
    intro g hgC u ξ hξ
    have hgFn := ((TransitiveModel.mem_funsIn h1M (cntSubsetsIn_mem hP2M)).mp hgC).2
    have hgApp := pair_apply_mem (isFunction_of_isFunc hgFn) ((dom_eq_of_isFunc hgFn).symm ▸ hξ)
    simp only [FSInA, mem_fsDomain_iff_dom_subset hβM h2M hβSub2, and_imp]
    refine forall_congr' fun q₀ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r₀ =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgApp⟩, hgApp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFn).2 _ S _ hS hgApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hGoodβ : FSStageGood M β (fsIterLe M book β) (apply book β) :=
    ⟨⟨fun ξ hξ => (hMemIffβ _ hFβN _ ξ ξ hξ hξ).mpr (hGoodRaw.1.1 ξ hξ),
      fun ξ hξ => (hMemIffβ _ hFβN _ ξ ∅ hξ (omega_subset_aleph1In ZFSet.omega_zero)).mpr
        (hGoodRaw.1.2.1 ξ hξ),
      fun p₀ hp₀ ξ hξ η hη ζ hζ h1 h2 =>
        have hp₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hp₀
        (hMemIffβ _ hFβN p₀ ξ ζ hξ hζ).mpr
          (hGoodRaw.1.2.2 p₀ hp₀'.1 hp₀'.2 ξ hξ η hη ζ hζ
            ((hMemIffβ _ hFβN p₀ ξ η hξ hη).mp h1)
            ((hMemIffβ _ hFβN p₀ η ζ hη hζ).mp h2))⟩,
     fun g hgC p₀ hp₀ ⟨hUnb, hInc⟩ => by
      have hp₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hp₀
      exact hGoodRaw.2 g hgC p₀ hp₀'.1 hp₀'.2
        ⟨fun δ hδ q₀ hq₀P hq₀D hq₀p => by
          obtain ⟨r₀, hr₀, hr₀q, ξ, hξ, hδξ, hInA⟩ := hUnb δ hδ q₀
            ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hq₀P, hq₀D⟩) hq₀p
          have hr₀' := (mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mp hr₀
          exact ⟨r₀, hr₀'.1, hr₀'.2, hr₀q, ξ, hξ, hδξ, (hInAIffβ g hgC r₀ ξ hξ).mp hInA⟩,
         fun ξ hξ η hη hne q₀ hq₀P hq₀D hq₀p hAξ hAη r₀ hr₀P hr₀D hr₀q ζ hζ ⟨hM1, hM2⟩ =>
          hInc ξ hξ η hη hne q₀
            ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hq₀P, hq₀D⟩) hq₀p
            ((hInAIffβ g hgC q₀ ξ hξ).mpr hAξ) ((hInAIffβ g hgC q₀ η hη).mpr hAη)
            r₀ ((mem_fsDomain_iff_dom_subset hβM h2M hβSub2).mpr ⟨hr₀P, hr₀D⟩) hr₀q ζ hζ
            ⟨(hMemIffβ _ hFβN r₀ ζ ξ hζ hξ).mpr hM1,
             (hMemIffβ _ hFβN r₀ ζ η hζ hη).mpr hM2⟩⟩⟩
  have hAppP : apply p β = ξp := apply_eq_of_mem ((mem_fsDomain h2M).mp hp'.1).2.2.1 hβξp
  have hAppQ : apply q β = ξq := apply_eq_of_mem ((mem_fsDomain h2M).mp hq'.1).2.2.1 hβξq
  exact (hMemIffβ _ hFβN (restrict p β) ξp ξq hξp1 hξq1).mp
    (hAppP ▸ hAppQ ▸ hCoords β hβq hGoodβ)

/-- Dynamic `fsIterPoset` bookkeeping theorem: given any `Definable3 M Choose` selecting a unique
`F ∈ fsNicePreorders M` for every `(α, leα)` in `M`, there exists a bookkeeping function
`book : ω₂^M → fsNicePreorders M` in `M` such that `Choose α (fsIterLe M book α) (apply book α)`
holds for every `α ∈ ω₂^M`. -/
private theorem b3_exists_dynamic_fsBook {M : Set ZFSet.{u}} [TransitiveModel M]
    {Choose : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hChooseDef : Definable3 M Choose)
    (hChooseUniq : ∀ α ∈ M, ∀ leα ∈ M, ∃! F, F ∈ fsNicePreorders M ∧ Choose α leα F) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      ∀ α ∈ aleph2In M, Choose α (fsIterLe M book α) (apply book α) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hP2ProdM : ZFSet.prod P₂ P₂ ∈ M := TransitiveModel.prod_mem hP2M hP2M
  have hNiceM : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hCntM : fsCntFuns M ∈ M := fsCntFuns_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  let leStep' (α r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (b3DynamicLeStepPred M α r) (ZFSet.prod P₂ P₂)
  obtain ⟨φLe, hφLe⟩ := b3_dynamic_fsBook_leStep_raw M
  have hLeStep'M : ∀ α ∈ M, ∀ r ∈ M, leStep' α r ∈ M := fun α hα r hr => by
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => α | 1 => r | 2 => aleph1In M | 3 => P₂ | 4 => fsCntFuns M | _ => ∅
    have hσ : ∀ i, σ i ∈ M := fun
      | 0 => hα | 1 => hr | 2 => h1M | 3 => hP2M | 4 => hCntM | _ + 5 => h0M
    let mp : ℕ → ℕ := fun | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 5 | 4 => 7 | 5 => 9 | _ => 11
    have hD1 : Definable1 M (fun pr => b3DynamicLeStepPred M α r pr) :=
      ⟨φLe.reindex mp, σ, hσ, fun ρ hρ => by
        rw [realize_reindex]
        have hEq : (interleave ρ σ ∘ mp) = envCons (ρ 0) (envCons α (envCons r
            (envCons (aleph1In M) (envCons P₂ (envCons (fsCntFuns M) (envCons ∅ (fun _ =>
              ∅))))))) := by
          funext i; dsimp only [Function.comp_apply, mp]; match i with
          | 0 => exact interleave_even ρ σ 0
          | 1 => exact interleave_odd ρ σ 0
          | 2 => exact interleave_odd ρ σ 1
          | 3 => exact interleave_odd ρ σ 2
          | 4 => exact interleave_odd ρ σ 3
          | 5 => exact interleave_odd ρ σ 4
          | 6 => exact interleave_odd ρ σ 5
          | _ + 7 => exact interleave_odd ρ σ 5
        rw [hEq]; exact (hφLe α hα r hr (ρ 0) (hρ 0)).symm⟩
    exact TransitiveModel.sep_mem_of_definable hD1 hP2ProdM
  classical
  let G (α r : ZFSet.{u}) : ZFSet.{u} :=
    if h : α ∈ M ∧ r ∈ M then
      ZFSet.pair (leStep' α r) (hChooseUniq α h.1 (leStep' α r) (hLeStep'M α h.1 r h.2)).choose
    else ∅
  have hGSpec : ∀ α ∈ M, ∀ r ∈ M,
      ∃ F ∈ fsNicePreorders M, Choose α (leStep' α r) F ∧ G α r = ZFSet.pair (leStep' α r) F := by
    intro α hα r hr
    have hCh := (hChooseUniq α hα (leStep' α r) (hLeStep'M α hα r hr)).choose_spec.1
    exact ⟨_, hCh.1, hCh.2, by simp only [G, hα, hr, and_self, ↓reduceDIte]⟩
  have hGM : ∀ α ∈ M, ∀ r ∈ M, G α r ∈ M := fun α hα r hr => by
    obtain ⟨F, hFN, _, hEq⟩ := hGSpec α hα r hr
    rw [hEq]
    exact TransitiveModel.pair_mem (hLeStep'M α hα r hr) (TransitiveModel.trans hNiceM hFN)
  have hGDef : Definable3 M (fun α r y => y = G α r) := by
    -- `y = G α r ↔ ∃ le ∈ 𝒫^M(P₂ × P₂), (∀ pr ∈ P₂ × P₂, pr ∈ le ↔ leStepPred α r pr) ∧
    --   ∃ F ∈ fsNicePreorders M, Choose α le F ∧ y = ZFSet.pair le F`!
    have hLePredDef : DefinablePred M (fun ρ => b3DynamicLeStepPred M (ρ 1) (ρ 2) (ρ 0)) := by
      let σ : ℕ → ZFSet.{u} := fun | 0 => aleph1In M | 1 => P₂ | 2 => fsCntFuns M | _ => ∅
      have hσ : ∀ i, σ i ∈ M := fun | 0 => h1M | 1 => hP2M | 2 => hCntM | _ + 3 => h0M
      let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 5 | _ => 7
      refine ⟨φLe.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
      rw [realize_reindex]
      have hEq : (interleave ρ σ ∘ mp) = envCons (ρ 0) (envCons (ρ 1) (envCons (ρ 2)
          (envCons (aleph1In M) (envCons P₂ (envCons (fsCntFuns M) (envCons ∅ (fun _ =>
            ∅))))))) := by
        funext i; dsimp only [Function.comp_apply, mp]; match i with
        | 0 => exact interleave_even ρ σ 0
        | 1 => exact interleave_even ρ σ 1
        | 2 => exact interleave_even ρ σ 2
        | 3 => exact interleave_odd ρ σ 0
        | 4 => exact interleave_odd ρ σ 1
        | 5 => exact interleave_odd ρ σ 2
        | 6 => exact interleave_odd ρ σ 3
        | _ + 7 => exact interleave_odd ρ σ 3
      rw [hEq]; exact (hφLe (ρ 1) (hρ 1) (ρ 2) (hρ 2) (ρ 0) (hρ 0)).symm
    -- `hEqLe : DefinablePred M (fun ρ => ρ 0 = leStep' (ρ 1) (ρ 2))` via extensionality on `P₂ ×
    -- P₂`!
    have hMemP2P2 : DefinablePred M (fun ρ => ρ 0 ∈ ZFSet.prod P₂ P₂) :=
      DefinablePred.mem_const (i := 0) hP2ProdM
    have hPrIff : DefinablePred M (fun ρ =>
        (ρ 0 ∈ ρ 1 ↔ ρ 0 ∈ ZFSet.prod P₂ P₂ ∧ b3DynamicLeStepPred M (ρ 2) (ρ 3) (ρ 0))) :=
      (pureDelta0_toDefinablePred (PureDelta0.mem 0 1)).iff
        (hMemP2P2.and (hLePredDef.reindex (fun | 0 => 0 | 1 => 2 | _ => 3)))
    have hLeEqDef : DefinablePred M (fun ρ =>
        ∀ pr ∈ M, pr ∈ ρ 0 ↔ pr ∈ ZFSet.prod P₂ P₂ ∧ b3DynamicLeStepPred M (ρ 1) (ρ 2) pr) :=
      hPrIff.all
    have hBody : DefinablePred M (fun ρ =>
        (∀ pr ∈ M, pr ∈ ρ 1 ↔ pr ∈ ZFSet.prod P₂ P₂ ∧ b3DynamicLeStepPred M (ρ 2) (ρ 3) pr) ∧
        ρ 0 ∈ fsNicePreorders M ∧ Choose (ρ 2) (ρ 1) (ρ 0) ∧ ρ 4 = ZFSet.pair (ρ 1) (ρ 0)) :=
      (hLeEqDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 3)).and
        ((DefinablePred.mem_const (i := 0) hNiceM).and
          ((hChooseDef.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).and
            (pureDelta0_toDefinablePred (PureDelta0.isPair 1 0 4))))
    -- Quantify `∃ F ∈ M` (index 0) and `∃ le ∈ M` (index 0 after first `ex`):
    -- free vars after `ex` twice: `0=α, 1=r, 2=y`!
    exact (hBody.ex.ex).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨le, hleM, F, _, hleEq, hFN, hCh, hyEq⟩
        have hEqLe : le = leStep' (ρ 0) (ρ 1) := ZFSet.ext fun pr => by
          rw [ZFSet.mem_sep]
          exact ⟨fun h => (hleEq pr (TransitiveModel.trans hleM h)).mp h,
            fun h => (hleEq pr (TransitiveModel.trans hP2ProdM h.1)).mpr h⟩
        subst hEqLe
        obtain ⟨F₀, hF₀N, hCh₀, hGEq⟩ := hGSpec (ρ 0) (hρ 0) (ρ 1) (hρ 1)
        have hFEq : F = F₀ :=
          (hChooseUniq (ρ 0) (hρ 0) _ (hLeStep'M (ρ 0) (hρ 0) (ρ 1) (hρ 1))).unique
            ⟨hFN, hCh⟩ ⟨hF₀N, hCh₀⟩
        rw [hyEq, hFEq, hGEq]
      · intro hEq
        refine ⟨leStep' (ρ 0) (ρ 1), hLeStep'M (ρ 0) (hρ 0) (ρ 1) (hρ 1), ?_⟩
        obtain ⟨F, hFN, hCh, hGEq⟩ := hGSpec (ρ 0) (hρ 0) (ρ 1) (hρ 1)
        refine ⟨F, TransitiveModel.trans hNiceM hFN, fun pr _ => ZFSet.mem_sep,
          hFN, hCh, hEq.trans hGEq⟩
  -- Apply `exists_wfRecApprox_mem` to `G` at `ω₂^M`!
  obtain ⟨f, hfM, haf, hω2Dom⟩ := exists_wfRecApprox_mem hGM hGDef h2M
  have hfAt : ∀ α ∈ aleph2In M, apply f α = G α (restrict f α) := fun α hα2 =>
    haf.2.2 α (haf.2.1.mem_trans hα2 hω2Dom)
  -- Extract `book : ω₂^M → fsNicePreorders M` as the second projection of `f ↾ ω₂^M`!
  let book := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M, ∃ F ∈ fsNicePreorders M,
      pr = ZFSet.pair α F ∧ ∃ le ∈ M, ZFSet.pair α (ZFSet.pair le F) ∈ f)
    (ZFSet.prod (aleph2In M) (fsNicePreorders M))
  have hBookM : book ∈ M := by
    -- Build `book` cleanly using `bex_pair`:
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair α F ∧
          ∃ y ∈ ran (ρ 3), ZFSet.pair α y ∈ ρ 3 ∧ ∃ le F', y = ZFSet.pair le F' ∧ F' = F) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex_pair 0 (PureDelta0.eq 0 3))))))
    have hD1 := hRaw2.toDefinable1 (M := M) [aleph2In M, fsNicePreorders M, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    have hEqBook : book = ZFSet.sep (fun pr => ∃ α ∈ aleph2In M, ∃ F ∈ fsNicePreorders M,
        pr = ZFSet.pair α F ∧ ∃ y ∈ ran f, ZFSet.pair α y ∈ f ∧
          ∃ le F', y = ZFSet.pair le F' ∧
            F' = F) (ZFSet.prod (aleph2In M) (fsNicePreorders M)) := by
      ext pr; simp only [book, ZFSet.mem_sep]
      refine and_congr_right fun _ => exists_congr fun α => and_congr_right fun _ =>
        exists_congr fun F => and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨le, _, h⟩ => ⟨ZFSet.pair le F, mem_ran.mpr ⟨α, h⟩, h, le, F, rfl, rfl⟩,
         fun ⟨y, _, h, le, F', hy, hF'⟩ => by
          have hyM : y ∈ M := TransitiveModel.trans (ran_mem hfM) (mem_ran.mpr ⟨α, h⟩)
          have hleM : le ∈ M := TransitiveModel.trans
            (dom_mem (TransitiveModel.singleton_mem hyM))
            (mem_dom.mpr ⟨F', hy ▸ ZFSet.mem_singleton.mpr rfl⟩)
          exact ⟨le, hleM, hF' ▸ hy ▸ h⟩⟩
    rw [hEqBook]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h2M hNiceM)
  have hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book := by
    refine ⟨ZFSet.sep_subset, fun α hα2 => ?_⟩
    have hαM := TransitiveModel.trans h2M hα2
    have hαDom := haf.2.1.mem_trans hα2 hω2Dom
    obtain ⟨F, hFN, _, hGEq⟩ := hGSpec α hαM (restrict f α) (restrict_mem hfM hαM)
    have hAppEq : apply f α = ZFSet.pair (leStep' α (restrict f α)) F := (hfAt α hα2).trans hGEq
    have hMemF : ZFSet.pair α (ZFSet.pair (leStep' α (restrict f α)) F) ∈ f :=
      hAppEq ▸ pair_apply_mem haf.1 hαDom
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hFN⟩, α, hα2, F, hFN, rfl,
      leStep' α (restrict f α), hLeStep'M α hαM _ (restrict_mem hfM hαM), hMemF⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, le', _, hMemF'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (ZFSet.pair_inj.mp (haf.1.2 α _ _ hMemF' hMemF)).2
  have hFAt : ∀ α ∈ aleph2In M,
      apply f α = ZFSet.pair (leStep' α (restrict f α)) (apply book α) ∧
      Choose α (leStep' α (restrict f α)) (apply book α) := fun α hα2 => by
    have hαM := TransitiveModel.trans h2M hα2
    obtain ⟨F, hFN, hCh, hGEq⟩ := hGSpec α hαM (restrict f α) (restrict_mem hfM hαM)
    have hAppEq : apply f α = ZFSet.pair (leStep' α (restrict f α)) F := (hfAt α hα2).trans hGEq
    have hMemF : ZFSet.pair α (ZFSet.pair (leStep' α (restrict f α)) F) ∈ f :=
      hAppEq ▸ pair_apply_mem haf.1 (haf.2.1.mem_trans hα2 hω2Dom)
    have hBookApp : apply book α = F := apply_eq_of_mem (isFunction_of_isFunc hBookFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hFN⟩, α, hα2, F, hFN, rfl,
        leStep' α (restrict f α), hLeStep'M α hαM _ (restrict_mem hfM hαM), hMemF⟩)
    exact ⟨hBookApp ▸ hAppEq, hBookApp ▸ hCh⟩
  -- Prove by `mem_wf` induction on `α ∈ ω₂^M` that `leStep' α (restrict f α) = fsIterLe M book α`!
  have hLeEq : ∀ α ∈ aleph2In M, leStep' α (restrict f α) = fsIterLe M book α := fun α hα2 =>
    ZFSet.mem_wf.induction
      (C := fun γ => γ ∈ aleph2In M → leStep' γ (restrict f γ) = fsIterLe M book γ)
      α (fun γ ih hγ2 => ZFSet.ext fun pr =>
        ⟨b3_dynamic_fsBook_leEq_fwd hBookFunc haf.1 (fun β hβ2 => haf.2.1.mem_trans hβ2 hω2Dom)
          hγ2 (fun β hβ2 => (hFAt β hβ2).1) ih pr,
         b3_dynamic_fsBook_leEq_bwd hBookM hBookFunc haf.1 (fun β hβ2 =>
           haf.2.1.mem_trans hβ2 hω2Dom)
          hγ2 (fun β hβ2 => (hFAt β hβ2).1) ih pr⟩)
      hα2
  refine ⟨book, hBookM, hBookFunc, fun α hα2 => ?_⟩
  rw [← hLeEq α hα2]; exact (hFAt α hα2).2


private def b3FBad (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {∅}

private theorem b3FBad_mem_fsNicePreorders {M : Set ZFSet.{u}} [TransitiveModel M] :
    b3FBad M ∈ fsNicePreorders M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (aleph2In M)) :=
    (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isCountableIn_of_isFiniteIn
        (TransitiveModel.empty_mem M) isFiniteIn_empty⟩
  refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mpr ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M)
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)), fun z hz => by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ h0Cnt⟩,
      fun x hx => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩,
        fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩

private theorem b3_not_fsIsPreorder_fBad {M : Set ZFSet.{u}} [TransitiveModel M]
    {α leα : ZFSet.{u}} (h0P : (∅ : ZFSet.{u}) ∈ fsDomain M α)
    (h0Le : ZFSet.pair ∅ ∅ ∈ leα) : ¬ FSIsPreorder M α leα (b3FBad M) := by
  intro hPre
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨r, _, _, t, ht, _, _⟩ := hPre.1 ∅ h01 ∅ h0P h0Le
  have hFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp (b3FBad_mem_fsNicePreorders (M := M))).2
  have hApp : apply (b3FBad M) (ZFSet.pair ∅ ∅) = ∅ :=
    apply_eq_of_mem (isFunction_of_isFunc hFn)
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, h01⟩, ZFSet.mem_singleton.mpr rfl⟩)
  exact ZFSet.notMem_empty t (hApp ▸ ht)

/-- Helper for `b3_exists_sigmaCentred_book`: `Definable3 M` for `b3FSIsSigmaCentred`. -/
private theorem b3_sigmaCentred_book_scDef {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable3 M (fun α leα F =>
      α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ b3FSIsSigmaCentred M α leα F) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hNiceM : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hFin1M : b3FinSubsetsIn M (aleph1In M) ∈ M := b3FinSubsetsIn_mem h1M
  obtain ⟨φ, _, hReal⟩ := b3_pureDelta0_fsIsSigmaCentred.exists_formula
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => aleph1In M | 1 => P₂ | 2 => fsNicePreorders M | 3 => ZFSet.omega
    | _ => b3FinSubsetsIn M (aleph1In M)
  have hσ : ∀ i, σ i ∈ M := fun
    | 0 => h1M | 1 => hP2M | 2 => hNiceM | 3 => hW | _ + 4 => hFin1M
  let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 5 | 6 => 7 | _ => 9
  have hRawDef : DefinablePred M (fun ρ => Realize M φ (interleave ρ σ ∘ mp)) :=
    ⟨φ.reindex mp, σ, hσ, fun _ _ => by rw [realize_reindex]⟩
  refine ((DefinablePred.mem_const (i := 0) h2M).and
    ((DefinablePred.mem_const (i := 2) hNiceM).and hRawDef)).of_iff fun ρ hρ => ?_
  refine and_congr_right fun hα2 => and_congr_right fun hFN => ?_
  have hαM := TransitiveModel.trans h2M hα2
  have hαSub : ρ 0 ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDomIff : ∀ x, x ∈ fsDomain M (ρ 0) ↔ x ∈ P₂ ∧ dom x ⊆ ρ 0 :=
    fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hMemIff : ∀ (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M) p ξ η,
      ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M (ρ 0)) (ρ 1) K p ξ η ↔
        ∀ q ∈ P₂, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
          ∃ r ∈ P₂, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair ξ η) S ∈ K ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) := by
    intro K hKN p ξ η hξ hη
    have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hKN).2
    have hApp := pair_apply_mem (isFunction_of_isFunc hKFn)
      ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply K (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hApp⟩, hApp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hKFn).2 _ S _ hS hApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  refine Iff.trans (hReal M TransitiveModel.trans _ (fun i => interleave_mem hρ hσ (mp i))) ?_
  have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
  have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
  have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
  have h3 : interleave ρ σ (mp 3) = aleph1In M := interleave_odd ρ σ 0
  have h4 : interleave ρ σ (mp 4) = P₂ := interleave_odd ρ σ 1
  have h5 : interleave ρ σ (mp 5) = fsNicePreorders M := interleave_odd ρ σ 2
  have h6 : interleave ρ σ (mp 6) = ZFSet.omega := interleave_odd ρ σ 3
  have h7 : interleave ρ σ (mp 7) = b3FinSubsetsIn M (aleph1In M) := interleave_odd ρ σ 4
  dsimp only [Function.comp_apply]
  rw [h0, h1, h2, h3, h4, h5, h6, h7]
  refine forall_congr' fun p => by
    rw [hDomIff, and_imp]
    exact imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => by
        rw [hDomIff]
        exact ⟨fun ⟨hrP, hrD, hrp, h, hhN, hCov, hCen⟩ => ⟨⟨hrP, hrD⟩, hrp, h, hhN,
          fun ξ hξ q hq hqr => by
            have hq' := (hDomIff q).mp hq
            obtain ⟨s, hsP, hsD, hsq, n, hnW, hm⟩ := hCov ξ hξ q hq'.1 hq'.2 hqr
            exact ⟨s, (hDomIff s).mpr ⟨hsP, hsD⟩, hsq, n, hnW,
              (hMemIff h hhN s ξ n hξ (omega_subset_aleph1In hnW)).mpr hm⟩,
          fun n hnW A hA q hq hqr hAIn => by
            have hASub := ((mem_b3FinSubsetsIn h1M).mp hA).2.1
            have hq' := (hDomIff q).mp hq
            obtain ⟨s, hsP, hsD, hsq, ζ, hζ1, hm⟩ := hCen n hnW A hA q hq'.1 hq'.2 hqr
              (fun ξ hξA =>
                (hMemIff h hhN q ξ n (hASub hξA) (omega_subset_aleph1In hnW)).mp (hAIn ξ hξA))
            exact ⟨s, (hDomIff s).mpr ⟨hsP, hsD⟩, hsq, ζ, hζ1, fun ξ hξA =>
              (hMemIff (ρ 2) hFN s ζ ξ hζ1 (hASub hξA)).mpr (hm ξ hξA)⟩⟩,
         fun ⟨⟨hrP, hrD⟩, hrp, h, hhN, hCov, hCen⟩ => ⟨hrP, hrD, hrp, h, hhN,
          fun ξ hξ q hqP hqD hqr => by
            obtain ⟨s, hs, hsq, n, hnW, hm⟩ := hCov ξ hξ q ((hDomIff q).mpr ⟨hqP, hqD⟩) hqr
            have hs' := (hDomIff s).mp hs
            exact ⟨s, hs'.1, hs'.2, hsq, n, hnW,
              (hMemIff h hhN s ξ n hξ (omega_subset_aleph1In hnW)).mp hm⟩,
          fun n hnW A hA q hqP hqD hqr hAIn => by
            have hASub := ((mem_b3FinSubsetsIn h1M).mp hA).2.1
            obtain ⟨s, hs, hsq, ζ, hζ1, hm⟩ := hCen n hnW A hA q ((hDomIff q).mpr ⟨hqP, hqD⟩) hqr
              (fun ξ hξA =>
                (hMemIff h hhN q ξ n (hASub hξA) (omega_subset_aleph1In hnW)).mpr (hAIn ξ hξA))
            have hs' := (hDomIff s).mp hs
            exact ⟨s, hs'.1, hs'.2, hsq, ζ, hζ1, fun ξ hξA =>
              (hMemIff (ρ 2) hFN s ζ ξ hζ1 (hASub hξA)).mp (hm ξ hξA)⟩⟩⟩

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

/-- Helper: in any `fsIterPoset`, every stage `α ∈ ω₂^M` belongs to `dom p` for some `p ∈ G`. -/
private theorem b3_fsIter_exists_dom_mem (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hαIns2 : insert α α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ∃ p ∈ G, α ∈ dom p := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  let D0 := ZFSet.sep (fun p => α ∈ dom p) P₂.P
  have hD0M : D0 ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [α]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) P₂.P_mem
  have hD0Dense : P₂.IsDense D0 := by
    intro w hw
    by_cases hαw : α ∈ dom w
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, hαw⟩, P₂.le_refl w hw⟩
    · have hwα : restrict w α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hw
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hwα
      let q := insert (ZFSet.pair α ∅) (restrict w α)
      have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.empty_mem M.carrier)) huM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h01⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (huSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, ∅, h⟩) (huFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
            · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
        have hdom : dom q = insert α (dom (restrict w α)) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨∅, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
      have hRestrEq : restrict w (insert α α) = restrict w α := by
        ext z; simp only [mem_restrict]
        refine ⟨fun ⟨hzw, γ, hγ1, ζ, hE⟩ => ?_,
          fun ⟨hzw, γ, hγα, ζ, hE⟩ => ⟨hzw, γ, ZFSet.mem_insert_of_mem _ hγα, ζ, hE⟩⟩
        rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
        · exact (hαw (mem_dom.mpr ⟨ζ, hE ▸ hzw⟩)).elim
        · exact ⟨hzw, γ, hγα, ζ, hE⟩
      have hqLe : ZFSet.pair q (restrict w (insert α α)) ∈
          fsIterLe M.carrier book (insert α α) := by
        rw [hRestrEq, mem_fsIterLe_iff hα1Sub hα1M]
        have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
        have hRestrQ : restrict q α = restrict w α := by
          ext z; constructor
          · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
            rcases ZFSet.mem_insert_iff.mp hzq with hE | hzu
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.mem_irrefl γ hγα).elim
            · exact hzu
          · intro hzu; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγα, ζ, rfl⟩
        refine ⟨hqPα1, fsDomain_mono hαM hα1M hαSubα1 hwα,
          fun γ hγ => let ⟨ζ, h⟩ := mem_dom.mp hγ
            mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩, fun γ hγ hG' => ?_⟩
        have hγα := (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).2
        have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_aleph2In.mem hα2).isTransitive _ hγα hδ
        have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγ
          mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
        rw [← restrict_restrict_of_subset hγSubα, hRestrQ, ← apply_restrict hqFn hγq hγα, hRestrQ]
        exact ((mem_fsIterLe_iff hαSub hαM).mp (Pα.le_refl _ hwα)).2.2.2 γ hγ hG'
      obtain ⟨hrP₂, _, _, hrw⟩ :=
        fsIter_compat_of_le_restrict hω2Ins hα1Ins hα1Sub hw hqPα1 hqLe
      exact ⟨q ∪ (w \ restrict w (insert α α)), ZFSet.mem_sep.mpr ⟨hrP₂,
        mem_dom.mpr ⟨∅, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _))⟩⟩, hrw⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D0 hD0M hD0Dense
  exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩

/-- Helper: stage-`α` filter `H := { apply p α | p ∈ G ∧ α ∈ dom p }` is a filter on
`fsStagePoset` in `M[G]`. -/
private theorem b3_fsIter_stage_filter_basic (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    H ∈ (M.extend P₂ hG).carrier ∧ H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ p ∈ G, restrict p α ∈ Gα) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ aleph2In M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α.rank < (aleph2In M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
        isOrdinal_aleph2In.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_aleph2In.toZFSet_rank_eq, ← (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hFαN : apply book α ∈ fsNicePreorders M.carrier := apply_mem_codomain hBookFunc hα2
  let MG := (M.extend P₂ hG).carrier
  let GSet := genericSet P₂ G
  let H := ZFSet.sep (fun ξ => ∃ p ∈ GSet, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  have hHM : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair (ρ 2) (ρ 0) ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)
    have hD1 := hRaw.toDefinable1 (M := MG) [GSet, α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact genericSet_mem_genericExtension P₂ hG.toIsFilter
      · exact subset_genericExtension P₂ hG.toIsFilter.one_mem hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension P₂ hG.toIsFilter.one_mem hω1M)
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  have hRestrGα : ∀ p ∈ G, restrict p α ∈ Gα := by
    intro p hpG
    have hpP₂ := hG.toIsFilter.subset hpG
    have hrα : restrict p α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hpP₂
    have hple : P₂.Le p (restrict p α) := by
      change ZFSet.pair p (restrict p α) ∈ fsIterLe M.carrier book (aleph2In M.carrier)
      rw [mem_fsIterLe_iff (fun _ h => h) hω2M]
      refine ⟨hpP₂, fsDomain_mono hαM hω2M hαSub hrα,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hG' => ?_⟩
      obtain ⟨hγp, hγα⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hω2M).mp hpP₂).2.2.1 hγp hγα]
      exact ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl p hpP₂)).2.2.2 γ hγp hG'
    exact ⟨hG.toIsFilter.upward hpG (fsDomain_mono hαM hω2M hαSub hrα) hple, hrα⟩
  have hUp : ∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) → η ∈ H := by
    intro ξ hξH η hη1 hξη
    obtain ⟨hξ1, p, hpG, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨_, _, t, htF, htGα⟩ := mem_fsEvalRel.mp hξη
    have htGα' : t ∈ Gα := (mem_genericSet hGα.toIsFilter.subset).mp htGα
    obtain ⟨v, hvG, hvp, hvt⟩ := hG.toIsFilter.directed hpG htGα'.1
    have hvP₂ := hG.toIsFilter.subset hvG
    have hvα : restrict v α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hvP₂
    have hvαt : Pα.Le (restrict v α) t := by
      have h1 := fsIter_le_restrict hω2Ins hαIns hαSub hvt
      rwa [restrict_eq_self_of_mem_fsDomain hαM htGα'.2] at h1
    let q := insert (ZFSet.pair α η) (restrict v α)
    have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hvα
      refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
        (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) huM,
        fun z hz => by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
          · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩
          · obtain ⟨γ, hγ, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩,
        ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, η, h⟩) (huFn.1 z),
         fun γ ζ₁ ζ₂ h1 h2 => by
          rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
            rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
          · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
          · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
      have hdomQ : dom q = insert α (dom (restrict v α)) := by
        ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
        exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
            (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
          fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
            (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
      rw [hdomQ]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
    have hvq : P₂.Le v q := by
      change ZFSet.pair v q ∈ fsIterLe M.carrier book (aleph2In M.carrier)
      rw [mem_fsIterLe_iff (fun _ h => h) hω2M]
      have hαp : α ∈ dom p := mem_dom.mpr ⟨ξ, hαξ⟩
      have hvp' := (mem_fsIterLe_iff (fun _ h => h) hω2M).mp hvp
      have hαv : α ∈ dom v := hvp'.2.2.1 hαp
      have hvFn := ((mem_fsDomain hω2M).mp hvP₂).2.2.1
      have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
      refine ⟨hvP₂, fsDomain_mono hα1M hω2M hα1Sub hqPα1, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · exact (ZFSet.pair_inj.mp hEq).1 ▸ hαv
        · exact (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          rw [apply_eq_of_mem hqFn (ZFSet.mem_insert _ _)]
          have h1 := hvp'.2.2.2 γ hαp hGood
          rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαξ] at h1
          have hvζ1 : apply v γ ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp
            (((mem_fsDomain hω2M).mp hvP₂).2.1 (pair_apply_mem hvFn hαv))).2
          exact hGood.1.2.2 (restrict v γ) hvα (apply v γ) hvζ1 ξ hξ1 η hη1 h1
            (fun w hw hwv => ⟨w, hw, Pα.le_refl w hw, t, htF, htGα'.2, Pα.le_trans hwv hvαt⟩)
        · have hγv : γ ∈ dom v := (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
          have hAppQ : apply q γ = apply v γ := by
            rw [apply_eq_of_mem hqFn hγζ, apply_eq_of_mem hvFn (mem_restrict.mp hzu).1]
          rw [hAppQ]
          exact ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl v hvP₂)).2.2.2 γ hγv hG'
    exact (hMemH η).mpr ⟨hη1, q,
      hG.toIsFilter.upward hvG (fsDomain_mono hα1M hω2M hα1Sub hqPα1) hvq, ZFSet.mem_insert _ _⟩
  have h0H : (∅ : ZFSet.{u}) ∈ H := by
    obtain ⟨p, hpG, hαp⟩ := b3_fsIter_exists_dom_mem M hBookM hBookFunc hα2 hαIns2 hG
    have hξp := pair_apply_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαp
    have hξ1 : apply p α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.1 hξp)).2
    exact hUp (apply p α) ((hMemH _).mpr ⟨hξ1, p, hpG, hξp⟩) ∅ h01
      ((fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN Pα.one_mem_P hξ1 h01).mp
        (hGood.1.2.1 (apply p α) hξ1) Gα hGα hGα.toIsFilter.one_mem)
  have hDir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H,
      ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) ∧
      ZFSet.pair ζ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) := by
    intro ξ hξH η hηH
    obtain ⟨hξ1, p₁, hp₁G, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨hη1, p₂, hp₂G, hαη⟩ := (hMemH η).mp hηH
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.toIsFilter.directed hp₁G hp₂G
    have hrP₂ := hG.toIsFilter.subset hrG
    have hαp₁ : α ∈ dom p₁ := mem_dom.mpr ⟨ξ, hαξ⟩
    have hαp₂ : α ∈ dom p₂ := mem_dom.mpr ⟨η, hαη⟩
    have hαr : α ∈ dom r := ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.1 hαp₁
    have hζr := pair_apply_mem ((mem_fsDomain hω2M).mp hrP₂).2.2.1 hαr
    have hζ1 : apply r α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hrP₂).2.1 hζr)).2
    have hrαG : restrict r α ∈ Gα := hRestrGα r hrG
    have h1 := ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.2 α hαp₁ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₁G)).2.2.1 hαξ] at h1
    have h2 := ((mem_fsIterLe_iff (fun _ h => h) hω2M).mp hrp₂).2.2.2 α hαp₂ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₂G)).2.2.1 hαη] at h2
    exact ⟨apply r α, (hMemH _).mpr ⟨hζ1, r, hrG, hζr⟩,
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hξ1).mp h1 Gα hGα hrαG,
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hη1).mp h2 Gα hGα hrαG⟩
  exact ⟨hHM, ZFSet.sep_subset, h0H, hUp, hDir, hRestrGα⟩

/-- Helper: definability in `M` of the stage-`(α+1)` dense set `UD` deciding membership in `g`. -/
private theorem b3_fsIter_stage_ud_mem (M : CTM.{u}) {book α g : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hαIns2 : insert α α ∈ aleph2In M.carrier)
    (hgCnt : g ∈ fsCntFuns M.carrier) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α)
      (ZFSet.mem_insert_of_mem _ hαIns2)
    ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
  let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α)
    (ZFSet.mem_insert_of_mem _ hαIns2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have hFαN : apply book α ∈ fsNicePreorders M.carrier := apply_mem_codomain hBookFunc hα2
  have hgM : g ∈ M.carrier := TransitiveModel.trans fsCntFuns_mem hgCnt
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  have hRestrQ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ ∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) ∧
      (∀ z ∈ ρ 1, (∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
      (PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 1 ((PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  let inA1 : ℕ → ℕ | 0 => 3 | 1 => 4 | 2 => 6 | 3 => 1 | 4 => 0 | _ => 8
  let inA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 8 | 3 => 1 | 4 => 0 | _ => 10
  let memF2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 1 | 4 => 0 | 5 => 2 | _ => 10
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 6 ((hDomSub 0 2).and (hRestrQ.and
      ((PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 2).and (pureDelta0_fsInA.reindex inA1))).or
       (PureDelta0.bex 6 (PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 2 5).imp
         (PureDelta0.ball 8 (((pureDelta0_fsNameMem.reindex memF2).and
           (pureDelta0_fsInA.reindex inA2)).not)))))))))
  have hD1 := hRaw.toDefinable1 (M := M.carrier)
    [α, Pα.le, apply book α, g, aleph1In M.carrier, P₂.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact TransitiveModel.trans fsNicePreorders_mem hFαN
      · exact hgM
      · exact hω1M
      · exact P₂.P_mem)
  have hFαFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem P₂.P_mem)).mp hFαN).2
  have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mp hgCnt).2
  have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ P₂.P ∧ dom x ⊆ α :=
    fun x => mem_fsDomain_iff_dom_subset hαM hω2M hαSub
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem Pα.P Pα.le (apply book α) p ξ η ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran (apply book α), ZFSet.pair (ZFSet.pair ξ η) S ∈ apply book α ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFαFunc)
      ((dom_eq_of_isFunc hFαFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply (apply book α) (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFαFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA Pα.P Pα.le g p ξ ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
      ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hEqUD : ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P =
      ZFSet.sep (fun q =>
        ∃ q' ∈ P₂.P, dom q' ⊆ α ∧
          ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
           (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ∧
          ((∃ ζ ∈ aleph1In M.carrier, ZFSet.pair α ζ ∈ q ∧ FSInA Pα.P Pα.le g q' ζ) ∨
           (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r q' → ∀ η ∈ aleph1In M.carrier,
             ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η)))) Pα1.P := by
    ext q; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hqP => ?_
    have hRestrSpec : ∀ q',
        ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
         (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ↔
        q' = restrict q α := fun q' =>
      ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z =>
        ⟨fun hz => let ⟨hzq, γ, hγα, η, _, hzeq⟩ := h1 z hz
          mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩,
         fun hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          h2 _ hzq ⟨γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩⟩,
       fun h => h ▸ ⟨fun z hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          ⟨hzq, γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩,
        fun z hzq ⟨γ, hγα, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩⟩⟩
    constructor
    · intro h
      have hrP₂ := (hDomIff _).mp (restrict_mem_fsDomain hα1M hαM hαSubα1 hqP)
      refine ⟨restrict q α, hrP₂.1, hrP₂.2, (hRestrSpec _).mpr rfl, ?_⟩
      rcases h with ⟨hαq, hInA⟩ | h2
      · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαq
        exact Or.inl ⟨apply q α,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 hαζ)).2, hαζ, hInA⟩
      · exact Or.inr h2
    · rintro ⟨q', _, _, hR, ⟨ζ, _, hαζ, hInA⟩ | h2⟩
      · rw [(hRestrSpec q').mp hR] at hInA
        have hApp := apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαζ
        exact Or.inl ⟨mem_dom.mpr ⟨ζ, hαζ⟩, hApp.symm ▸ hInA⟩
      · rw [(hRestrSpec q').mp hR] at h2; exact Or.inr h2
  change ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier
  rw [hEqUD]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    refine exists_congr fun q' => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => or_congr
        (exists_congr fun ζ => and_congr_right fun hζ => and_congr_right fun _ =>
          (hInAIff q' ζ hζ).symm)
        (exists_congr fun ξ => and_congr_right fun hξ => forall_congr' fun r => by
          rw [hDomIff, and_imp]
          exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            not_congr (and_congr (hMemIff r η ξ hη hξ).symm (hInAIff r η hη).symm))) Pα1.P_mem

/-- At any good stage `α ∈ ω₂^M`, the stage-`α` generic filter `H ∈ M[G]` meets every dense
subset `D ∈ M[G_α]` of `fsStagePoset`. -/
private theorem b3_fsIter_stage_generic_filter (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    ∃ H ∈ (M.extend P₂ hG).carrier, H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ D ∈ (M.extend Pα (fsIter_generic_restrict hBookM hBookFunc hω2Ins
          (ZFSet.mem_insert_of_mem _ hα2)
          (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG)).carrier,
        (∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα) →
        ∃ ξ ∈ H, ξ ∈ D) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ aleph2In M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α.rank < (aleph2In M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
        isOrdinal_aleph2In.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_aleph2In.toZFSet_rank_eq, ← (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hGα1 : IsGeneric Pα1 Gα1 := fsIter_generic_restrict hBookM hBookFunc hω2Ins hα1Ins hα1Sub hG
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  obtain ⟨hHM, hHSub, h0H, hUp, hDir, hRestrGα⟩ :=
    b3_fsIter_stage_filter_basic M hBookM hBookFunc hα2 hGood hG
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  refine ⟨H, hHM, hHSub, h0H, hUp, hDir, fun D hDM hDDense => ?_⟩
  obtain ⟨τ, hτM, hτName, hDeq⟩ := hDM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := Pα))).mp hgFuns
  have hgCnt : g ∈ fsCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn P₂.P_mem).mpr
      ⟨hSM, fun t ht => fsDomain_mono hαM hω2M hαSub (hSA.1 ht), hCCCα S hSM hSA⟩⟩
  have hDeval : ∀ ξ ∈ aleph1In M.carrier,
      ξ ∈ D ↔ ξ ∈ fsEvalSet M.carrier g (genericSet Pα Gα) := by
    intro ξ hξ; rw [mem_fsEvalSet, ← hDeq]
    exact ⟨fun h => let ⟨t, htg, htG⟩ := (hgIff ξ hξ Gα hGα).mp h
        ⟨hξ, t, htg, (mem_genericSet hGα.toIsFilter.subset).mpr htG⟩,
      fun ⟨_, t, htg, htG⟩ => (hgIff ξ hξ Gα hGα).mpr
        ⟨t, htg, (mem_genericSet hGα.toIsFilter.subset).mp htG⟩⟩
  let UD := ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
  have hUDM : UD ∈ M.carrier := b3_fsIter_stage_ud_mem M hBookM hBookFunc hα2 hαIns2 hgCnt
  have hUDDense : Pα1.IsDense UD := by
    classical
    intro w hw
    let ξ := if α ∈ dom w then apply w α else ∅
    have hξ1 : ξ ∈ aleph1In M.carrier := by
      dsimp only [ξ]; split_ifs with h
      · exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hw).2.1
          (pair_apply_mem ((mem_fsDomain hα1M).mp hw).2.2.1 h))).2
      · exact h01
    by_cases hHit : ∃ r ∈ Pα.P, Pα.Le r (restrict w α) ∧ ∃ η ∈ aleph1In M.carrier,
        FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η
    · obtain ⟨r, hrPα, hrw, η, hη1, hMem, hInA⟩ := hHit
      let q := insert (ZFSet.pair α η) r
      obtain ⟨hrM, hrSub, hrFn, hrFin⟩ := (mem_fsDomain hαM).mp hrPα
      have hqP : q ∈ Pα1.P := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) hrM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (hrSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, η, h⟩) (hrFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1r <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2r
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h2r)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h1r)).1).elim
            · exact hrFn.2 γ ζ₁ ζ₂ h1r h2r⟩, ?_⟩
        have hdom : dom q = insert α (dom r) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem hrM) hrFin
      have hRestrQ : restrict q α = r := by
        ext z; constructor
        · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
          rcases ZFSet.mem_insert_iff.mp hzq with hEq | hzr
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl γ hγα).elim
          · exact hzr
        · intro hzr; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hzr)
          exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzr, γ, hγα, ζ, rfl⟩
      have hAppQ : apply q α = η :=
        apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 (ZFSet.mem_insert _ _)
      have hqw : Pα1.Le q w := by
        change ZFSet.pair q w ∈ fsIterLe M.carrier book (insert α α)
        rw [mem_fsIterLe_iff hα1Sub hα1M]
        have hrw' := (mem_fsIterLe_iff hαSub hαM).mp hrw
        have hwFn := ((mem_fsDomain hα1M).mp hw).2.2.1
        have hqFn := ((mem_fsDomain hα1M).mp hqP).2.2.1
        refine ⟨hqP, hw, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · exact mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩
          · obtain ⟨ζ, hγζ⟩ := mem_dom.mp
              (hrw'.2.2.1 (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩))
            exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ hγζ⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · rw [hRestrQ, hAppQ]
            have hξEq : ξ = apply w γ := by dsimp only [ξ]; split_ifs; rfl
            exact hξEq ▸ hMem
          · have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_aleph2In.mem hα2).isTransitive _ hγα hδ
            have hγrw : γ ∈ dom (restrict w α) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩
            have hγr : γ ∈ dom r := hrw'.2.2.1 hγrw
            have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγr
              mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
            rw [← restrict_restrict_of_subset hγSubα, hRestrQ,
              ← apply_restrict hqFn hγq hγα, hRestrQ, ← apply_restrict hwFn hγ hγα]
            exact hrw'.2.2.2 γ hγrw hG'
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩,
        by rw [hRestrQ, hAppQ]; exact hInA⟩⟩, hqw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr ⟨ξ, hξ1, fun r hr hrw η hη ⟨h1, h2⟩ =>
        hHit ⟨r, hr, hrw, η, hη, h1, h2⟩⟩⟩, Pα1.le_refl w hw⟩
  obtain ⟨q, hqGα1, hqUD⟩ := hGα1.meets_dense UD hUDM hUDDense
  rcases (ZFSet.mem_sep.mp hqUD).2 with ⟨hαq, hInA⟩ | ⟨ξ, hξ1, hFail⟩
  · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqGα1.2).2.2.1 hαq
    have hζ1 : apply q α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqGα1.2).2.1 hαζ)).2
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    exact ⟨apply q α, (hMemH _).mpr ⟨hζ1, q, hqGα1.1, hαζ⟩,
      (hDeval (apply q α) hζ1).mpr
        ((fsInA_iff_forall_generic M hBookM hBookFunc hαIns hgCnt hqrGα.2 hζ1).mp
          hInA Gα hGα hqrGα)⟩
  · obtain ⟨η, hηD, hη1, hηξ⟩ := hDDense ξ hξ1
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp hηξ
    obtain ⟨_, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp ((hDeval η hη1).mp hηD)
    have ht₁Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₁G
    have ht₂Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₂G
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    obtain ⟨u, huGα, huq, hut₁⟩ := hGα.toIsFilter.directed hqrGα ht₁Gα
    obtain ⟨r, hrGα, hru, hrt₂⟩ := hGα.toIsFilter.directed huGα ht₂Gα
    have hrPα := hGα.toIsFilter.subset hrGα
    exact (hFail r hrPα (Pα.le_trans hru huq) η hη1
      ⟨fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₁, ht₁F, hGα.toIsFilter.subset ht₁Gα,
        Pα.le_trans hwr (Pα.le_trans hru hut₁)⟩,
       fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₂, ht₂g, hGα.toIsFilter.subset ht₂Gα,
        Pα.le_trans hwr hrt₂⟩⟩).elim

/-- Helper for `b3_transfer_sigmaCentred_poset`: surjection `πs : ω₁ → poset.P` with `πs(∅) = one`.
-/
private theorem b3_transfer_sc_surj {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hQInj : HasInjectionIn M poset.P (aleph1In M)) :
    ∃ πs ∈ M, ZFSet.IsFunc (aleph1In M) poset.P πs ∧
      apply πs ∅ = poset.one ∧ ∀ p ∈ poset.P, ∃ ξ ∈ aleph1In M, apply πs ξ = p := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨iQ, hiQM, hiQInj⟩ := hQInj
  obtain ⟨ξ₁, hξ₁iQ, _⟩ := hiQInj.1.2 poset.one poset.one_mem_P
  have hξ₁1 : ξ₁ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hiQInj.1.1 hξ₁iQ)).2
  let πs := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ p ∈ poset.P, z = ZFSet.pair ξ p ∧
      ((ξ = ∅ ∧ p = poset.one) ∨
       (ξ = ξ₁ ∧ ξ₁ ≠ ∅ ∧ ((∃ q ∈ poset.P, ZFSet.pair q ∅ ∈ iQ ∧ p = q) ∨
                           (¬ (∃ q ∈ poset.P, ZFSet.pair q ∅ ∈ iQ) ∧ p = poset.one))) ∨
       (ξ ≠ ∅ ∧ ξ ≠ ξ₁ ∧ ((∃ q ∈ poset.P, ZFSet.pair q ξ ∈ iQ ∧ p = q) ∨
                          (¬ (∃ q ∈ poset.P, ZFSet.pair q ξ ∈ iQ) ∧ p = poset.one)))))
    (ZFSet.prod (aleph1In M) poset.P)
  have hπsM : πs ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair ξ p ∧
          ((ξ = ρ 3 ∧ p = ρ 4) ∨
           (ξ = ρ 6 ∧ ρ 6 ≠ ρ 3 ∧ (ZFSet.pair p (ρ 3) ∈ ρ 5 ∨
              (¬ (∃ q ∈ ρ 2, ZFSet.pair q (ρ 3) ∈ ρ 5) ∧ p = ρ 4))) ∨
           (ξ ≠ ρ 3 ∧ ξ ≠ ρ 6 ∧ (ZFSet.pair p ξ ∈ ρ 5 ∨
              (¬ (∃ q ∈ ρ 2, ZFSet.pair q ξ ∈ ρ 5) ∧ p = ρ 4))))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.eq 1 5).and (PureDelta0.eq 0 6)).or
         (((PureDelta0.eq 1 8).and ((PureDelta0.eq 8 5).not.and
            ((PureDelta0.pair_mem 0 5 7).or
             ((PureDelta0.bex 4 (PureDelta0.pair_mem 0 6 8)).not.and (PureDelta0.eq 0 6))))).or
          ((PureDelta0.eq 1 5).not.and ((PureDelta0.eq 1 8).not.and
            ((PureDelta0.pair_mem 0 1 7).or
             ((PureDelta0.bex 4 (PureDelta0.pair_mem 0 2 8)).not.and (PureDelta0.eq 0 6)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, ∅, poset.one, iQ, ξ₁] (fun z hz =>
      by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact h1M
      · exact poset.P_mem
      · exact TransitiveModel.empty_mem M
      · exact poset.one_mem
      · exact hiQM
      · exact TransitiveModel.trans h1M hξ₁1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun p =>
        and_congr_right fun hp => and_congr_right fun _ => or_congr_right (or_congr
          (and_congr_right fun _ => and_congr_right fun _ => or_congr_left
            ⟨fun h => ⟨p, hp, h, rfl⟩, fun ⟨q, _, hq, hpq⟩ => hpq ▸ hq⟩)
          (and_congr_right fun _ => and_congr_right fun _ => or_congr_left
            ⟨fun h => ⟨p, hp, h, rfl⟩, fun ⟨q, _, hq, hpq⟩ => hpq ▸ hq⟩)))
      (TransitiveModel.prod_mem h1M poset.P_mem)
  have hπsFunc : ZFSet.IsFunc (aleph1In M) poset.P πs := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ1 => ?_⟩
    by_cases h0 : ξ = ∅
    · refine ⟨poset.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, poset.one_mem_P⟩,
        ξ, hξ1, poset.one, poset.one_mem_P, rfl, Or.inl ⟨h0, rfl⟩⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases hC with ⟨_, rfl⟩ | ⟨h1, h2, _⟩ | ⟨h1, _⟩
      · rfl
      · exact (h2 (h1.symm.trans h0)).elim
      · exact (h1 h0).elim
    · by_cases h1 : ξ = ξ₁
      · by_cases hEx : ∃ q ∈ poset.P, ZFSet.pair q ∅ ∈ iQ
        · obtain ⟨q, hqP, hq0⟩ := hEx
          refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hqP⟩, ξ, hξ1, q, hqP, rfl,
            Or.inr (Or.inl ⟨h1, h1 ▸ h0, Or.inl ⟨q, hqP, hq0, rfl⟩⟩)⟩, fun p' hp' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases hC with ⟨h0', _⟩ | ⟨_, _, ⟨q', hq'P, hq'0, rfl⟩ | ⟨hNo, _⟩⟩ | ⟨_, hne, _⟩
          · exact (h0 h0').elim
          · exact hiQInj.2 p' hq'P q hqP ∅ h01 hq'0 hq0
          · exact (hNo ⟨q, hqP, hq0⟩).elim
          · exact (hne h1).elim
        · refine ⟨poset.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, poset.one_mem_P⟩,
            ξ, hξ1, poset.one, poset.one_mem_P, rfl, Or.inr (Or.inl ⟨h1, h1 ▸ h0, Or.inr ⟨hEx,
              rfl⟩⟩)⟩,
            fun p' hp' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases hC with ⟨h0', _⟩ | ⟨_, _, ⟨q', hq'P, hq'0, _⟩ | ⟨_, rfl⟩⟩ | ⟨_, hne, _⟩
          · exact (h0 h0').elim
          · exact (hEx ⟨q', hq'P, hq'0⟩).elim
          · rfl
          · exact (hne h1).elim
      · by_cases hEx : ∃ q ∈ poset.P, ZFSet.pair q ξ ∈ iQ
        · obtain ⟨q, hqP, hqξ⟩ := hEx
          refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hqP⟩, ξ, hξ1, q, hqP, rfl,
            Or.inr (Or.inr ⟨h0, h1, Or.inl ⟨q, hqP, hqξ, rfl⟩⟩)⟩, fun p' hp' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases hC with ⟨h0', _⟩ | ⟨h1', _⟩ | ⟨_, _, ⟨q', hq'P, hq'ξ, rfl⟩ | ⟨hNo, _⟩⟩
          · exact (h0 h0').elim
          · exact (h1 h1').elim
          · exact hiQInj.2 p' hq'P q hqP ξ hξ1 hq'ξ hqξ
          · exact (hNo ⟨q, hqP, hqξ⟩).elim
        · refine ⟨poset.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, poset.one_mem_P⟩,
            ξ, hξ1, poset.one, poset.one_mem_P, rfl, Or.inr (Or.inr ⟨h0, h1, Or.inr ⟨hEx, rfl⟩⟩)⟩,
            fun p' hp' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases hC with ⟨h0', _⟩ | ⟨h1', _⟩ | ⟨_, _, ⟨q', hq'P, hq'ξ, _⟩ | ⟨_, rfl⟩⟩
          · exact (h0 h0').elim
          · exact (h1 h1').elim
          · exact (hEx ⟨q', hq'P, hq'ξ⟩).elim
          · rfl
  have hπs0 : apply πs ∅ = poset.one := apply_eq_of_mem (isFunction_of_isFunc hπsFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, poset.one_mem_P⟩,
      ∅, h01, poset.one, poset.one_mem_P, rfl, Or.inl ⟨rfl, rfl⟩⟩)
  have hπsSurj : ∀ p ∈ poset.P, ∃ ξ ∈ aleph1In M, apply πs ξ = p := by
    intro p hpP
    by_cases hp1 : p = poset.one
    · exact ⟨∅, h01, hp1 ▸ hπs0⟩
    · obtain ⟨ξ, hpξ, _⟩ := hiQInj.1.2 p hpP
      have hξ1 := (ZFSet.pair_mem_prod.mp (hiQInj.1.1 hpξ)).2
      by_cases hξ0 : ξ = ∅
      · have hξ₁Ne : ξ₁ ≠ ∅ := fun h => hp1 (hiQInj.2 p hpP poset.one poset.one_mem_P ∅ h01
          (hξ0 ▸ hpξ) (h ▸ hξ₁iQ))
        exact ⟨ξ₁, hξ₁1, apply_eq_of_mem (isFunction_of_isFunc hπsFunc)
          (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₁1, hpP⟩, ξ₁, hξ₁1, p, hpP, rfl,
            Or.inr (Or.inl ⟨rfl, hξ₁Ne, Or.inl ⟨p, hpP, hξ0 ▸ hpξ, rfl⟩⟩)⟩)⟩
      · have hξNe1 : ξ ≠ ξ₁ := fun h => hp1 (hiQInj.2 p hpP poset.one poset.one_mem_P ξ₁ hξ₁1
          (h ▸ hpξ) hξ₁iQ)
        exact ⟨ξ, hξ1, apply_eq_of_mem (isFunction_of_isFunc hπsFunc)
          (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hpP⟩, ξ, hξ1, p, hpP, rfl,
            Or.inr (Or.inr ⟨hξ0, hξNe1, Or.inl ⟨p, hpP, hpξ, rfl⟩⟩)⟩)⟩
  exact ⟨πs, hπsM, hπsFunc, hπs0, hπsSurj⟩

/-- Helper for `b3_transfer_sigmaCentred_poset`: pull back `poset.le` along `πs`. -/
private theorem b3_transfer_sc_pullback_le {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {πs : ZFSet.{u}} (hπsM : πs ∈ M)
    (hπsFunc : ZFSet.IsFunc (aleph1In M) poset.P πs) :
    ∃ le ∈ M, le ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ZFSet.pair ξ η ∈ le ↔ poset.Le (apply πs ξ) (apply πs η) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let le := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, z = ZFSet.pair ξ η ∧
      ∃ p ∈ poset.P, ∃ q ∈ poset.P, ZFSet.pair ξ p ∈ πs ∧ ZFSet.pair η q ∈ πs ∧
        ZFSet.pair p q ∈ poset.le) (ZFSet.prod (aleph1In M) (aleph1In M))
  have hleM : le ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ρ 0 = ZFSet.pair ξ η ∧
          ∃ p ∈ ρ 2, ∃ q ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair η q ∈ ρ 3 ∧
            ZFSet.pair p q ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
          ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 0 8)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, πs, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact h1M
      · exact poset.P_mem
      · exact hπsM
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M h1M)
  have hleIff : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ZFSet.pair ξ η ∈ le ↔ poset.Le (apply πs ξ) (apply πs η) := by
    intro ξ hξ1 η hη1
    simp only [le, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hp, p, _, q, _, hξp, hηq, hpq⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [apply_eq_of_mem (isFunction_of_isFunc hπsFunc) hξp,
        apply_eq_of_mem (isFunction_of_isFunc hπsFunc) hηq]
      exact hpq
    · intro hLe
      have hξp :=
        pair_apply_mem (isFunction_of_isFunc hπsFunc) ((dom_eq_of_isFunc hπsFunc).symm ▸ hξ1)
      have hηq :=
        pair_apply_mem (isFunction_of_isFunc hπsFunc) ((dom_eq_of_isFunc hπsFunc).symm ▸ hη1)
      exact ⟨⟨hξ1, hη1⟩, ξ, hξ1, η, hη1, rfl, apply πs ξ,
        (ZFSet.pair_mem_prod.mp (hπsFunc.1 hξp)).2,
        apply πs η, (ZFSet.pair_mem_prod.mp (hπsFunc.1 hηq)).2, hξp, hηq, hLe⟩
  exact ⟨le, hleM, ZFSet.sep_subset, hleIff⟩

/-- Transfer any `σ`-centred forcing poset `poset` of size `≤ ℵ₁` and nonempty family `𝒟` of
`≤ ℵ₁`-many dense sets to `(ω₁^M, le, ∅)` with surjection `π : ω₁^M → poset.P`, relation
`E ⊆ ω₁^M × ω₁^M` coding `𝒟`, and `σ`-centred colouring `c ⊆ ω₁^M × ω₁^M`. -/
private theorem b3_transfer_sigmaCentred_poset {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hSC : IsSigmaCentredIn M poset)
    (hQInj : HasInjectionIn M poset.P (aleph1In M))
    {𝒟 D₀ : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M) (hD₀ : D₀ ∈ 𝒟)
    (h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ le π E c : ZFSet.{u},
      le ∈ M ∧ le ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ξ ∈ le) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ∅ ∈ le) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ le → ZFSet.pair η ζ ∈ le → ZFSet.pair ξ ζ ∈ le) ∧
      c ∈ M ∧ c ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ ξ ∈ aleph1In M, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ c) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M (aleph1In M),
        (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) → ∃ ζ ∈ aleph1In M, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ le) ∧
      π ∈ M ∧ ZFSet.IsFunc (aleph1In M) poset.P π ∧ apply π ∅ = poset.one ∧
      (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η)) ∧
      E ∈ M ∧ E ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M,
        ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ le) ∧
      (∀ D ∈ 𝒟, ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  -- Build surjection `π : ω₁ → poset.P` with `π(∅) = poset.one`!
  obtain ⟨πs, hπsM, hπsFunc, hπs0, hπsSurj⟩ := b3_transfer_sc_surj poset hQInj
  obtain ⟨le, hleM, hleSub, hleIff⟩ := b3_transfer_sc_pullback_le poset hπsM hπsFunc
  -- Pull back `σ`-centredness of `poset` to a colouring `c ⊆ ω₁ × ω₁`!
  obtain ⟨𝒞, h𝒞M, ⟨e𝒞, he𝒞M, he𝒞Inj⟩, hCentred, hCov⟩ := hSC
  let c := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ n ∈ ZFSet.omega, z = ZFSet.pair ξ n ∧
      ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ πs ∧ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e𝒞 ∧ p ∈ C)
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hcM : c ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair ξ n ∧
          ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧ ∃ C ∈ ρ 5, ZFSet.pair C n ∈ ρ 6 ∧ p ∈ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 2 10).and (PureDelta0.mem 1 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega, poset.P, πs, 𝒞,
      e𝒞] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact h1M
      · exact hW
      · exact poset.P_mem
      · exact hπsM
      · exact h𝒞M
      · exact he𝒞M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M h1M)
  -- Pull back `𝒟` to `E ⊆ ω₁ × ω₁` using `i𝒟 : 𝒟 ↪ ω₁`!
  obtain ⟨i𝒟, hi𝒟M, hi𝒟Inj⟩ := h𝒟Inj
  let E := ZFSet.sep (fun z => ∃ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ ∧
      ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ πs ∧
        ((∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i𝒟 ∧ p ∈ D) ∨
         (¬ (∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i𝒟) ∧ p ∈ D₀)))
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ ξ ∈ ρ 1, ρ 0 = ZFSet.pair γ ξ ∧
          ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧
            ((∃ D ∈ ρ 4, ZFSet.pair D γ ∈ ρ 5 ∧ p ∈ D) ∨
             (¬ (∃ D ∈ ρ 4, ZFSet.pair D γ ∈ ρ 5) ∧ p ∈ ρ 6))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and
          ((PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and (PureDelta0.mem 1 0))).or
           ((PureDelta0.bex 7 (PureDelta0.pair_mem 0 3 9)).not.and (PureDelta0.mem 0 9)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, πs, 𝒟, i𝒟, D₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact h1M
      · exact poset.P_mem
      · exact hπsM
      · exact h𝒟M
      · exact hi𝒟M
      · exact TransitiveModel.trans h𝒟M hD₀)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M h1M)
  refine ⟨le, πs, E, c, hleM, hleSub,
    fun ξ hξ => (hleIff ξ hξ ξ hξ).mpr (poset.le_refl _ (apply_mem_codomain hπsFunc hξ)),
    fun ξ hξ =>
      (hleIff ξ hξ ∅ h01).mpr (hπs0.symm ▸ poset.le_one _ (apply_mem_codomain hπsFunc hξ)),
    fun ξ η ζ h1 h2 => by
      have hξ := (ZFSet.pair_mem_prod.mp (hleSub h1)).1
      have hη := (ZFSet.pair_mem_prod.mp (hleSub h1)).2
      have hζ := (ZFSet.pair_mem_prod.mp (hleSub h2)).2
      exact (hleIff ξ hξ ζ hζ).mpr (poset.le_trans ((hleIff ξ hξ η hη).mp h1)
        ((hleIff η hη ζ hζ).mp h2)),
    hcM, ZFSet.sep_subset, ?_, ?_, hπsM, hπsFunc, hπs0, hleIff, hEM, ZFSet.sep_subset, ?_, ?_⟩
  · -- Covering of `c`
    intro ξ hξ1
    have hpP := apply_mem_codomain hπsFunc hξ1
    obtain ⟨C, hC𝒞, hpC⟩ := hCov _ hpP
    obtain ⟨n, hCn, _⟩ := he𝒞Inj.1.2 C hC𝒞
    have hnW := (ZFSet.pair_mem_prod.mp (he𝒞Inj.1.1 hCn)).2
    exact ⟨n, hnW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, omega_subset_aleph1In hnW⟩,
      ξ, hξ1, n, hnW, rfl, apply πs ξ, hpP,
      pair_apply_mem (isFunction_of_isFunc hπsFunc) ((dom_eq_of_isFunc hπsFunc).symm ▸ hξ1),
      C, hC𝒞, hCn, hpC⟩⟩
  · -- Centredness of `c`
    intro n hnW A hAGround hAIn
    obtain ⟨hAM, hASub, hAFin⟩ := (mem_b3FinSubsetsIn h1M).mp hAGround
    by_cases hEmpty : A = ∅
    · exact ⟨∅, h01, fun ξ hξ => (ZFSet.notMem_empty _ (hEmpty ▸ hξ)).elim⟩
    · obtain ⟨ξ₀, hξ₀A⟩ : ∃ ξ₀, ξ₀ ∈ A := by
        by_contra hNo; push Not at hNo
        exact hEmpty (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim, fun h =>
          (ZFSet.notMem_empty _ h).elim⟩)
      obtain ⟨_, _, _, _, _, hp0, _, _, _, C, hC𝒞, hCn, _⟩ := ZFSet.mem_sep.mp (hAIn ξ₀ hξ₀A)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp0
      let img := ran (restrict πs A)
      have hImgM : img ∈ M := ran_mem (restrict_mem hπsM hAM)
      have hImgC : img ⊆ C := fun p hp => by
        obtain ⟨ξ, hξp⟩ := mem_ran.mp hp
        obtain ⟨hξpπ, ξ', hξ'A, p', hE⟩ := mem_restrict.mp hξp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
        obtain ⟨_, _, _, _, _, hp', p'', _, hξp'', C', hC'𝒞, hC'n,
          hp''C'⟩ := ZFSet.mem_sep.mp (hAIn ξ hξ'A)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        have hpEq : p = p'' := (isFunction_of_isFunc hπsFunc).2 ξ p p'' hξpπ hξp''
        exact hpEq ▸ he𝒞Inj.2 C' hC'𝒞 C hC𝒞 n hnW hC'n hCn ▸ hp''C'
      have hImgFin : IsFiniteIn M img := by
        obtain ⟨k, f, hfM, hfBij⟩ := hAFin
        have hSurj : HasSurjectionIn M A img := ⟨restrict πs A, restrict_mem hπsM hAM,
          ⟨fun z hz => by
            obtain ⟨hzπ, ξ, hξA, p, rfl⟩ := mem_restrict.mp hz
            exact ZFSet.pair_mem_prod.mpr ⟨hξA, mem_ran.mpr ⟨ξ, hz⟩⟩,
           fun ξ hξA => let ⟨p, hξp, hu⟩ := hπsFunc.2 ξ (hASub hξA)
            ⟨p, mem_restrict.mpr ⟨hξp, ξ, hξA, p, rfl⟩, fun p' hp' =>
              hu p' (mem_restrict.mp hp').1⟩⟩,
          fun p hp => let ⟨ξ, hξp⟩ := mem_ran.mp hp
            ⟨ξ, (ZFSet.pair_mem_prod.mp (mem_restrict.mp hξp |> fun ⟨_, ξ', hξ'A, _, hE⟩ =>
              ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_inj.mp hE).1 ▸ hξ'A, hp⟩)).1, hξp⟩⟩
        have hInj : HasInjectionIn M img (zfNat k) :=
          hasInjectionIn_trans hImgM hAM (TransitiveModel.trans hW (zfNat_mem_omega k))
            (hasInjectionIn_of_hasSurjectionIn hImgM hAM hSurj)
            (let ⟨g, hgM, hgI,
              _⟩ := hasBijectionIn_symm (TransitiveModel.trans hW (zfNat_mem_omega k))
              hAM ⟨f, hfM, hfBij⟩; ⟨g, hgM, hgI⟩)
        exact isFiniteIn_of_hasInjectionIn_zfNat hImgM hInj
      obtain ⟨w, hwP, hwLe⟩ := (hCentred C hC𝒞).2 img hImgM hImgC hImgFin
      obtain ⟨ζ, hζ1, hζw⟩ := hπsSurj w hwP
      refine ⟨ζ, hζ1, fun ξ hξA =>
        (hleIff ζ hζ1 ξ (hASub hξA)).mpr (hζw.symm ▸ hwLe (apply πs ξ) ?_)⟩
      exact mem_ran.mpr ⟨ξ, mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hπsFunc)
        ((dom_eq_of_isFunc hπsFunc).symm ▸ hASub hξA), ξ, hξA, apply πs ξ, rfl⟩⟩
  · -- Density of `E`
    intro γ hγ1 ξ hξ1
    have hpP := apply_mem_codomain hπsFunc hξ1
    by_cases hEx : ∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i𝒟
    · obtain ⟨D, hD𝒟, hDγ⟩ := hEx
      obtain ⟨q, hqD, hqp⟩ := h𝒟Dense D hD𝒟 (apply πs ξ) hpP
      have hqP : q ∈ poset.P := (ZFSet.pair_mem_prod.mp (poset.le_subset hqp)).1
      obtain ⟨η, hη1, hηq⟩ := hπsSurj q hqP
      refine ⟨η, hη1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ1, hη1⟩, γ, hγ1, η, hη1, rfl,
        q, hqP, hηq ▸ pair_apply_mem (isFunction_of_isFunc hπsFunc)
          ((dom_eq_of_isFunc hπsFunc).symm ▸ hη1),
        Or.inl ⟨D, hD𝒟, hDγ, hqD⟩⟩, (hleIff η hη1 ξ hξ1).mpr (hηq.symm ▸ hqp)⟩
    · obtain ⟨q, hqD₀, hqp⟩ := h𝒟Dense D₀ hD₀ (apply πs ξ) hpP
      have hqP : q ∈ poset.P := (ZFSet.pair_mem_prod.mp (poset.le_subset hqp)).1
      obtain ⟨η, hη1, hηq⟩ := hπsSurj q hqP
      refine ⟨η, hη1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ1, hη1⟩, γ, hγ1, η, hη1, rfl,
        q, hqP, hηq ▸ pair_apply_mem (isFunction_of_isFunc hπsFunc)
          ((dom_eq_of_isFunc hπsFunc).symm ▸ hη1),
        Or.inr ⟨hEx, hqD₀⟩⟩, (hleIff η hη1 ξ hξ1).mpr (hηq.symm ▸ hqp)⟩
  · -- Coverage of `𝒟` by `E`
    intro D hD𝒟
    obtain ⟨γ, hDγ, _⟩ := hi𝒟Inj.1.2 D hD𝒟
    have hγ1 := (ZFSet.pair_mem_prod.mp (hi𝒟Inj.1.1 hDγ)).2
    refine ⟨γ, hγ1, fun ξ hξ1 hγξ => ?_⟩
    obtain ⟨_, _, _, _, _, hp, p, _, hξp, ⟨D', hD'𝒟, hD'γ, hpD'⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hγξ
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [apply_eq_of_mem (isFunction_of_isFunc hπsFunc) hξp]
      exact hi𝒟Inj.2 D' hD'𝒟 D hD𝒟 γ hγ1 hD'γ hDγ ▸ hpD'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (hNo ⟨D, hD𝒟, hDγ⟩).elim

/-- Helper for `b3_fsIter_conditioned_sigmaCentred`: form `F'(z) = F_le(z) ∪ Anot`. -/
private theorem b3_fsIter_cond_sc_fprime {M : Set ZFSet.{u}} [TransitiveModel M]
    {book F_le α₃ Anot : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hFN : F_le ∈ fsNicePreorders M) (hα₃2 : α₃ ∈ aleph2In M)
    (hAnotM : Anot ∈ M) (hAnotCnt : IsCountableIn M Anot)
    (hAnotSubP : Anot ⊆ (fsIterPoset M book hBookM hBookFunc α₃
      (ZFSet.mem_insert_of_mem _ hα₃2)).P) :
    ∃ F' ∈ fsNicePreorders M,
      ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M), apply F' z = apply F_le z ∪ Anot := by
  let hω2Ins : aleph2In M ∈ insert (aleph2In M) (aleph2In M) := ZFSet.mem_insert _ _
  let h3Ins : α₃ ∈ insert (aleph2In M) (aleph2In M) := ZFSet.mem_insert_of_mem _ hα₃2
  let P₂ := fsIterPoset M book hBookM hBookFunc (aleph2In M) hω2Ins
  let P₃ := fsIterPoset M book hBookM hBookFunc α₃ h3Ins
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hα₃M : α₃ ∈ M := TransitiveModel.trans h2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα₃2
  have hFM : F_le ∈ M := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem P₂.P_mem)).mp hFN).2
  let F' := ZFSet.sep (fun pr => ∃ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      ∃ T ∈ cntSubsetsIn M P₂.P, pr = ZFSet.pair z T ∧
      ∃ S ∈ ran F_le, ZFSet.pair z S ∈ F_le ∧
        (∀ t ∈ T, t ∈ S ∨ t ∈ Anot) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ Anot, t ∈ T))
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M))
      (cntSubsetsIn M P₂.P))
  have hF'M : F' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair z T ∧
          ∃ S ∈ ran (ρ 3), ZFSet.pair z S ∈ ρ 3 ∧
            (∀ t ∈ T, t ∈ S ∨ t ∈ ρ 4) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ ρ 4, t ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).or (PureDelta0.mem 0 8))).and
           ((PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
            (PureDelta0.ball 7 (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod (aleph1In M) (aleph1In M), cntSubsetsIn M P₂.P, F_le, Anot]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.prod_mem h1M h1M
        · exact cntSubsetsIn_mem P₂.P_mem
        · exact hFM
        · exact hAnotM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) (cntSubsetsIn_mem P₂.P_mem))
  have hF'Func : ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M))
      (cntSubsetsIn M P₂.P) F' := by
    refine ⟨ZFSet.sep_subset, fun z hz => ?_⟩
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn P₂.P_mem).mp
      (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M P₂.P :=
      (mem_cntSubsetsIn P₂.P_mem).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht =>
        (ZFSet.mem_union.mp ht).elim (fun h => hSSub h)
          (fun h => fsDomain_mono hα₃M h2M hα₃Sub (hAnotSubP h)),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    refine ⟨apply F_le z ∪ Anot, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩, z, hz,
      _, hTCnt, rfl, apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp, fun t ht => ZFSet.mem_union.mp ht,
      fun t ht => ZFSet.mem_union.mpr (Or.inl ht), fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩,
      fun T' hT' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, S', _, hFS', h1, h2, h3⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hSEq : S' = apply F_le z := (isFunction_of_isFunc hFFunc).2 z S' _ hFS' hFapp
    subst hSEq
    exact ZFSet.ext fun t => ⟨fun ht => ZFSet.mem_union.mpr (h1 t ht),
      fun ht => (ZFSet.mem_union.mp ht).elim (h2 t) (h3 t)⟩
  have hF'N : F' ∈ fsNicePreorders M :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem P₂.P_mem)).mpr ⟨hF'M, hF'Func⟩
  have hF'App : ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      apply F' z = apply F_le z ∪ Anot := fun z hz => by
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn P₂.P_mem).mp
      (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M P₂.P :=
      (mem_cntSubsetsIn P₂.P_mem).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht =>
        (ZFSet.mem_union.mp ht).elim (fun h => hSSub h)
          (fun h => fsDomain_mono hα₃M h2M hα₃Sub (hAnotSubP h)),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hF'Func)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩, z, hz, _, hTCnt, rfl,
        apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp, fun t ht => ZFSet.mem_union.mp ht,
        fun t ht => ZFSet.mem_union.mpr (Or.inl ht), fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩)
  exact ⟨F', hF'N, hF'App⟩

/-- Helper for `b3_fsIter_conditioned_sigmaCentred`: `fsStagePoset` for `F'` is `σ`-centred in every
`M[K]`. -/
private theorem b3_fsIter_cond_sc_all (M : CTM.{u}) {book F_le h_c α₂ α₃ p₁ F' α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hhN : h_c ∈ fsNicePreorders M.carrier)
    (hα₂2 : α₂ ∈ aleph2In M.carrier) (hα₃2 : α₃ ∈ aleph2In M.carrier) (h23 : α₂ ⊆ α₃)
    (hSuppF : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply F_le z, t ∈ fsDomain M.carrier α₂)
    (hSuppH : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply h_c z, t ∈ fsDomain M.carrier α₂)
    (hp₁ : p₁ ∈ fsDomain M.carrier α₃)
    (hp₁Forces : ∀ (H : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) H → p₁ ∈ H →
      let RH := fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      let cH := fsEvalRel M.carrier h_c (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ cH) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
        (∀ ξ ∈ A, ZFSet.pair ξ n ∈ cH) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ RH))
    (hF'N : F' ∈ fsNicePreorders M.carrier)
    (hα2 : α ∈ aleph2In M.carrier) (h3α : α₃ ⊆ α)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F')
    (hDich : ∀ (K : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K →
      (p₁ ∈ K → fsEvalRel M.carrier F'
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
        fsEvalRel M.carrier F_le
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K)) ∧
      (p₁ ∉ K → fsEvalRel M.carrier F'
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
        ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))) :
    ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K),
      @IsSigmaCentredIn (M.extend _ hK).carrier (M.extend _ hK).model
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hα2) hF'N hPre hK) := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hα₂M : α₂ ∈ M.carrier := TransitiveModel.trans h2M hα₂2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans h2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα₃2
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  intro K hK
  let MK := (M.extend Pα hK).carrier
  have : TransitiveModel MK := (M.extend Pα hK).model
  have : TransitiveModel (genericExtension M.carrier Pα.P K) := (M.extend Pα hK).model
  have hSubK := subset_genericExtension Pα hK.one_mem
  by_cases hp₁K : p₁ ∈ K
  · have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
    obtain ⟨K', hK', hp₁K', hInter⟩ := fsIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
      hαSub hK (fsDomain_mono hα₃M h2M hα₃Sub hp₁)
      (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
    have hRelEq : fsEvalRel M.carrier F' (genericSet Pα K) =
        fsEvalRel M.carrier F_le (genericSet P₂ K') := by
      rw [(hDich K hK).1 hp₁K]
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
      rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
      have htPα : t ∈ fsDomain M.carrier α :=
        fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSuppF z hz t ht)
      exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
    have hcEq : fsEvalRel M.carrier h_c (genericSet Pα K) =
        fsEvalRel M.carrier h_c (genericSet P₂ K') := by
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
      rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
      have htPα : t ∈ fsDomain M.carrier α :=
        fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSuppH z hz t ht)
      exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
    let cK := fsEvalRel M.carrier h_c (genericSet Pα K)
    have hcKMK : cK ∈ MK := fsEvalRel_mem_ext hSubK hhN
      (genericSet_mem_genericExtension Pα hK.toIsFilter)
    let PW1 := TransitiveModel.powersetIn MK (aleph1In M.carrier)
    have hPW1MK : PW1 ∈ MK := TransitiveModel.powersetIn_mem (hSubK h1M)
    let gC := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ C ∈ PW1, z = ZFSet.pair n C ∧
        (∀ ξ ∈ C, ZFSet.pair ξ n ∈ cK) ∧ ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ n ∈ cK → ξ ∈ C)
      (ZFSet.prod ZFSet.omega PW1)
    have hgCMK : gC ∈ MK := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ C ∈ ρ 2, ρ 0 = ZFSet.pair n C ∧
            (∀ ξ ∈ C, ZFSet.pair ξ n ∈ ρ 3) ∧ ∀ ξ ∈ ρ 4, ZFSet.pair ξ n ∈ ρ 3 → ξ ∈ C) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6)).and
           (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 2 6).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := MK) [ZFSet.omega, PW1, cK, aleph1In M.carrier]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hSubK hW
          · exact hPW1MK
          · exact hcKMK
          · exact hSubK h1M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (hSubK hW) hPW1MK)
    let 𝒞 := ran gC
    have h𝒞MK : 𝒞 ∈ MK := ran_mem hgCMK
    have hgCFunc : ZFSet.IsFunc ZFSet.omega 𝒞 gC :=
      ⟨fun z hz => by
        obtain ⟨n, hn, C, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩,
       fun n hnW => by
        let Cn := ZFSet.sep (fun ξ => ZFSet.pair ξ n ∈ cK) (aleph1In M.carrier)
        have hCnMK : Cn ∈ MK := by
          have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := MK) [n, cK] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact hSubK (TransitiveModel.trans hW hnW)
            · exact hcKMK)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]) (hSubK h1M)
        have hCnIn : Cn ∈ PW1 := (TransitiveModel.mem_powersetIn (hSubK h1M)).mpr
          ⟨hCnMK, ZFSet.sep_subset⟩
        refine ⟨Cn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hCnIn⟩, n, hnW, Cn, hCnIn, rfl,
          fun ξ hξ => (ZFSet.mem_sep.mp hξ).2, fun ξ hξ h => ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩,
          fun C' hC' => ?_⟩
        obtain ⟨_, _, _, _, hC'In, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hC'Sub := ((TransitiveModel.mem_powersetIn (hSubK h1M)).mp hC'In).2
        exact ZFSet.ext fun ξ => ⟨fun h => ZFSet.mem_sep.mpr ⟨hC'Sub h, h1 ξ h⟩,
          fun h => let ⟨a, b⟩ := ZFSet.mem_sep.mp h; h2 ξ a b⟩⟩
    have h𝒞Cnt : IsCountableIn MK 𝒞 :=
      hasInjectionIn_of_hasSurjectionIn h𝒞MK (hSubK hW)
        ⟨gC, hgCMK, hgCFunc, fun C hC => let ⟨n, hnC⟩ := mem_ran.mp hC
          ⟨n, (ZFSet.pair_mem_prod.mp (hgCFunc.1 hnC)).1, hnC⟩⟩
    refine ⟨𝒞, h𝒞MK, h𝒞Cnt, fun C hC => ?_, fun ξ hξ1 => ?_⟩
    · obtain ⟨n, hnC⟩ := mem_ran.mp hC
      obtain ⟨_, _, hnW, _, hCIn, hp, hC1, _⟩ := ZFSet.mem_sep.mp hnC
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hCSub : C ⊆ aleph1In M.carrier :=
        ((TransitiveModel.mem_powersetIn (hSubK h1M)).mp hCIn).2
      refine ⟨hCSub, fun A hAMK hAC hAFin => ?_⟩
      have hAGround : A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier) :=
        b3_finSubset_mem_ground (M := M.carrier) (N := MK) h1M hAMK (fun ξ hξ =>
          hCSub (hAC hξ)) hAFin
      obtain ⟨ζ, hζ1, hζLe⟩ := (hp₁Forces K' hK' hp₁K').2.2.2.2 n hnW A hAGround
        (fun ξ hξA => hcEq ▸ hC1 ξ (hAC hξA))
      exact ⟨ζ, hζ1, fun ξ hξA => by
        change ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K)
        rw [hRelEq]; exact hζLe ξ hξA⟩
    · obtain ⟨n, hnW, hξn⟩ := (hp₁Forces K' hK' hp₁K').2.2.2.1 ξ hξ1
      obtain ⟨C, hnC, _⟩ := hgCFunc.2 n hnW
      obtain ⟨_, _, _, _, _, hp, _, hC2⟩ := ZFSet.mem_sep.mp hnC
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [← hcEq] at hξn
      exact ⟨C, mem_ran.mpr ⟨n, hnC⟩, hC2 ξ hξ1 hξn⟩
  · -- Outside `p₁`: `fsStagePoset` is the indiscrete preorder `ω₁ × ω₁`, trivially 1-centred!
    have hFull := (hDich K hK).2 hp₁K
    refine ⟨{aleph1In M.carrier}, TransitiveModel.singleton_mem (hSubK h1M),
      isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (hSubK h1M))
        (isFiniteIn_insert (hSubK h1M) (TransitiveModel.empty_mem MK) isFiniteIn_empty),
      fun C hC => ?_, fun ξ hξ => ⟨aleph1In M.carrier, ZFSet.mem_singleton.mpr rfl, hξ⟩⟩
    rw [ZFSet.mem_singleton.mp hC]
    refine ⟨fun _ h => h, fun A _ hASub _ => ⟨∅, h01, fun ξ hξA => ?_⟩⟩
    change ZFSet.pair ∅ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K)
    rw [hFull]; exact ZFSet.pair_mem_prod.mpr ⟨h01, hASub hξA⟩

/-- Conditioning a nice preorder `F_le` (with `σ`-centred colouring `h_c`, both supported below
`α₂ ⊆ α₃`) on `p₁ ∈ fsDomain M α₃` yields `F' ∈ fsNicePreorders M` such that at every stage
`α ∈ ω₂^M` with `α₃ ⊆ α`, `FSIsPreorder`, `b3FSIsSigmaCentred`, and `FSStageGood` all hold, and
whenever `p₁ ∈ K`, `fsEvalRel F' K = fsEvalRel F_le K`. -/
private theorem b3_fsIter_conditioned_sigmaCentred
    (M : CTM.{u}) {book F_le h_c α₂ α₃ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F_le ∈ fsNicePreorders M.carrier) (hhN : h_c ∈ fsNicePreorders M.carrier)
    (hα₂2 : α₂ ∈ aleph2In M.carrier) (hα₃2 : α₃ ∈ aleph2In M.carrier) (h23 : α₂ ⊆ α₃)
    (hSuppF : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply F_le z, t ∈ fsDomain M.carrier α₂)
    (hSuppH : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply h_c z, t ∈ fsDomain M.carrier α₂)
    (hp₁ : p₁ ∈ fsDomain M.carrier α₃)
    (hp₁Forces : ∀ (H : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) H → p₁ ∈ H →
      let RH := fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      let cH := fsEvalRel M.carrier h_c (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ cH) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
        (∀ ξ ∈ A, ZFSet.pair ξ n ∈ cH) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ RH)) :
    ∃ F' ∈ fsNicePreorders M.carrier,
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier), α₃ ⊆ α →
        FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F' ∧
        b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F' ∧
        FSStageGood M.carrier α (fsIterLe M.carrier book α) F' ∧
        ∀ (K : Set ZFSet.{u}),
          IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K → p₁ ∈ K →
          fsEvalRel M.carrier F' (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
          fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let h3Ins : α₃ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα₃2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let P₃ := fsIterPoset M.carrier book hBookM hBookFunc α₃ h3Ins
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hα₂M : α₂ ∈ M.carrier := TransitiveModel.trans h2M hα₂2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans h2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα₃2
  have hp₁M : p₁ ∈ M.carrier := TransitiveModel.trans P₃.P_mem hp₁
  have hCCC₃ : HasCCC M.carrier P₃ := fsIter_hasCCC M hBookM hBookFunc α₃ h3Ins
  -- Maximal antichain `Anot ⊆ Snot = { q ∈ P₃ | q ⊥ p₁ }`!
  let Snot := ZFSet.sep (fun q => ∀ u ∈ P₃.P, ¬ (P₃.Le u q ∧ P₃.Le u p₁)) P₃.P
  have hSnotM : Snot ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 1, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 2 ∧ ZFSet.pair u (ρ 3) ∈ ρ 2)) :=
      PureDelta0.ball 1 (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3)).not)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [P₃.P, P₃.le, p₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact P₃.P_mem
      · exact P₃.le_mem
      · exact hp₁M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) P₃.P_mem
  obtain ⟨Anot, hAnotIn, hAnotSub, hAnotMax⟩ :=
    exists_max_antichain_in_subset P₃ hSnotM ZFSet.sep_subset
  obtain ⟨hAnotM, hAnotA⟩ := (mem_antichainsIn P₃).mp hAnotIn
  have hAnotCnt : IsCountableIn M.carrier Anot := hCCC₃ Anot hAnotM hAnotA
  -- Define `F'(z) := F_le(z) ∪ Anot`!
  obtain ⟨F', hF'N,
    hF'App⟩ := b3_fsIter_cond_sc_fprime hBookM hBookFunc hFN hα₃2 hAnotM hAnotCnt hAnotA.1
  -- Dichotomy for any stage `α ≥ α₃` and generic `K` on `P_α`!
  have hDich : ∀ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier) (_ : α₃ ⊆ α) (K : Set ZFSet.{u})
      (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K),
      (p₁ ∈ K → fsEvalRel M.carrier F'
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
        fsEvalRel M.carrier F_le
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K)) ∧
      (p₁ ∉ K → fsEvalRel M.carrier F'
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
        ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := by
    intro α hα2 h3α K hK
    let hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
    have hK₃ : IsGeneric P₃ { p | p ∈ K ∧ p ∈ fsDomain M.carrier α₃ } :=
      fsIter_generic_restrict hBookM hBookFunc hαIns h3Ins h3α hK
    constructor
    · intro hp₁K
      have hNoAnot : ∀ s ∈ Anot, s ∉ K := fun s hsAnot hsK => by
        obtain ⟨u, huK₃, hus, hup₁⟩ := hK₃.toIsFilter.directed ⟨hsK, hAnotA.1 hsAnot⟩ ⟨hp₁K, hp₁⟩
        exact (ZFSet.mem_sep.mp (hAnotSub hsAnot)).2 u (hK₃.toIsFilter.subset huK₃) ⟨hus, hup₁⟩
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hz => ?_
      rw [hF'App z hz]
      exact ⟨fun ⟨t, ht, htG⟩ => (ZFSet.mem_union.mp ht).elim (fun h => ⟨t, h, htG⟩)
          (fun h => (hNoAnot t h ((mem_genericSet hK.toIsFilter.subset).mp htG)).elim),
        fun ⟨t, ht, htG⟩ => ⟨t, ZFSet.mem_union.mpr (Or.inl ht), htG⟩⟩
    · intro hp₁Not
      let Ddec := ZFSet.sep (fun q => P₃.Le q p₁ ∨ ∃ s ∈ Anot, P₃.Le q s) P₃.P
      have hDdecM : Ddec ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨ ∃ s ∈ ρ 3, ZFSet.pair (ρ 0) s ∈ ρ 2) :=
          (PureDelta0.pair_mem 0 1 2).or (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 3))
        have hD1 := hRaw.toDefinable1 (M := M.carrier) [p₁, P₃.le, Anot] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hp₁M
          · exact P₃.le_mem
          · exact hAnotM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ,
            ForcingPoset.Le]) P₃.P_mem
      have hDdecDense : P₃.IsDense Ddec := fun w hw => by
        by_cases hComp : ∃ u ∈ P₃.P, P₃.Le u w ∧ P₃.Le u p₁
        · obtain ⟨u, huP, huw, hup₁⟩ := hComp
          exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl hup₁⟩, huw⟩
        · have hwSnot : w ∈ Snot :=
            ZFSet.mem_sep.mpr ⟨hw, fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩
          obtain ⟨s, hsAnot, u, huP, huw, hus⟩ := hAnotMax w hwSnot
          exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨s, hsAnot, hus⟩⟩, huw⟩
      obtain ⟨q, hqK₃, hqD⟩ := hK₃.meets_dense Ddec hDdecM hDdecDense
      have ⟨s, hsAnot, hsK⟩ : ∃ s ∈ Anot, s ∈ K := by
        rcases (ZFSet.mem_sep.mp hqD).2 with hqp₁ | ⟨s, hsAnot, hqs⟩
        · exact (hp₁Not (hK₃.toIsFilter.upward hqK₃ hp₁ hqp₁).1).elim
        · exact ⟨s, hsAnot, (hK₃.toIsFilter.upward hqK₃ (hAnotA.1 hsAnot) hqs).1⟩
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      exact ⟨And.left, fun hz => ⟨hz, s, hF'App z hz ▸ ZFSet.mem_union.mpr (Or.inr hsAnot),
        (mem_genericSet hK.toIsFilter.subset).mpr hsK⟩⟩
  refine ⟨F', hF'N, fun α hα2 h3α => ?_⟩
  let hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  have hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F' := by
    rw [fsIter_isPreorder_iff M hBookM hBookFunc hαIns hF'N]
    intro K hK
    by_cases hp₁K : p₁ ∈ K
    · rw [(hDich α hα2 h3α K hK).1 hp₁K]
      have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
      obtain ⟨K', hK', hp₁K', hInter⟩ := fsIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
        hαSub hK (fsDomain_mono hα₃M h2M hα₃Sub hp₁)
        (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
      have hRelEq : fsEvalRel M.carrier F_le (genericSet Pα K) =
          fsEvalRel M.carrier F_le (genericSet P₂ K') := by
        ext z; simp only [fsEvalRel, ZFSet.mem_sep]
        refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
        rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
        have htPα : t ∈ fsDomain M.carrier α :=
          fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSuppF z hz t ht)
        exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
      rw [hRelEq]
      exact ⟨(hp₁Forces K' hK' hp₁K').1, (hp₁Forces K' hK' hp₁K').2.1,
        (hp₁Forces K' hK' hp₁K').2.2.1⟩
    · rw [(hDich α hα2 h3α K hK).2 hp₁K]
      exact ⟨fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
        fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, h01⟩,
        fun ξ η ζ h1 h2 => ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp h1).1, (ZFSet.pair_mem_prod.mp h2).2⟩⟩
  have hAllSC := b3_fsIter_cond_sc_all M hBookM hBookFunc hhN hα₂2 hα₃2 h23 hSuppF hSuppH
    hp₁ hp₁Forces hF'N hα2 h3α hPre (hDich α hα2 h3α)
  have hSC : b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F' :=
    (b3_fsIter_isSigmaCentred_iff M hBookM hBookFunc hαIns hF'N hPre).mpr hAllSC
  have hCCC : FSIsCCC M.carrier α (fsIterLe M.carrier book α) F' :=
    (fsIter_isCCC_iff M hBookM hBookFunc hαIns hF'N hPre hCCCα).mpr fun K hK =>
      isSigmaCentredIn_implies_hasCCC _ (hAllSC K hK)
  exact ⟨hPre, hSC, ⟨hPre, hCCC⟩, fun K hK hp₁K => (hDich α hα2 h3α K hK).1 hp₁K⟩

/-- Martin's Axiom at `ℵ₁` for `σ`-centred forcing posets of size `≤ ℵ₁` inside `M`. -/
private def b3MAaleph1SigmaCentred (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), IsSigmaCentredIn M poset →
    HasInjectionIn M poset.P (aleph1In M) →
    ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) → (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-- Helper: given nice names `F_le, h_c ∈ fsNicePreorders M` evaluating to a preorder and a
`σ`-centred colouring in `M[G]`, there is `p₁ ∈ G` forcing both properties in `P₂`. -/
private theorem b3_fsIter_condition_sigmaCentred (M : CTM.{u}) {book F_le h_c : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F_le ∈ fsNicePreorders M.carrier) (hhN : h_c ∈ fsNicePreorders M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hRefl : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ fsEvalRel M.carrier F_le
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) G))
    (hTop : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ fsEvalRel M.carrier F_le
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) G))
    (hTrans : ∀ ξ η ζ, ZFSet.pair ξ η ∈ fsEvalRel M.carrier F_le
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair η ζ ∈ fsEvalRel M.carrier F_le
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair ξ ζ ∈ fsEvalRel M.carrier F_le
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G))
    (hCov : ∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega,
      ZFSet.pair ξ n ∈ fsEvalRel M.carrier h_c
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G))
    (hCen : ∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
      (∀ ξ ∈ A, ZFSet.pair ξ n ∈ fsEvalRel M.carrier h_c
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G)) →
      ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
        ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F_le
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)) G)) :
    ∃ p₁ ∈ G, ∀ (H : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) H → p₁ ∈ H →
      let RH := fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      let cH := fsEvalRel M.carrier h_c (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ cH) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
        (∀ ξ ∈ A, ZFSet.pair ξ n ∈ cH) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
          ZFSet.pair ζ ξ ∈ RH) := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hFM : F_le ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hhM : h_c ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hhN
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun hm => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, hm, rfl, rfl⟩⟩
  -- env: 0=GSet, 1=ω₁, 2=ω, 3=Fin(ω₁), 4=h_c, 5=F_le, 6=∅
  have hInK (k a b g : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ k), ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) S ∈ ρ k ∧ ∃ t ∈ S, t ∈ ρ g) :=
    PureDelta0.bex_ran k ((hPairMem (a + 1) (b + 1) 0 (k + 1)).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 (g + 2))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ ξ ∈ ρ 1, ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ξ (ρ 6)) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ ζ ∈ ρ 1,
        (∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0) →
        (∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair η ζ) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0) →
        (∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ξ ζ) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0)) ∧
      (∀ ξ ∈ ρ 1, ∃ n ∈ ρ 2, ∃ S ∈ ran (ρ 4), ZFSet.pair (ZFSet.pair ξ n) S ∈ ρ 4 ∧
        ∃ t ∈ S, t ∈ ρ 0) ∧
      (∀ n ∈ ρ 2, ∀ A ∈ ρ 3,
        (∀ ξ ∈ A, ∃ S ∈ ran (ρ 4), ZFSet.pair (ZFSet.pair ξ n) S ∈ ρ 4 ∧ ∃ t ∈ S, t ∈ ρ 0) →
        ∃ ζ ∈ ρ 1, ∀ ξ ∈ A, ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 5 ∧
          ∃ t ∈ S, t ∈ ρ 0)) :=
    (PureDelta0.ball 1 (hInK 6 0 0 1)).and
    ((PureDelta0.ball 1 (hInK 6 0 7 1)).and
     ((PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 3
       ((hInK 8 2 1 3).imp ((hInK 8 1 0 3).imp (hInK 8 2 0 3)))))).and
      ((PureDelta0.ball 1 (PureDelta0.bex 3 (hInK 6 1 0 2))).and
       (PureDelta0.ball 2 (PureDelta0.ball 4
         ((PureDelta0.ball 0 (hInK 7 0 2 3)).imp
          (PureDelta0.bex 3 (PureDelta0.ball 1 (hInK 9 1 0 4)))))))))
  obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
  let ρ : ℕ → ZFSet.{u} := envCons (gDot P₂.P P₂.one)
    (envCons (check P₂.one (aleph1In M.carrier))
    (envCons (check P₂.one ZFSet.omega)
    (envCons (check P₂.one (b3FinSubsetsIn M.carrier (aleph1In M.carrier)))
    (envCons (check P₂.one h_c) (envCons (check P₂.one F_le)
    (envCons (check P₂.one ∅) (fun _ => ∅)))))))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => gDot_mem P₂ | 1 => check_mem P₂.one_mem h1M | 2 => check_mem P₂.one_mem hW
    | 3 => check_mem P₂.one_mem (b3FinSubsetsIn_mem h1M) | 4 => check_mem P₂.one_mem hhM
    | 5 => check_mem P₂.one_mem hFM | 6 => check_mem P₂.one_mem h0M | _ + 7 => h0M
  have hρN : ∀ i, IsName P₂.P (ρ i) := fun
    | 0 => isName_gDot P₂.one_mem_P | 1 => isName_check P₂.one_mem_P _
    | 2 => isName_check P₂.one_mem_P _ | 3 => isName_check P₂.one_mem_P _
    | 4 => isName_check P₂.one_mem_P _ | 5 => isName_check P₂.one_mem_P _
    | 6 => isName_check P₂.one_mem_P _ | _ + 7 => isName_empty P₂.P
  have hRealH : ∀ (H : Set ZFSet.{u}) (hH : IsGeneric P₂ H),
      Realize (M.extend P₂ hH).carrier φ (val H ∘ ρ) ↔
        let RH := fsEvalRel M.carrier F_le (genericSet P₂ H)
        let cH := fsEvalRel M.carrier h_c (genericSet P₂ H)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ cH) ∧
        (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
          (∀ ξ ∈ A, ZFSet.pair ξ n ∈ cH) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
            ZFSet.pair ζ ξ ∈ RH) := by
    intro H hH
    have hValMem : ∀ i, (val H ∘ ρ) i ∈ (M.extend P₂ hH).carrier := fun i => ⟨ρ i, hρM i, hρN i,
      rfl⟩
    rw [hReal (M.extend P₂ hH).carrier (M.extend P₂ hH).model.trans _ hValMem]
    simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ, val_gDot hH.toIsFilter,
      val_check hH.one_mem]
    have hEvH : ∀ (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M.carrier) (x y : ZFSet.{u}),
        x ∈ aleph1In M.carrier → y ∈ aleph1In M.carrier →
        ((∃ S ∈ ran K, ZFSet.pair (ZFSet.pair x y) S ∈ K ∧ ∃ t ∈ S, t ∈ genericSet P₂ H) ↔
          ZFSet.pair x y ∈ fsEvalRel M.carrier K (genericSet P₂ H)) := by
      intro K hKN x y hx hy
      have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
        (cntSubsetsIn_mem P₂.P_mem)).mp hKN).2
      have hKApp := pair_apply_mem (isFunction_of_isFunc hKFn)
        ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)
      rw [mem_fsEvalRel]
      exact ⟨fun ⟨S, _, hS, t, ht, htG⟩ => ⟨hx, hy, t,
          ((isFunction_of_isFunc hKFn).2 _ S _ hS hKApp) ▸ ht, htG⟩,
        fun ⟨_, _, t, ht, htG⟩ => ⟨apply K (ZFSet.pair x y), mem_ran.mpr ⟨_, hKApp⟩, hKApp,
          t, ht, htG⟩⟩
    refine and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hEvH F_le hFN ξ ξ hξ hξ)
      (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hEvH F_le hFN ξ ∅ hξ h01)
        (and_congr ⟨fun h ξ η ζ h1 h2 => by
            have hξ := (mem_fsEvalRel.mp h1).1; have hη := (mem_fsEvalRel.mp h1).2.1
            have hζ := (mem_fsEvalRel.mp h2).2.1
            exact (hEvH F_le hFN ξ ζ hξ hζ).mp (h ξ hξ η hη ζ hζ
              ((hEvH F_le hFN ξ η hξ hη).mpr h1) ((hEvH F_le hFN η ζ hη hζ).mpr h2)),
          fun h ξ hξ η hη ζ hζ h1 h2 => (hEvH F_le hFN ξ ζ hξ hζ).mpr
            (h ξ η ζ ((hEvH F_le hFN ξ η hξ hη).mp h1) ((hEvH F_le hFN η ζ hη hζ).mp h2))⟩
        (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
            exists_congr fun n => and_congr_right fun hnW =>
              hEvH h_c hhN ξ n hξ (omega_subset_aleph1In hnW))
          (forall_congr' fun n => imp_congr_right fun hnW =>
            forall_congr' fun A => imp_congr_right fun hA =>
            have hASub := ((mem_b3FinSubsetsIn h1M).mp hA).2.1
            imp_congr (forall_congr' fun ξ => imp_congr_right fun hξA =>
                hEvH h_c hhN ξ n (hASub hξA) (omega_subset_aleph1In hnW))
              (exists_congr fun ζ => and_congr_right fun hζ1 =>
                forall_congr' fun ξ => imp_congr_right fun hξA =>
                  hEvH F_le hFN ζ ξ hζ1 (hASub hξA))))))
  obtain ⟨p₁, hp₁G, hp₁F⟩ :=
    (truth_lemma hG φ hρM hρN).mp ((hRealH G hG).mpr ⟨hRefl, hTop, hTrans, hCov, hCen⟩)
  exact ⟨p₁, hp₁G, fun H hH hp₁H => (hRealH H hH).mp ((truth_lemma hH φ hρM hρN).mpr ⟨p₁, hp₁H,
    hp₁F⟩)⟩

/-- Helper for `b3_fsIter_satisfies_MA_aleph1_sigmaCentred`: push generic `H'` forward along `π` to
a filter `H` on `poset`. -/
private theorem b3_fsIter_ma_sc_push_filter {MG : Set ZFSet.{u}} [TransitiveModel MG]
    (poset : ForcingPoset MG) {ω₁ le π E 𝒟 : ZFSet.{u}}
    (hπMG : π ∈ MG)
    (hπFunc : ZFSet.IsFunc ω₁ poset.P π)
    (hπ0 : apply π ∅ = poset.one)
    (hleIff : ∀ ξ ∈ ω₁, ∀ η ∈ ω₁, ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η))
    (hECov : ∀ D ∈ 𝒟, ∃ γ ∈ ω₁, ∀ ξ ∈ ω₁, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D)
    {H' : ZFSet.{u}} (hH'MG : H' ∈ MG) (hH'Sub : H' ⊆ ω₁)
    (h0H' : (∅ : ZFSet.{u}) ∈ H')
    (hH'Dir : ∀ ξ ∈ H', ∀ η ∈ H', ∃ ζ ∈ H', ZFSet.pair ζ ξ ∈ le ∧ ZFSet.pair ζ η ∈ le)
    (hH'HitE : ∀ γ ∈ ω₁, ∃ η ∈ H', ZFSet.pair γ η ∈ E) :
    ∃ H ∈ MG, H ⊆ poset.P ∧ poset.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ q ∈ H, q ∈ D := by
  let H := ZFSet.sep (fun q => ∃ ξ ∈ H', ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ poset.Le p q) poset.P
  have hHMG : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair p (ρ 0) ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.pair_mem 0 2 6)))
    have hD1 := hRaw.toDefinable1 (M := MG) [H', poset.P, π, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hH'MG
      · exact poset.P_mem
      · exact hπMG
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  have hMemH : ∀ q, q ∈ H ↔ q ∈ poset.P ∧ ∃ ξ ∈ H', poset.Le (apply π ξ) q := by
    intro q; simp only [H, ZFSet.mem_sep]; refine and_congr_right fun _ => ?_
    constructor
    · rintro ⟨ξ, hξH', p, _, hξp, hpq⟩
      exact ⟨ξ, hξH', (apply_eq_of_mem (isFunction_of_isFunc hπFunc) hξp) ▸ hpq⟩
    · rintro ⟨ξ, hξH', hle⟩
      have hξ1 := hH'Sub hξH'
      exact ⟨ξ, hξH', apply π ξ, apply_mem_codomain hπFunc hξ1,
        pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hξ1), hle⟩
  refine ⟨H, hHMG, ZFSet.sep_subset, (hMemH _).mpr ⟨poset.one_mem_P, ∅, h0H',
      hπ0.symm ▸ poset.le_refl _ poset.one_mem_P⟩,
    fun q₁ hq₁ q₂ hq₂ h12 => by
      obtain ⟨_, ξ, hξH', hle⟩ := (hMemH q₁).mp hq₁
      exact (hMemH q₂).mpr ⟨hq₂, ξ, hξH', poset.le_trans hle h12⟩,
    fun q₁ hq₁ q₂ hq₂ => by
      obtain ⟨_, ξ₁, hξ₁H', h1⟩ := (hMemH q₁).mp hq₁
      obtain ⟨_, ξ₂, hξ₂H', h2⟩ := (hMemH q₂).mp hq₂
      obtain ⟨ζ, hζH', hζ₁, hζ₂⟩ := hH'Dir ξ₁ hξ₁H' ξ₂ hξ₂H'
      have hζP := apply_mem_codomain hπFunc (hH'Sub hζH')
      exact ⟨apply π ζ, (hMemH _).mpr ⟨hζP, ζ, hζH', poset.le_refl _ hζP⟩,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') ξ₁ (hH'Sub hξ₁H')).mp hζ₁) h1,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') ξ₂ (hH'Sub hξ₂H')).mp hζ₂) h2⟩,
    fun D hD𝒟 => ?_⟩
  obtain ⟨γ, hγ1, hγCov⟩ := hECov D hD𝒟
  obtain ⟨η, hηH', hγη⟩ := hH'HitE γ hγ1
  have hη1 := hH'Sub hηH'
  have hηP := apply_mem_codomain hπFunc hη1
  exact ⟨apply π η, (hMemH _).mpr ⟨hηP, η, hηH', poset.le_refl _ hηP⟩, hγCov η hη1 hγη⟩

/-- Any filtered `σ`-centred bookkeeping iteration (`b3_exists_sigmaCentred_book`) forces
`b3MAaleph1SigmaCentred`. -/
private theorem b3_fsIter_satisfies_MA_aleph1_sigmaCentred (M : CTM.{u}) {book : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hBookHit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α →
        FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F ∧
        b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    b3MAaleph1SigmaCentred (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hω1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  intro poset hQSC hQInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  by_cases h𝒟Empty : 𝒟 = ∅
  · let H0 := ZFSet.sep (fun q => poset.Le poset.one q) poset.P
    have hH0M : H0 ∈ MG := by
      have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := MG) [poset.one, poset.le]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact poset.one_mem
          · exact poset.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          ForcingPoset.Le]) poset.P_mem
    exact ⟨H0, hH0M, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
      fun p hp q hq hle => ZFSet.mem_sep.mpr ⟨hq, poset.le_trans (ZFSet.mem_sep.mp hp).2 hle⟩,
      fun p hp q hq => ⟨poset.one,
        ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp).2, (ZFSet.mem_sep.mp hq).2⟩,
      fun D hD => (ZFSet.notMem_empty D (h𝒟Empty ▸ hD)).elim⟩
  obtain ⟨D₀, hD₀⟩ : ∃ D₀, D₀ ∈ 𝒟 := by
    by_contra hNo; push Not at hNo
    exact h𝒟Empty (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim, fun h =>
      (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨le, π, E, c, hleMG, hleSub, hRefl, hTop, hTrans, hcMG, hcSub, hcCov, hcCen,
    hπMG, hπFunc, hπ0, hleIff, hEMG, hESub, hEDense, hECov⟩ :=
    b3_transfer_sigmaCentred_poset poset hQSC hQInj h𝒟M hD₀ h𝒟Inj h𝒟Dense
  rw [hω1Eq] at hleSub hRefl hTop hcSub hcCov hπFunc hleIff hESub hEDense hECov
  have hcCenM : ∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
      (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ le := by
    intro n hnW A hAGround hAIn
    obtain ⟨hAM, hASub, k, f, hfM, hfBij⟩ := (mem_b3FinSubsetsIn hω1M).mp hAGround
    have hAMG : A ∈ b3FinSubsetsIn MG (aleph1In MG) := (mem_b3FinSubsetsIn aleph1In_mem).mpr
      ⟨subset_genericExtension P₂ hG.one_mem hAM, hω1Eq.symm ▸ hASub,
        k, f, subset_genericExtension P₂ hG.one_mem hfM, hfBij⟩
    obtain ⟨ζ, hζ1, hζLe⟩ := hcCen n hnW A hAMG hAIn
    exact ⟨ζ, hω1Eq ▸ hζ1, hζLe⟩
  have hNiceOf : ∀ X ∈ MG, X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      ∃ F ∈ fsNicePreorders M.carrier, fsEvalRel M.carrier F (genericSet P₂ G) = X := by
    intro X hXMG hXSub
    obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
    obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M P₂
      (TransitiveModel.prod_mem hω1M hω1M) hτM hτName
    obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
      (antichainsIn_mem (M := M.carrier) (poset := P₂))).mp hFFuns
    have hFN : F ∈ fsNicePreorders M.carrier := by
      refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => ?_, hFFunc.2⟩
      obtain ⟨z, hz, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
      obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₂)).mp hSAnt
      exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_cntSubsetsIn hP2M).mpr ⟨hSM, hSA.1, hCCC₂ S hSM hSA⟩⟩
    refine ⟨F, hFN, ZFSet.ext fun z => ?_⟩
    simp only [fsEvalRel, ZFSet.mem_sep]
    exact ⟨fun ⟨hz, t, htF, htG⟩ => hXeq ▸ (hFIff z hz G hG).mpr
        ⟨t, htF, (mem_genericSet hG.toIsFilter.subset).mp htG⟩,
      fun hzX => let ⟨t, htF, htG⟩ := (hFIff z (hXSub hzX) G hG).mp (hXeq.symm ▸ hzX)
        ⟨hXSub hzX, t, htF, (mem_genericSet hG.toIsFilter.subset).mpr htG⟩⟩
  obtain ⟨F_le, hFleN, hFleEq⟩ := hNiceOf le hleMG hleSub
  obtain ⟨F_E, hFEN, hFEEq⟩ := hNiceOf E hEMG hESub
  obtain ⟨h_c, hhcN, hhcEq⟩ := hNiceOf c hcMG hcSub
  obtain ⟨α_le, hαle2, hSuppLe⟩ := fsNicePreorder_support_bound hFleN
  obtain ⟨α_E, hαE2, hSuppE⟩ := fsNicePreorder_support_bound hFEN
  obtain ⟨α_c, hαc2, hSuppC⟩ := fsNicePreorder_support_bound hhcN
  obtain ⟨p₁, hp₁G, hp₁Forces⟩ := b3_fsIter_condition_sigmaCentred M hBookM hBookFunc hFleN hhcN hG
    (hFleEq.symm ▸ hRefl) (hFleEq.symm ▸ hTop) (hFleEq.symm ▸ hTrans)
    (hhcEq.symm ▸ hcCov) (fun n hn A hA hIn => by
      obtain ⟨ζ, hζ, hLe⟩ := hcCenM n hn A hA (fun ξ hξ => hhcEq ▸ hIn ξ hξ)
      exact ⟨ζ, hζ, fun ξ hξ => hFleEq.symm ▸ hLe ξ hξ⟩)
  have hp₁P₂ := hG.toIsFilter.subset hp₁G
  obtain ⟨α_p, hαp2, hdomP₁⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2
    (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
    ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp hp₁P₂).2
    (hasInjectionIn_trans (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
      TransitiveModel.omega_mem hω1M
      (isCountableIn_of_isFiniteIn (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
        ((mem_fsDomain hω2M).mp hp₁P₂).2.2.2)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In))
  have hOrdMax : ∀ a ∈ aleph2In M.carrier, ∀ b ∈ aleph2In M.carrier,
      ∃ c ∈ aleph2In M.carrier, a ⊆ c ∧ b ⊆ c := fun a ha b hb => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha)
      (isOrdinal_aleph2In.mem hb) with hlt | rfl | hgt
    · exact ⟨b, hb, fun γ hγ => (isOrdinal_aleph2In.mem hb).isTransitive _ hlt hγ, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun γ hγ => (isOrdinal_aleph2In.mem ha).isTransitive _ hgt hγ⟩
  obtain ⟨α₁, hα₁2, hLeSub₁, hESub₁⟩ := hOrdMax α_le hαle2 α_E hαE2
  obtain ⟨α₂, hα₂2, h12, hCSub₂⟩ := hOrdMax α₁ hα₁2 α_c hαc2
  obtain ⟨α₃, hα₃2, h23, hpSub₃⟩ := hOrdMax α₂ hα₂2 α_p hαp2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα₃2 hγ
  have hp₁P₃ : p₁ ∈ fsDomain M.carrier α₃ :=
    (mem_fsDomain_iff_dom_subset hα₃M hω2M hα₃Sub).mpr ⟨hp₁P₂, fun γ hγ => hpSub₃ (hdomP₁ hγ)⟩
  obtain ⟨F', hF'N, hF'All⟩ := b3_fsIter_conditioned_sigmaCentred M hBookM hBookFunc hFleN hhcN
    hα₂2 hα₃2 h23
    (fun z hz t ht => fsDomain_mono (TransitiveModel.trans hω2M hαle2)
      (TransitiveModel.trans hω2M hα₂2) (fun γ hγ => h12 (hLeSub₁ hγ)) (hSuppLe z hz t ht))
    (fun z hz t ht => fsDomain_mono (TransitiveModel.trans hω2M hαc2)
      (TransitiveModel.trans hω2M hα₂2) hCSub₂ (hSuppC z hz t ht))
    hp₁P₃ hp₁Forces
  obtain ⟨α, hα2, hα₃ltα, hBookα⟩ := hBookHit F' hF'N α₃ hα₃2 fun α hα2 hlt =>
    let h3α : α₃ ⊆ α := (isOrdinal_aleph2In.mem hα2).isTransitive _ hlt
    ⟨(hF'All α hα2 h3α).1, (hF'All α hα2 h3α).2.1⟩
  have h3α : α₃ ⊆ α := fun γ hγ => (isOrdinal_aleph2In.mem hα2).isTransitive _ hα₃ltα hγ
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hStageGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) F' :=
    (hF'All α hα2 h3α).2.2.1
  have hStageEq := (hF'All α hα2 h3α).2.2.2
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hp₁Gα : p₁ ∈ Gα := ⟨hp₁G, fsDomain_mono hα₃M hαM h3α hp₁P₃⟩
  have hRαEq : fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) = le := by
    rw [hBookα, hStageEq Gα hGα hp₁Gα, ← hFleEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαle2) hαM
        (fun γ hγ => h3α (h23 (h12 (hLeSub₁ hγ)))) (hSuppLe z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEEqGα : fsEvalRel M.carrier F_E (genericSet Pα Gα) = E := by
    rw [← hFEEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαE2) hαM
        (fun γ hγ => h3α (h23 (h12 (hESub₁ hγ)))) (hSuppE z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEMGa : E ∈ (M.extend Pα hGα).carrier := by
    rw [← hEEqGα]
    exact fsEvalRel_mem_ext (N := (M.extend Pα hGα).carrier)
      (fun _ hx => subset_genericExtension Pα hGα.toIsFilter.one_mem hx) hFEN
      (genericSet_mem_genericExtension Pα hGα.toIsFilter)
  obtain ⟨H', hH'MG, hH'Sub, h0H', hH'Up, hH'Dir, hH'Dense⟩ :=
    b3_fsIter_stage_generic_filter M hBookM hBookFunc hα2 (hBookα.symm ▸ hStageGood) hG
  rw [hRαEq] at hH'Up hH'Dir hH'Dense
  exact b3_fsIter_ma_sc_push_filter poset hπMG hπFunc hπ0 hleIff hECov hH'MG hH'Sub h0H' hH'Dir
    (fun γ hγ1 => by
      have : TransitiveModel (M.extend Pα hGα).carrier := (M.extend Pα hGα).model
      let Eγ := ZFSet.sep (fun ξ => ZFSet.pair γ ξ ∈ E) (aleph1In M.carrier)
      have hEγMα : Eγ ∈ (M.extend Pα hGα).carrier := by
        have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := (M.extend Pα hGα).carrier)
          [γ, E] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact subset_genericExtension Pα hGα.toIsFilter.one_mem
                (TransitiveModel.trans hω1M hγ1)
            · exact hEMGa)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          (subset_genericExtension Pα hGα.toIsFilter.one_mem hω1M)
      obtain ⟨η, hηH', hηEγ⟩ := hH'Dense Eγ hEγMα fun ξ hξ => by
        obtain ⟨η, hη1, hγη, hηξ⟩ := hEDense γ hγ1 ξ hξ
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη1, hγη⟩, hη1, hηξ⟩
      exact ⟨η, hηH', (ZFSet.mem_sep.mp hηEγ).2⟩)

private theorem b3_hasInjectionIn_finSubsetsIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {A κ : ZFSet.{u}} (hA : A ∈ M) (hκ : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega ⊆ κ) (hInj : HasInjectionIn M A κ) :
    HasInjectionIn M (b3FinSubsetsIn M A) κ := by
  have hFM := finSeqs_mem_of_mem (M := M) hA
  have hSM := b3FinSubsetsIn_mem (M := M) hA
  have hRanFin : ∀ (k : ℕ) (s : ZFSet.{u}), s ∈ M → ZFSet.IsFunc (zfNat.{u} k) A s →
      IsFiniteIn M (ran s) := by
    intro k
    induction k with
    | zero =>
      intro s _ hsF
      have hR0 : ran s = ∅ := ZFSet.ext fun x => ⟨fun hx => by
        obtain ⟨i, hix⟩ := mem_ran.mp hx
        exact (ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp (hsF.1 hix)).1).elim,
        fun hx => (ZFSet.notMem_empty _ hx).elim⟩
      rw [hR0]; exact isFiniteIn_empty
    | succ k ih =>
      intro s hsM hsF
      have hkM : zfNat.{u} k ∈ M :=
        TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
      let s' := restrict s (zfNat.{u} k)
      have hs'F : ZFSet.IsFunc (zfNat.{u} k) A s' :=
        ⟨fun pr hpr => let ⟨hprs, i, hi, y, hE⟩ := mem_restrict.mp hpr
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hsF.1 (hE ▸ hprs))).2⟩,
         fun i hi => let ⟨y, hiy, hu⟩ := hsF.2 i (ZFSet.mem_insert_of_mem _ hi)
          ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩
      obtain ⟨y₀, hy₀s, _⟩ := hsF.2 (zfNat k) (ZFSet.mem_insert _ _)
      have hEq : ran s = insert y₀ (ran s') := by
        ext x; simp only [mem_ran, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨i, hix⟩
          rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (hsF.1 hix)).1 with rfl | hik
          · exact Or.inl ((isFunction_of_isFunc hsF).2 _ x y₀ hix hy₀s)
          · exact Or.inr ⟨i, mem_restrict.mpr ⟨hix, i, hik, x, rfl⟩⟩
        · rintro (rfl | ⟨i, hix'⟩)
          · exact ⟨zfNat k, hy₀s⟩
          · exact ⟨i, (mem_restrict.mp hix').1⟩
      rw [hEq]
      exact isFiniteIn_insert (TransitiveModel.trans hA (ZFSet.pair_mem_prod.mp (hsF.1 hy₀s)).2)
        (ran_mem (restrict_mem hsM hkM)) (ih s' (restrict_mem hsM hkM) hs'F)
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ finSeqs A, ∃ F ∈ b3FinSubsetsIn M A,
      pr = ZFSet.pair s F ∧ (∀ x ∈ F, x ∈ ran s) ∧ (∀ x ∈ ran s, x ∈ F))
    (ZFSet.prod (finSeqs A) (b3FinSubsetsIn M A))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧
          (∀ x ∈ F, x ∈ ran s) ∧ (∀ x ∈ ran s, x ∈ F)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
          (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs A, b3FinSubsetsIn M A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFM hSM)
  have hSurj : HasSurjectionIn M (finSeqs A) (b3FinSubsetsIn M A) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun F hF => ?_⟩
    · obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
      have hsM : s ∈ M := TransitiveModel.trans hFM hs
      have hRanIn : ran s ∈ b3FinSubsetsIn M A := (mem_b3FinSubsetsIn hA).mpr ⟨ran_mem hsM,
        fun x hx => let ⟨_, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hsF.1 hix)).2,
        hRanFin k s hsM hsF⟩
      refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hRanIn⟩, s, hs, ran s,
        hRanIn, rfl, fun _ h => h, fun _ h => h⟩, fun F' hF' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hF'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
    · obtain ⟨_, hFSub, n, f, _, hfBij⟩ := (mem_b3FinSubsetsIn hA).mp hF
      have hfIn : f ∈ finSeqs A := mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n,
        ⟨fun pr hpr => let ⟨i, hi, x, hx, hE⟩ := ZFSet.mem_prod.mp (hfBij.1.1.1 hpr)
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hFSub hx⟩, hfBij.1.1.2⟩⟩
      exact ⟨f, hfIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hF⟩, f, hfIn, F, hF, rfl,
        fun x hx => let ⟨i, _, hix⟩ := hfBij.2.2 x hx; mem_ran.mpr ⟨i, hix⟩,
        fun x hx => let ⟨_, hix⟩ := mem_ran.mp hx; (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hix)).2⟩⟩
  exact hasInjectionIn_trans hSM hFM hκ (hasInjectionIn_of_hasSurjectionIn hSM hFM hSurj)
    (hasInjectionIn_trans hFM (finSeqs_mem_of_mem hκ) hκ
      (hasInjectionIn_finSeqs_map hA hκ hInj)
      (hasInjectionIn_finSeqs_card hκ hκCard hWκ (finSeqs_mem_of_mem hκ)))

/-- Helper for `b3_subposet_of_aleph1_sigmaCentred`: definability of the one-step closure operator.
-/
private theorem b3_subposet_step_def {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {𝒟 θ W : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (hθM : θ ∈ M) (hWM : W ∈ M) :
    let FinP := b3FinSubsetsIn M poset.P
    let stepSet (Q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun z =>
      z ∈ Q ∨
      (∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
      (∃ A ∈ FinP, A ⊆ Q ∧ (∀ x ∈ A, poset.Le z x) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (∀ x ∈ A, poset.Le z' x))) poset.P
    (∀ Q ∈ M, stepSet Q ∈ M) ∧ Definable3 M (fun _ Q Q' => Q' = stepSet Q) := by
  let FinP := b3FinSubsetsIn M poset.P
  have hFinPM : FinP ∈ M := b3FinSubsetsIn_mem poset.P_mem
  let stepSet (Q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun z =>
    z ∈ Q ∨
    (∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
    (∃ A ∈ FinP, A ⊆ Q ∧ (∀ x ∈ A, poset.Le z x) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (∀ x ∈ A, poset.Le z' x))) poset.P
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- 0=z, 1=Q, 2=𝒟, 3=poset.P, 4=poset.le, 5=θ, 6=W, 7=FinP
      ρ 0 ∈ ρ 1 ∨
      (∃ p ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) p ∈ ρ 4 ∧
        ∃ ξ ∈ ρ 5, ZFSet.pair ξ (ρ 0) ∈ ρ 6 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 4)) ∨
      (∃ A ∈ ρ 7, (∀ x ∈ A, x ∈ ρ 1) ∧ (∀ x ∈ A, ZFSet.pair (ρ 0) x ∈ ρ 4) ∧
        ∃ ξ ∈ ρ 5, ZFSet.pair ξ (ρ 0) ∈ ρ 6 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 4))) :=
    (PureDelta0.mem 0 1).or
    ((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.mem 2 0).and
      ((PureDelta0.pair_mem 2 1 6).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and
        (PureDelta0.ball 0 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 11).imp
          ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 9)).not))))))))).or
     (PureDelta0.bex 7 ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
      ((PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 6)).and
       (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 8).and
         (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 10).imp
           (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 9)).not)))))))))
  have hStepM : ∀ Q ∈ M, stepSet Q ∈ M := fun Q hQM => by
    have hD1 := hStepRaw.toDefinable1 (M := M) [Q, 𝒟, poset.P, poset.le, θ, W, FinP] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQM
      · exact h𝒟M
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact hFinPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]; rfl) poset.P_mem
  have hStepDef : Definable3 M (fun _ Q Q' => Q' = stepSet Q) := by
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- 0=n, 1=Q, 2=Q', 3=𝒟, 4=P, 5=le, 6=θ, 7=W, 8=FinP
        (∀ z ∈ ρ 2, z ∈ ρ 4 ∧ (z ∈ ρ 1 ∨
          (∃ p ∈ ρ 1, ∃ D ∈ ρ 3, z ∈ D ∧ ZFSet.pair z p ∈ ρ 5 ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) ∨
          (∃ A ∈ ρ 8, (∀ x ∈ A, x ∈ ρ 1) ∧ (∀ x ∈ A, ZFSet.pair z x ∈ ρ 5) ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 5)))) ∧
        (∀ z ∈ ρ 4, (z ∈ ρ 1 ∨
          (∃ p ∈ ρ 1, ∃ D ∈ ρ 3, z ∈ D ∧ ZFSet.pair z p ∈ ρ 5 ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) ∨
          (∃ A ∈ ρ 8, (∀ x ∈ A, x ∈ ρ 1) ∧ (∀ x ∈ A, ZFSet.pair z x ∈ ρ 5) ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 5))) →
          z ∈ ρ 2)) :=
      let sh : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | _ => 9
      (PureDelta0.ball 2 ((PureDelta0.mem 0 5).and (hStepRaw.reindex sh))).and
      (PureDelta0.ball 4 ((hStepRaw.reindex sh).imp (PureDelta0.mem 0 3)))
    obtain ⟨φ, _, hReal⟩ := hRaw2.exists_formula
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => 𝒟 | 1 => poset.P | 2 => poset.le | 3 => θ | 4 => W | _ => FinP
    have hσ : ∀ i, σ i ∈ M := fun
      | 0 => h𝒟M | 1 => poset.P_mem | 2 => poset.le_mem | 3 => hθM | 4 => hWM | _ + 5 => hFinPM
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 5 | 6 => 7 | 7 => 9 | _ => 11
    refine ⟨φ.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hReal M TransitiveModel.trans _ (fun i =>
      interleave_mem hρ hσ (mp i))).symm
    have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
    have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
    have h3 : interleave ρ σ (mp 3) = 𝒟 := interleave_odd ρ σ 0
    have h4 : interleave ρ σ (mp 4) = poset.P := interleave_odd ρ σ 1
    have h5 : interleave ρ σ (mp 5) = poset.le := interleave_odd ρ σ 2
    have h6 : interleave ρ σ (mp 6) = θ := interleave_odd ρ σ 3
    have h7 : interleave ρ σ (mp 7) = W := interleave_odd ρ σ 4
    have h8 : interleave ρ σ (mp 8) = FinP := interleave_odd ρ σ 5
    dsimp only [Function.comp_apply]
    rw [h1, h2, h3, h4, h5, h6, h7, h8]
    constructor
    · intro hEq; rw [hEq]
      exact ⟨fun z hz => ZFSet.mem_sep.mp hz, fun z hz h => ZFSet.mem_sep.mpr ⟨hz, h⟩⟩
    · rintro ⟨ha, hb⟩
      exact ZFSet.ext fun z => ⟨fun hz => ZFSet.mem_sep.mpr (ha z hz),
        fun hz => let ⟨hzP, h⟩ := ZFSet.mem_sep.mp hz; hb z hzP h⟩
  exact ⟨hStepM, hStepDef⟩

/-- Helper for `b3_subposet_of_aleph1_sigmaCentred`: dense-witness closure `W1` injects into `ω₁^M`.
-/
private theorem b3_subposet_w1_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {𝒟 θ W Qk : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D)
    (hθM : θ ∈ M) (hθOrd : ZFSet.IsOrdinal θ) (hWM : W ∈ M)
    (hWFunc : ZFSet.IsFunc θ poset.P W)
    (hWSurj : ∀ y ∈ poset.P, ∃ ξ ∈ θ, ZFSet.pair ξ y ∈ W)
    (hQkM : Qk ∈ M) (hQkSub : Qk ⊆ poset.P) (ih : HasInjectionIn M Qk (aleph1In M)) :
    let W1 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P
    W1 ∈ M ∧ HasInjectionIn M W1 (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let W1 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P
  have hW1M : W1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) p ∈ ρ 4 ∧
          ∃ ξ ∈ ρ 5, ZFSet.pair ξ (ρ 0) ∈ ρ 6 ∧
            ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 4)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.mem 2 0).and
        ((PureDelta0.pair_mem 2 1 6).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and
          (PureDelta0.ball 0 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 11).imp
            ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 9)).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, 𝒟, poset.P, poset.le, θ, W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact h𝒟M
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hθM
      · exact hWM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  have hW1Inj : HasInjectionIn M W1 (aleph1In M) := by
    let g1 := ZFSet.sep (fun pr => ∃ p ∈ Qk, ∃ D ∈ 𝒟, ∃ z ∈ W1,
        pr = ZFSet.pair (ZFSet.pair p D) z ∧ z ∈ D ∧ poset.Le z p ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p))
      (ZFSet.prod (ZFSet.prod Qk 𝒟) W1)
    have hg1M : g1 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ pD ∈ ρ 8, ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, pD = ZFSet.pair p D ∧ ∃ z ∈ ρ 3,
            ρ 0 = ZFSet.pair pD z ∧ z ∈ D ∧ ZFSet.pair z p ∈ ρ 5 ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) :=
        PureDelta0.bex 8 (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 6 ((PureDelta0.isPair 3 0 4).and ((PureDelta0.mem 0 1).and
            ((PureDelta0.pair_mem 0 2 9).and (PureDelta0.bex 10 ((PureDelta0.pair_mem 0 1 12).and
              (PureDelta0.ball 0 (PureDelta0.ball 10 ((PureDelta0.pair_mem 1 0 14).imp
                ((PureDelta0.mem 0 4).and (PureDelta0.pair_mem 0 5 12)).not))))))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [Qk, 𝒟, W1, poset.P, poset.le, θ, W, ZFSet.prod Qk 𝒟]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hQkM
          · exact h𝒟M
          · exact hW1M
          · exact poset.P_mem
          · exact poset.le_mem
          · exact hθM
          · exact hWM
          · exact TransitiveModel.prod_mem hQkM h𝒟M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]
        exact ⟨fun ⟨_, _, p, hp, D, hD, hE, z, hz, hp2, h⟩ => ⟨p, hp, D, hD, z, hz, hE ▸ hp2, h⟩,
          fun ⟨p, hp, D, hD, z, hz, hp2, h⟩ => ⟨ZFSet.pair p D, ZFSet.pair_mem_prod.mpr ⟨hp, hD⟩,
            p, hp, D, hD, rfl, z, hz, hp2, h⟩⟩)
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem hQkM h𝒟M) hW1M)
    have hSurj1 : HasSurjectionIn M (ZFSet.prod Qk 𝒟) W1 := by
      refine ⟨g1, hg1M, ⟨ZFSet.sep_subset, fun pD hpD => ?_⟩, fun z hzW1 => ?_⟩
      · obtain ⟨p, hpQ, D, hD𝒟, rfl⟩ := ZFSet.mem_prod.mp hpD
        obtain ⟨z₀, hz₀D, hz₀p⟩ := h𝒟Dense D hD𝒟 p (hQkSub hpQ)
        have hz₀P : z₀ ∈ poset.P := (ZFSet.pair_mem_prod.mp (poset.le_subset hz₀p)).1
        obtain ⟨ξ₀, hξ₀θ, hξ₀z₀⟩ := hWSurj z₀ hz₀P
        let S : Set Ordinal.{u} :=
          { rk | ∃ ξ ∈ θ, rk = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ z ∈ D ∧ poset.Le z p }
        obtain ⟨ξ, hξθ, hξrk, z, hzP, hξz, hzD, hzp⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, z₀, hz₀P, hξ₀z₀, hz₀D, hz₀p⟩
        have hMin : ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p) :=
          fun η hη z' hz' hηz' hG => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hG.1, hG.2⟩
            (hξrk ▸ ZFSet.rank_lt_of_mem hη)
        have hzW1 : z ∈ W1 := ZFSet.mem_sep.mpr ⟨hzP, p, hpQ, D, hD𝒟, hzD, hzp, ξ, hξθ, hξz, hMin⟩
        refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpD, hzW1⟩, p, hpQ, D, hD𝒟, z, hzW1,
          rfl, hzD, hzp, ξ, hξθ, hξz, hMin⟩, fun z' hz' => ?_⟩
        obtain ⟨_, p', _, D', _, _, hz'W, hp, hz'D, hz'p, ξ', hξ'θ, hξ'z',
          hMin'⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨hpD', rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpD'
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq |
          hgt
        · exact (hMin ξ' hlt z' (ZFSet.sep_subset hz'W) hξ'z' ⟨hz'D, hz'p⟩).elim
        · exact (isFunction_of_isFunc hWFunc).2 ξ z' z (heq ▸ hξ'z') hξz
        · exact (hMin' ξ hgt z hzP hξz ⟨hzD, hzp⟩).elim
      · obtain ⟨_, p, hpQ, D, hD𝒟, hzD, hzp, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hzW1
        exact ⟨ZFSet.pair p D, ZFSet.pair_mem_prod.mpr ⟨hpQ, hD𝒟⟩, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpQ, hD𝒟⟩, hzW1⟩, p, hpQ, D, hD𝒟,
            z, hzW1, rfl, hzD, hzp, ξ, hξθ, hξz, hMin⟩⟩
    exact hasInjectionIn_trans hW1M (TransitiveModel.prod_mem hQkM h𝒟M) h1M
      (hasInjectionIn_of_hasSurjectionIn hW1M (TransitiveModel.prod_mem hQkM h𝒟M) hSurj1)
      (hasInjectionIn_trans (TransitiveModel.prod_mem hQkM h𝒟M)
        (TransitiveModel.prod_mem h1M h1M) h1M
        (hasInjectionIn_prod_map hQkM h𝒟M h1M h1M ih h𝒟Inj1)
        (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In))
  exact ⟨hW1M, hW1Inj⟩

/-- Helper for `b3_subposet_of_aleph1_sigmaCentred`: finite-lower-bound closure `W2` injects into
`ω₁^M`. -/
private theorem b3_subposet_w2_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {θ W Qk : ZFSet.{u}}
    (hθM : θ ∈ M) (hθOrd : ZFSet.IsOrdinal θ) (hWM : W ∈ M)
    (hWFunc : ZFSet.IsFunc θ poset.P W)
    (hQkM : Qk ∈ M) (ih : HasInjectionIn M Qk (aleph1In M)) :
    let FinQk := b3FinSubsetsIn M Qk
    let W2 := ZFSet.sep (fun z => ∃ A ∈ FinQk, (∀ x ∈ A, poset.Le z x) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (∀ x ∈ A, poset.Le z' x)) poset.P
    W2 ∈ M ∧ HasInjectionIn M W2 (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let FinQk := b3FinSubsetsIn M Qk
  have hFinQkM : FinQk ∈ M := b3FinSubsetsIn_mem hQkM
  let W2 := ZFSet.sep (fun z => ∃ A ∈ FinQk, (∀ x ∈ A, poset.Le z x) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x)) poset.P
  have hW2M : W2 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ A ∈ ρ 1, (∀ x ∈ A, ZFSet.pair (ρ 0) x ∈ ρ 3) ∧
          ∃ ξ ∈ ρ 4, ZFSet.pair ξ (ρ 0) ∈ ρ 5 ∧
            ∀ η ∈ ξ, ∀ z' ∈ ρ 2, ZFSet.pair η z' ∈ ρ 5 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 3)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 5)).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and
          (PureDelta0.ball 0 (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 9).imp
            (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 8)).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [FinQk, poset.P, poset.le, θ, W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hFinQkM
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hθM
      · exact hWM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  have hW2Inj : HasInjectionIn M W2 (aleph1In M) := by
    let FinGood := ZFSet.sep (fun A => ∃ z ∈ W2, (∀ x ∈ A, poset.Le z x) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x)) FinQk
    have hFinGoodM : FinGood ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 1, (∀ x ∈ ρ 0, ZFSet.pair z x ∈ ρ 3) ∧
            ∃ ξ ∈ ρ 4, ZFSet.pair ξ z ∈ ρ 5 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 2, ZFSet.pair η z' ∈ ρ 5 → ¬ (∀ x ∈ ρ 0, ZFSet.pair z' x ∈ ρ 3)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 5)).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and
            (PureDelta0.ball 0 (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 9).imp
              (PureDelta0.ball 4 (PureDelta0.pair_mem 1 0 8)).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [W2, poset.P, poset.le, θ, W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hW2M
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hθM
        · exact hWM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]) hFinQkM
    let g2 := ZFSet.sep (fun pr => ∃ A ∈ FinGood, ∃ z ∈ W2, pr = ZFSet.pair A z ∧
        (∀ x ∈ A, poset.Le z x) ∧ ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x))
      (ZFSet.prod FinGood W2)
    have hg2M : g2 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ A ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair A z ∧
            (∀ x ∈ A, ZFSet.pair z x ∈ ρ 4) ∧ ∃ ξ ∈ ρ 5, ZFSet.pair ξ z ∈ ρ 6 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 4)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 7)).and
            (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 9).and
              (PureDelta0.ball 0 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 11).imp
                (PureDelta0.ball 4 (PureDelta0.pair_mem 1 0 10)).not))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [FinGood, W2, poset.P, poset.le, θ, W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hFinGoodM
        · exact hW2M
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hθM
        · exact hWM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]) (TransitiveModel.prod_mem hFinGoodM hW2M)
    have hSurj2 : HasSurjectionIn M FinGood W2 := by
      refine ⟨g2, hg2M, ⟨ZFSet.sep_subset, fun A hAFG => ?_⟩, fun z hzW2 => ?_⟩
      · obtain ⟨_, z, hzW2, hzLe, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hAFG
        refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAFG, hzW2⟩, A, hAFG, z, hzW2,
          rfl, hzLe, ξ, hξθ, hξz, hMin⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, _, hz'W, hp, hz'Le, ξ', hξ'θ, hξ'z', hMin'⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq |
          hgt
        · exact (hMin ξ' hlt z' (ZFSet.sep_subset hz'W) hξ'z' hz'Le).elim
        · exact (isFunction_of_isFunc hWFunc).2 ξ z' z (heq ▸ hξ'z') hξz
        · exact (hMin' ξ hgt z (ZFSet.sep_subset hzW2) hξz hzLe).elim
      · obtain ⟨_, A, hAFinQk, hzLe, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hzW2
        have hAFG : A ∈ FinGood := ZFSet.mem_sep.mpr ⟨hAFinQk, z, hzW2, hzLe, ξ, hξθ, hξz, hMin⟩
        exact ⟨A, hAFG, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAFG, hzW2⟩, A, hAFG, z, hzW2,
          rfl, hzLe, ξ, hξθ, hξz, hMin⟩⟩
    exact hasInjectionIn_trans hW2M hFinGoodM h1M
      (hasInjectionIn_of_hasSurjectionIn hW2M hFinGoodM hSurj2)
      (hasInjectionIn_trans hFinGoodM hFinQkM h1M
        (hasInjectionIn_of_subset hFinGoodM ZFSet.sep_subset)
        (b3_hasInjectionIn_finSubsetsIn hQkM h1M isCardinalIn_aleph1In omega_subset_aleph1In ih))
  exact ⟨hW2M, hW2Inj⟩

/-- Elementary subposet reduction for `σ`-centred posets: given ANY `σ`-centred `poset` in `M`
and `𝒟 ∈ M` with `𝒟 ↪ ω₁^M` of dense subsets, there exists a `σ`-centred subposet `P' ⊆ poset.P`
with `poset.one ∈ P'`, `P' ↪ ω₁^M`, and `D ∩ P'` dense in `P'` for all `D ∈ 𝒟`. -/
private theorem b3_subposet_of_aleph1_sigmaCentred {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M)
    {𝒟 : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M) (h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ P' ∈ M, P' ⊆ poset.P ∧ poset.one ∈ P' ∧ HasInjectionIn M P' (aleph1In M) ∧
      (∀ D ∈ 𝒟, ∀ p ∈ P', ∃ q ∈ P', q ∈ D ∧ poset.Le q p) ∧
      (∀ A ∈ b3FinSubsetsIn M P', (∃ r ∈ poset.P, ∀ x ∈ A, poset.Le r x) →
        ∃ r ∈ P', ∀ x ∈ A, poset.Le r x) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice poset.P_mem
  let PP := TransitiveModel.powersetIn M poset.P
  have hPPM : PP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
  let FinP := b3FinSubsetsIn M poset.P
  have hFinPM : FinP ∈ M := b3FinSubsetsIn_mem poset.P_mem
  -- One closure step `Q ↦ Q ∪ W1(Q) ∪ W2(Q)` inside `PP`!
  let stepSet (Q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z => z ∈ Q ∨
      (∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
      (∃ A ∈ FinP, A ⊆ Q ∧ (∀ x ∈ A, poset.Le z x) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x))) poset.P
  obtain ⟨hStepM, hStepDef⟩ := b3_subposet_step_def poset h𝒟M hθM hWM
  have hQ0In : ({poset.one} : ZFSet.{u}) ∈ PP := (TransitiveModel.mem_powersetIn poset.P_mem).mpr
    ⟨TransitiveModel.singleton_mem poset.one_mem,
      fun x hx => ZFSet.mem_singleton.mp hx ▸ poset.one_mem_P⟩
  obtain ⟨seq, hSeqIn, hSeq0, hSeqSucc⟩ := exists_omega_chain_of_step hPPM hQ0In hStepDef
    (fun _ _ Q hQPP => ⟨stepSet Q, (TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hStepM Q (TransitiveModel.trans hPPM hQPP), ZFSet.sep_subset⟩, rfl⟩)
  obtain ⟨hSeqM, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPPM).mp hSeqIn
  let P' := ZFSet.sUnion (ran seq)
  have hP'M : P' ∈ M := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hStageMem : ∀ k : ℕ, apply seq (zfNat k) ∈ M ∧ apply seq (zfNat k) ⊆ poset.P := fun k =>
    (TransitiveModel.mem_powersetIn poset.P_mem).mp
      (apply_mem_codomain hSeqFunc (zfNat_mem_omega k))
  have hStageMono : ∀ j k : ℕ, j ≤ k → apply seq (zfNat j) ⊆ apply seq (zfNat k) := by
    intro j k hjk
    induction hjk with
    | refl => exact fun _ h => h
    | @step m _ ih =>
      intro z hz
      rw [hSeqSucc m]
      exact ZFSet.mem_sep.mpr ⟨(hStageMem m).2 (ih hz), Or.inl (ih hz)⟩
  have hP'Mem : ∀ z, z ∈ P' ↔ ∃ k : ℕ, z ∈ apply seq (zfNat k) := fun z => by
    simp only [P', ZFSet.mem_sUnion, mem_ran]
    constructor
    · rintro ⟨Q, ⟨n, hnQ⟩, hzQ⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnQ)).1
      exact ⟨k, apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnQ ▸ hzQ⟩
    · rintro ⟨k, hzk⟩
      exact ⟨apply seq (zfNat k), ⟨zfNat k, pair_apply_mem (isFunction_of_isFunc hSeqFunc)
        ((dom_eq_of_isFunc hSeqFunc).symm ▸ zfNat_mem_omega k)⟩, hzk⟩
  -- Prove each stage `apply seq (zfNat k) ↪ ω₁^M`!
  have hStageInj : ∀ k : ℕ, HasInjectionIn M (apply seq (zfNat k)) (aleph1In M) := by
    intro k
    induction k with
    | zero =>
      change HasInjectionIn M (apply seq ∅) (aleph1In M)
      rw [hSeq0]
      exact hasInjectionIn_trans (TransitiveModel.singleton_mem poset.one_mem) hW h1M
        (isCountableIn_singleton poset.one_mem) (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    | succ k ih =>
      let Qk := apply seq (zfNat k)
      have hQkM := (hStageMem k).1
      have hQkSub := (hStageMem k).2
      have hEq : apply seq (zfNat (k + 1)) = stepSet Qk := hSeqSucc k
      rw [hEq]
      -- Split `stepSet Qk` into `Qk ∪ W1 ∪ W2`, each injecting into `ω₁^M`!
      let W1 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
          ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
            ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P
      obtain ⟨hW1M, hW1Inj⟩ := b3_subposet_w1_inj poset h𝒟M h𝒟Inj1 h𝒟Dense hθM hθOrd hWM hWFunc
        hWSurj hQkM hQkSub ih
      let FinQk := b3FinSubsetsIn M Qk
      let W2 := ZFSet.sep (fun z => ∃ A ∈ FinQk, (∀ x ∈ A, poset.Le z x) ∧
          ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
            ¬ (∀ x ∈ A, poset.Le z' x)) poset.P
      obtain ⟨hW2M, hW2Inj⟩ := b3_subposet_w2_inj poset hθM hθOrd hWM hWFunc hQkM ih
      have hSubStep : stepSet Qk ⊆ (Qk ∪ W1) ∪ W2 := fun z hz => by
        obtain ⟨hzP, hQ | h1 | ⟨A, hAFinP, hAQ, hRest⟩⟩ := ZFSet.mem_sep.mp hz
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hQ)))
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hzP,
            h1⟩))))
        · obtain ⟨hAM, _, hAFin⟩ := (mem_b3FinSubsetsIn poset.P_mem).mp hAFinP
          exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hzP, A,
            (mem_b3FinSubsetsIn hQkM).mpr ⟨hAM, hAQ, hAFin⟩, hRest⟩))
      exact hasInjectionIn_trans (hStepM Qk hQkM)
        (TransitiveModel.union_mem (TransitiveModel.union_mem hQkM hW1M) hW2M) h1M
        (hasInjectionIn_of_subset (hStepM Qk hQkM) hSubStep)
        (hasInjectionIn_union_aleph1 (TransitiveModel.union_mem hQkM hW1M) hW2M
          (hasInjectionIn_union_aleph1 hQkM hW1M ih hW1Inj) hW2Inj)
  have hP'Inj : HasInjectionIn M P' (aleph1In M) := by
    have hRanInj : HasInjectionIn M (ran seq) (aleph1In M) := by
      have hSeqF : ZFSet.IsFunc ZFSet.omega (ran seq) seq :=
        ⟨fun pr hpr => by
          obtain ⟨n, hn, Q, _, rfl⟩ := ZFSet.mem_prod.mp (hSeqFunc.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hpr⟩⟩, hSeqFunc.2⟩
      exact hasInjectionIn_trans (ran_mem hSeqM) hW h1M
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hSeqM) hW ⟨seq, hSeqM, hSeqF, fun Q hQ =>
          let ⟨n, hnQ⟩ := mem_ran.mp hQ; ⟨n, (ZFSet.pair_mem_prod.mp (hSeqF.1 hnQ)).1, hnQ⟩⟩)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    exact hasInjectionIn_sUnion_of_aleph1 (ran_mem hSeqM) hRanInj fun Q hQ => by
      obtain ⟨n, hnQ⟩ := mem_ran.mp hQ
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnQ)).1
      exact apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnQ ▸ hStageInj k
  refine ⟨P', hP'M, fun z hz => let ⟨k, hzk⟩ := (hP'Mem z).mp hz; (hStageMem k).2 hzk,
    (hP'Mem _).mpr ⟨0, hSeq0.symm ▸ ZFSet.mem_singleton.mpr rfl⟩, hP'Inj,
    fun D hD𝒟 p hpP' => ?_, fun A hAFinP' ⟨r₀, hr₀P, hr₀Le⟩ => ?_⟩
  · obtain ⟨k, hpk⟩ := (hP'Mem p).mp hpP'
    obtain ⟨z₀, hz₀D, hz₀p⟩ := h𝒟Dense D hD𝒟 p ((hStageMem k).2 hpk)
    have hz₀P : z₀ ∈ poset.P := (ZFSet.pair_mem_prod.mp (poset.le_subset hz₀p)).1
    obtain ⟨ξ₀, hξ₀θ, hξ₀z₀⟩ := hWSurj z₀ hz₀P
    let S : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ θ, rk = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ z ∈ D ∧ poset.Le z p }
    obtain ⟨ξ, hξθ, hξrk, z, hzP, hξz, hzD, hzp⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, z₀, hz₀P, hξ₀z₀, hz₀D, hz₀p⟩
    refine ⟨z, (hP'Mem z).mpr ⟨k + 1, ?_⟩, hzD, hzp⟩
    rw [hSeqSucc k]
    exact ZFSet.mem_sep.mpr ⟨hzP, Or.inr (Or.inl ⟨p, hpk, D, hD𝒟, hzD, hzp, ξ, hξθ, hξz,
      fun η hη z' hz' hηz' hG => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hG.1, hG.2⟩
        (hξrk ▸ ZFSet.rank_lt_of_mem hη)⟩)⟩
  · -- Every finite `A ⊆ P'` is contained in `apply seq (zfNat m)` for some `m : ℕ`!
    obtain ⟨hAM, hAP', n, f, hfM, hfBij⟩ := (mem_b3FinSubsetsIn hP'M).mp hAFinP'
    have hBoundA : ∀ (sz : ℕ) (B g : ZFSet.{u}), B ∈ M → B ⊆ P' → g ∈ M →
        IsBijection (zfNat sz) B g → ∃ m : ℕ, B ⊆ apply seq (zfNat m) := by
      intro sz
      induction sz with
      | zero =>
        intro B g _ _ _ hgBij
        refine ⟨0, fun x hx => ?_⟩
        obtain ⟨i, hi, _⟩ := hgBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        intro B g hBM hBP' hgM hgBij
        obtain ⟨y₀, hy₀B, hB'M, hg'M, hg'Bij⟩ := b3_isBijection_sdiff_singleton hBM hgM hgBij
        obtain ⟨m₁, hm₁⟩ := ih (B \ {y₀}) (restrict g (zfNat k)) hB'M
          (fun x hx => hBP' (ZFSet.mem_sdiff.mp hx).1) hg'M hg'Bij
        obtain ⟨m₀, hm₀⟩ := (hP'Mem y₀).mp (hBP' hy₀B)
        refine ⟨max m₀ m₁, fun x hx => ?_⟩
        by_cases hEq : x = y₀
        · exact hStageMono m₀ (max m₀ m₁) (le_max_left _ _) (hEq ▸ hm₀)
        · exact hStageMono m₁ (max m₀ m₁) (le_max_right _ _)
            (hm₁ (ZFSet.mem_sdiff.mpr ⟨hx, fun h => hEq (ZFSet.mem_singleton.mp h)⟩))
    obtain ⟨m, hmSub⟩ := hBoundA n A f hAM hAP' hfM hfBij
    obtain ⟨ξ₀, hξ₀θ, hξ₀r₀⟩ := hWSurj r₀ hr₀P
    let S : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ θ, rk = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ ∀ x ∈ A, poset.Le z x }
    obtain ⟨ξ, hξθ, hξrk, z, hzP, hξz, hzLe⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, r₀, hr₀P, hξ₀r₀, hr₀Le⟩
    refine ⟨z, (hP'Mem z).mpr ⟨m + 1, ?_⟩, hzLe⟩
    rw [hSeqSucc m]
    have hAFinP : A ∈ FinP := (mem_b3FinSubsetsIn poset.P_mem).mpr
      ⟨hAM, fun x hx => (hStageMem m).2 (hmSub hx), n, f, hfM, hfBij⟩
    exact ZFSet.mem_sep.mpr ⟨hzP, Or.inr (Or.inr ⟨A, hAFinP, hmSub, hzLe, ξ, hξθ, hξz,
      fun η hη z' hz' hηz' hG => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hG⟩
        (hξrk ▸ ZFSet.rank_lt_of_mem hη)⟩)⟩

/-- `b3MAaleph1SigmaCentred ∧ 𝔠 = ℵ₂` implies full `MartinAxiomSigmaCentredIn`! -/
private theorem b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn
    {M : Set ZFSet.{u}} [TransitiveModel M]
    (hMA : b3MAaleph1SigmaCentred M) (hC2 : ContinuumEqAleph2In M) :
    MartinAxiomSigmaCentredIn M := by
  have hPW := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  intro poset hSC 𝒟 h𝒟M h𝒟Lt h𝒟Dense
  have h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M) := by
    by_contra hNo
    exact h𝒟Lt (hasInjectionIn_trans hPW aleph2In_mem h𝒟M hC2.2
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h𝒟M h1M hNo))
  obtain ⟨P', hP'M, hP'SubP, hOneP', hP'Inj1, hP'Dense, hP'FinLB⟩ :=
    b3_subposet_of_aleph1_sigmaCentred poset h𝒟M h𝒟Inj1 h𝒟Dense
  let le' := poset.le ∩ ZFSet.prod P' P'
  let poset' : ForcingPoset M := {
    P := P'
    le := le'
    one := poset.one
    P_mem := hP'M
    le_mem := TransitiveModel.inter_mem poset.le_mem (TransitiveModel.prod_mem hP'M hP'M)
    one_mem := poset.one_mem
    one_mem_P := hOneP'
    le_subset := fun _ h => (ZFSet.mem_inter.mp h).2
    le_refl := fun p hp => ZFSet.mem_inter.mpr ⟨poset.le_refl p (hP'SubP hp),
      ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩⟩
    le_trans := fun p q r h1 h2 => ZFSet.mem_inter.mpr
      ⟨poset.le_trans (ZFSet.mem_inter.mp h1).1 (ZFSet.mem_inter.mp h2).1,
       ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h1).2).1,
         (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h2).2).2⟩⟩
    le_one := fun p hp => ZFSet.mem_inter.mpr ⟨poset.le_one p (hP'SubP hp),
      ZFSet.pair_mem_prod.mpr ⟨hp, hOneP'⟩⟩ }
  -- `poset'` is `σ`-centred (covered by `{ C ∩ P' | C ∈ 𝒞 }`)!
  have hSC' : IsSigmaCentredIn M poset' := by
    obtain ⟨𝒞, h𝒞M, h𝒞Cnt, hCentred, hCov⟩ := hSC
    let PP' := TransitiveModel.powersetIn M P'
    have hPP'M : PP' ∈ M := TransitiveModel.powersetIn_mem hP'M
    let mapC := ZFSet.sep (fun pr => ∃ C ∈ 𝒞, ∃ C' ∈ PP', pr = ZFSet.pair C C' ∧
        (∀ x ∈ C', x ∈ C ∧ x ∈ P') ∧ ∀ x ∈ C, x ∈ P' → x ∈ C') (ZFSet.prod 𝒞 PP')
    have hMapCM : mapC ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ C ∈ ρ 1, ∃ C' ∈ ρ 2, ρ 0 = ZFSet.pair C C' ∧
            (∀ x ∈ C', x ∈ C ∧ x ∈ ρ 3) ∧ ∀ x ∈ C, x ∈ ρ 3 → x ∈ C') :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
           (PureDelta0.ball 1 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [𝒞, PP', P'] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem h𝒞M hPP'M)
    let 𝒞' := ran mapC
    have h𝒞'M : 𝒞' ∈ M := ran_mem hMapCM
    have hMapFunc : ZFSet.IsFunc 𝒞 𝒞' mapC :=
      ⟨fun z hz => by
        obtain ⟨C, hC, C', _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hC, mem_ran.mpr ⟨C, hz⟩⟩,
       fun C hC => by
        have hCM := TransitiveModel.trans h𝒞M hC
        have hIn : C ∩ P' ∈ PP' := (TransitiveModel.mem_powersetIn hP'M).mpr
          ⟨TransitiveModel.inter_mem hCM hP'M, fun x hx => (ZFSet.mem_inter.mp hx).2⟩
        refine ⟨C ∩ P', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hC, hIn⟩, C, hC, C ∩ P', hIn,
          rfl,
          fun x hx => ZFSet.mem_inter.mp hx, fun x hx1 hx2 => ZFSet.mem_inter.mpr ⟨hx1, hx2⟩⟩,
          fun C' hC' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_inter.mpr (h1 x hx),
          fun hx => let ⟨a, b⟩ := ZFSet.mem_inter.mp hx; h2 x a b⟩⟩
    have h𝒞'Cnt : IsCountableIn M 𝒞' := isCountableIn_of_hasInjectionIn h𝒞'M h𝒞M
      (hasInjectionIn_of_hasSurjectionIn h𝒞'M h𝒞M ⟨mapC, hMapCM, hMapFunc, fun C' hC' =>
        let ⟨C, hCC'⟩ := mem_ran.mp hC'
        ⟨C, (ZFSet.pair_mem_prod.mp (hMapFunc.1 hCC')).1, hCC'⟩⟩) h𝒞Cnt
    refine ⟨𝒞', h𝒞'M, h𝒞'Cnt, fun C' hC' => ?_, fun p hpP' => ?_⟩
    · obtain ⟨C, hCC'⟩ := mem_ran.mp hC'
      obtain ⟨_, _, hC𝒞, _, hC'In, hp, h1, _⟩ := ZFSet.mem_sep.mp hCC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hC'Sub : C' ⊆ P' := ((TransitiveModel.mem_powersetIn hP'M).mp hC'In).2
      refine ⟨hC'Sub, fun A hAM hAC' hAFin => ?_⟩
      obtain ⟨r₀, hr₀P, hr₀Le⟩ := (hCentred C hC𝒞).2 A hAM (fun x hx => (h1 x (hAC' hx)).1) hAFin
      obtain ⟨r, hrP', hrLe⟩ := hP'FinLB A
        ((mem_b3FinSubsetsIn hP'M).mpr ⟨hAM, fun x hx => hC'Sub (hAC' hx), hAFin⟩) ⟨r₀, hr₀P, hr₀Le⟩
      exact ⟨r, hrP', fun x hx => ZFSet.mem_inter.mpr
        ⟨hrLe x hx, ZFSet.pair_mem_prod.mpr ⟨hrP', hC'Sub (hAC' hx)⟩⟩⟩
    · obtain ⟨C, hC𝒞, hpC⟩ := hCov p (hP'SubP hpP')
      obtain ⟨C', hCC', _⟩ := hMapFunc.2 C hC𝒞
      obtain ⟨_, _, _, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hCC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨C', mem_ran.mpr ⟨C, hCC'⟩, h2 p hpC hpP'⟩
  -- Restrict `𝒟` to `𝒟' = { D ∩ P' | D ∈ 𝒟 }`!
  let PP' := TransitiveModel.powersetIn M P'
  have hPP'M : PP' ∈ M := TransitiveModel.powersetIn_mem hP'M
  let mapD := ZFSet.sep (fun pr => ∃ D ∈ 𝒟, ∃ D' ∈ PP', pr = ZFSet.pair D D' ∧
      (∀ x ∈ D', x ∈ D ∧ x ∈ P') ∧ ∀ x ∈ D, x ∈ P' → x ∈ D') (ZFSet.prod 𝒟 PP')
  have hMapDM : mapD ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ D ∈ ρ 1, ∃ D' ∈ ρ 2, ρ 0 = ZFSet.pair D D' ∧
          (∀ x ∈ D', x ∈ D ∧ x ∈ ρ 3) ∧ ∀ x ∈ D, x ∈ ρ 3 → x ∈ D') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
         (PureDelta0.ball 1 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [𝒟, PP', P'] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h𝒟M hPP'M)
  let 𝒟' := ran mapD
  have h𝒟'M : 𝒟' ∈ M := ran_mem hMapDM
  have hMapDFunc : ZFSet.IsFunc 𝒟 𝒟' mapD :=
    ⟨fun z hz => by
      obtain ⟨D, hD, D', _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hD, mem_ran.mpr ⟨D, hz⟩⟩,
     fun D hD => by
      have hDM := TransitiveModel.trans h𝒟M hD
      have hIn : D ∩ P' ∈ PP' := (TransitiveModel.mem_powersetIn hP'M).mpr
        ⟨TransitiveModel.inter_mem hDM hP'M, fun x hx => (ZFSet.mem_inter.mp hx).2⟩
      refine ⟨D ∩ P', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hD, hIn⟩, D, hD, D ∩ P', hIn, rfl,
        fun x hx => ZFSet.mem_inter.mp hx, fun x hx1 hx2 => ZFSet.mem_inter.mpr ⟨hx1, hx2⟩⟩,
        fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_inter.mpr (h1 x hx),
        fun hx => let ⟨a, b⟩ := ZFSet.mem_inter.mp hx; h2 x a b⟩⟩
  have h𝒟'Inj1 : HasInjectionIn M 𝒟' (aleph1In M) :=
    hasInjectionIn_trans h𝒟'M h𝒟M h1M
      (hasInjectionIn_of_hasSurjectionIn h𝒟'M h𝒟M ⟨mapD, hMapDM, hMapDFunc, fun D' hD' =>
        let ⟨D, hDD'⟩ := mem_ran.mp hD'
        ⟨D, (ZFSet.pair_mem_prod.mp (hMapDFunc.1 hDD')).1, hDD'⟩⟩) h𝒟Inj1
  have h𝒟'Dense : ∀ D' ∈ 𝒟', poset'.IsDense D' := fun D' hD' p hpP' => by
    obtain ⟨D, hDD'⟩ := mem_ran.mp hD'
    obtain ⟨_, _, hD𝒟, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hDD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨q, hqP', hqD, hqp⟩ := hP'Dense D hD𝒟 p hpP'
    exact ⟨q, h2 q hqD hqP', ZFSet.mem_inter.mpr ⟨hqp, ZFSet.pair_mem_prod.mpr ⟨hqP', hpP'⟩⟩⟩
  obtain ⟨H', hH'M, hH'Sub, hOneH', _, hH'Dir, hH'Meet⟩ :=
    hMA poset' hSC' hP'Inj1 𝒟' h𝒟'M h𝒟'Inj1 h𝒟'Dense
  -- Take upward closure `H := { q ∈ poset.P | ∃ p ∈ H', p ≤ q }`!
  let H := ZFSet.sep (fun q => ∃ p ∈ H', poset.Le p q) poset.P
  have hHM : H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [H', poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hH'M
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  refine ⟨H, hHM, ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.one, hOneH', poset.le_refl _ poset.one_mem_P⟩,
    fun p hpH q hqP hpq => let ⟨_, r, hrH', hrp⟩ := ZFSet.mem_sep.mp hpH
      ZFSet.mem_sep.mpr ⟨hqP, r, hrH', poset.le_trans hrp hpq⟩,
    fun p hpH q hqH => by
      obtain ⟨_, p', hp'H', hp'p⟩ := ZFSet.mem_sep.mp hpH
      obtain ⟨_, q', hq'H', hq'q⟩ := ZFSet.mem_sep.mp hqH
      obtain ⟨r, hrH', hrp', hrq'⟩ := hH'Dir p' hp'H' q' hq'H'
      have hrP : r ∈ poset.P := hP'SubP (hH'Sub hrH')
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, r, hrH', poset.le_refl r hrP⟩,
        poset.le_trans (ZFSet.mem_inter.mp hrp').1 hp'p,
        poset.le_trans (ZFSet.mem_inter.mp hrq').1 hq'q⟩,
    fun D hD𝒟 => ?_⟩
  obtain ⟨D', hDD', _⟩ := hMapDFunc.2 D hD𝒟
  obtain ⟨p, hpH', hpD'⟩ := hH'Meet D' (mem_ran.mpr ⟨D, hDD'⟩)
  obtain ⟨_, _, _, _, _, hp, h1, _⟩ := ZFSet.mem_sep.mp hDD'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hpP : p ∈ poset.P := hP'SubP (hH'Sub hpH')
  exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, p, hpH', poset.le_refl p hpP⟩, (h1 p hpD').1⟩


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
    have hbEq : b = ∅ := by simp [b, hnr]
    simp [q, hbEq]
  · right; refine ⟨hnr, ?_⟩
    have hbEq : b = zfNat.{u} 1 := by simp [b, hnr]
    simp [q, hbEq]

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
    have hSpec := (pureDelta0_toDefinablePred (M := M) hRaw).reindex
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
