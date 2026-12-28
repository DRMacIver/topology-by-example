/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LargeCardinals.Laver.Evaluation
public import TopologyByExample.Forcing.LargeCardinals.Sentence

/-!
# Formulas for Laver's recursion

Formulas which express in a transitive model the notions used in the construction of a Laver
function: the evaluation of the embedding at `κ`, counterexamples, and the recursive specification
of the function.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `v_t = tc {v_x}`. -/
def ZFFormula.isTcSingletonF (x t : ℕ) : ZFFormula :=
  .and (.mem x t)
    (.and (ball t (ball 0 (.mem 0 (t + 2))))
      (all ((ZFFormula.and (.mem (x + 1) 0) (ball 0 (ball 0 (.mem 0 2)))).imp (subset (t + 1) 0))))

theorem realize_isTcSingletonF {x t : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hxM : ρ x ∈ M) (htM : ρ t ∈ M) :
    Realize M (isTcSingletonF x t) ρ ↔ ρ t = tc ({ρ x} : ZFSet.{u}) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isTcSingletonF, realize_and, realize_and, realize_mem,
    realize_ball_of_transitive hT htM, realize_all]
  constructor
  · rintro ⟨hxt, htTr, hMin⟩
    have hTrans : (ρ t).IsTransitive := fun u hu v hvu => by
      have h1 := htTr u hu
      rw [realize_ball_of_transitive hT (hT htM hu)] at h1
      exact h1 v hvu
    have hSub1 : tc ({ρ x} : ZFSet.{u}) ⊆ ρ t :=
      tc_subset_of_isTransitive (fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hxt) hTrans
    have hTcM : tc ({ρ x} : ZFSet.{u}) ∈ M := tc_mem (TransitiveModel.singleton_mem hxM)
    have hMinTc := hMin (tc ({ρ x} : ZFSet.{u})) hTcM
    rw [realize_imp, realize_and, realize_mem, realize_ball_of_transitive hT hTcM,
      realize_subset hT (by simpa only [envCons_succ] using htM)] at hMinTc
    have hSub2 : ρ t ⊆ tc ({ρ x} : ZFSet.{u}) := hMinTc
      ⟨subset_tc ({ρ x} : ZFSet.{u}) (ZFSet.mem_singleton.mpr rfl), fun u hu => by
        rw [realize_ball_of_transitive hT (hT hTcM hu)]
        intro v hvu; exact isTransitive_tc ({ρ x} : ZFSet.{u}) u hu hvu⟩
    exact ZFSet.ext fun z => ⟨fun hz => hSub2 hz, fun hz => hSub1 hz⟩
  · intro heq
    rw [heq]
    refine ⟨subset_tc _ (ZFSet.mem_singleton.mpr rfl), fun u hu => ?_, fun s hsM => ?_⟩
    · rw [realize_ball_of_transitive hT (hT (heq ▸ htM) hu)]
      intro v hvu
      rw [realize_mem]; simp only [envCons_zero, envCons_succ, heq]
      exact isTransitive_tc _ u hu hvu
    · rw [realize_imp, realize_and, realize_mem, realize_ball_of_transitive hT hsM,
        realize_subset hT (by simpa only [envCons_succ] using (heq ▸ htM))]
      rintro ⟨hxs, hsTr⟩
      have hTr : s.IsTransitive := fun u hu v hvu => by
        have h1 := hsTr u hu
        rw [realize_ball_of_transitive hT (hT hsM hu)] at h1
        exact h1 v hvu
      simp only [envCons_zero, envCons_succ, heq]
      exact tc_subset_of_isTransitive (fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hxs) hTr

/-- `v_h = laverEvalFun M v_α lam v_r` given `v_P = P_α(lam)^M` and `v_V = V_α^M`. -/
def ZFFormula.isLaverEvalFunF (α P V r h : ℕ) : ZFFormula :=
  .and (isFunc P V h)
    (ball P (ball (V + 1) ((pairMemF 1 0 (h + 2)).iff
      (.ex (.and (isInterF 2 (α + 3) 0)
        (.or (.and (.mem 0 (α + 3)) (pairMemF 0 1 (r + 3)))
          (.and (.not (.mem 0 (α + 3))) (isEmpty 1))))))))

theorem realize_isLaverEvalFunF {lam : ZFSet.{u}} {iα iP iV ir ih : ℕ}
    {ρ : ℕ → ZFSet.{u}}
    (hαM : ρ iα ∈ M) (hWα : ZFSet.omega.{u} ∈ ρ iα) (hαOrd : ZFSet.IsOrdinal (ρ iα))
    (hlamM : lam ∈ M)
    (hPDef : ρ iP = pKappaLambdaIn M (ρ iα) lam) (hVDef : ρ iV = vStageIn M (ρ iα))
    (hrM : ρ ir ∈ M) (hrFunc : ZFSet.IsFunc (ρ iα) (vStageIn M (ρ iα)) (ρ ir))
    (hhM : ρ ih ∈ M) :
    Realize M (isLaverEvalFunF iα iP iV ir ih) ρ ↔ ρ ih = laverEvalFun M (ρ iα) lam (ρ ir) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM : ρ iP ∈ M := hPDef ▸ pKappaLambdaIn_mem hαM hlamM
  have hVM : ρ iV ∈ M := hVDef ▸ vStageIn_mem hαM
  have hEvalD := laverEvalFun_mem_funsIn hαM hWα hαOrd hlamM hrM hrFunc
  obtain ⟨_, hEvalF⟩ := (TransitiveModel.mem_funsIn (pKappaLambdaIn_mem hαM hlamM)
    (vStageIn_mem hαM)).mp hEvalD
  rw [isLaverEvalFunF, realize_and, realize_isFunc hT hPM hVM hhM,
    realize_ball_of_transitive hT hPM]
  have hBodyIff : ∀ z ∈ ρ iP, ∀ y ∈ ρ iV,
      Realize M (.ex (.and (isInterF 2 (iα + 3) 0)
        (.or (.and (.mem 0 (iα + 3)) (pairMemF 0 1 (ir + 3)))
          (.and (.not (.mem 0 (iα + 3))) (isEmpty 1))))) (envCons y (envCons z ρ)) ↔
      ZFSet.pair z y ∈ laverEvalFun M (ρ iα) lam (ρ ir) := fun z hzP y hyV => by
    have hzM := hT hPM hzP
    have hyM := hT hVM hyV
    rw [realize_ex]
    constructor
    · rintro ⟨i, hiM, hi⟩
      rw [realize_and, realize_isInterF (by simpa only [envCons_succ, envCons_zero] using hzM) hiM,
        realize_or, realize_and, realize_and, realize_mem, realize_not, realize_mem,
        realize_pairMemF (by simpa only [envCons_succ] using hrM),
        realize_isEmpty hT (by simpa only [envCons_succ, envCons_zero] using hyM)] at hi
      simp only [envCons_zero, envCons_succ] at hi
      obtain ⟨rfl, hor⟩ := hi
      unfold laverEvalFun
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hPDef ▸ hzP, hVDef ▸ hyV⟩,
        z, hPDef ▸ hzP, y, hVDef ▸ hyV, rfl, hor⟩
    · intro hmem
      unfold laverEvalFun at hmem
      obtain ⟨_, _, _, _, _, hp, hor⟩ := ZFSet.mem_sep.mp hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      refine ⟨z ∩ ρ iα, TransitiveModel.inter_mem hzM hαM, ?_⟩
      rw [realize_and, realize_isInterF (by simpa using hzM) (TransitiveModel.inter_mem hzM hαM),
        realize_or, realize_and, realize_and, realize_mem, realize_not, realize_mem,
        realize_pairMemF (by simpa only [envCons_succ] using hrM),
        realize_isEmpty hT (by simpa only [envCons_succ, envCons_zero] using hyM)]
      simp only [envCons_zero, envCons_succ]
      exact ⟨trivial, hor⟩
  constructor
  · rintro ⟨hhF, hiff⟩
    ext p
    constructor
    · intro hph
      obtain ⟨z, hzP, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (hhF.1 hph)
      have h1 := hiff z hzP
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hVM)] at h1
      have h2 := h1 y hyV
      rw [realize_iff, realize_pairMemF (by simpa only [envCons_succ] using hhM)] at h2
      simp only [envCons_zero, envCons_succ] at h2
      exact (hBodyIff z hzP y hyV).mp (h2.mp hph)
    · intro hpE
      obtain ⟨z, hzP, y, hyV, rfl⟩ := ZFSet.mem_prod.mp (hEvalF.1 hpE)
      have h1 := hiff z (hPDef.symm ▸ hzP)
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hVM)] at h1
      have h2 := h1 y (by simpa only [envCons_succ, hVDef] using hyV)
      rw [realize_iff, realize_pairMemF (by simpa only [envCons_succ] using hhM)] at h2
      simp only [envCons_zero, envCons_succ] at h2
      exact h2.mpr ((hBodyIff z (hPDef.symm ▸ hzP) y (hVDef.symm ▸ hyV)).mpr hpE)
  · intro heq
    refine ⟨by rw [heq, hPDef, hVDef]; exact hEvalF, fun z hzP => ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hVM)]
    intro y hyV
    rw [realize_iff, realize_pairMemF (by simpa only [envCons_succ] using hhM)]
    simp only [envCons_zero, envCons_succ, heq]
    exact (hBodyIff z hzP y hyV).symm

/-- `ZFSet.sep (fun z => apply v_h z ∈ apply v_g z) v_P ∈ v_U`. -/
def ZFFormula.ultMemInUF (P U h g : ℕ) : ZFFormula :=
  bex U (ball (P + 1) ((ZFFormula.mem 0 1).iff
    (.ex (.and (pairMemF 1 0 (h + 3)) (.ex (.and (pairMemF 2 0 (g + 4)) (.mem 1 0)))))))

theorem realize_ultMemInUF {iP iU ih ig : ℕ} {V : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hUM : ρ iU ∈ M)
    (hUSub : ∀ A ∈ ρ iU, A ⊆ ρ iP)
    (hhM : ρ ih ∈ M) (hhFunc : ZFSet.IsFunc (ρ iP) V (ρ ih))
    (hgM : ρ ig ∈ M) (hgFunc : ZFSet.IsFunc (ρ iP) V (ρ ig)) :
    Realize M (ultMemInUF iP iU ih ig) ρ ↔
      ZFSet.sep (fun z => apply (ρ ih) z ∈ apply (ρ ig) z) (ρ iP) ∈ ρ iU := by
  have hT := TransitiveModel.trans (M := M)
  rw [ultMemInUF, realize_bex_of_transitive hT hUM]
  constructor
  · rintro ⟨A, hAU, hA⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)] at hA
    have hAEq : A = ZFSet.sep (fun z => apply (ρ ih) z ∈ apply (ρ ig) z) (ρ iP) := by
      ext z; rw [ZFSet.mem_sep]
      constructor
      · intro hzA
        have hzP := hUSub A hAU hzA
        have h1 := hA z hzP
        rw [realize_iff, realize_mem, realize_ex] at h1
        obtain ⟨a, _, ha⟩ := h1.mp hzA
        rw [realize_and, realize_pairMemF (by simpa using hhM), realize_ex] at ha
        obtain ⟨hza, b, _, hb⟩ := ha
        rw [realize_and, realize_pairMemF (by simpa using hgM), realize_mem] at hb
        simp only [envCons_zero, envCons_succ] at hza hb
        rw [apply_eq_of_mem (isFunction_of_isFunc hhFunc) hza,
          apply_eq_of_mem (isFunction_of_isFunc hgFunc) hb.1]
        exact ⟨hzP, hb.2⟩
      · rintro ⟨hzP, hmem⟩
        have h1 := hA z hzP
        rw [realize_iff, realize_mem, realize_ex] at h1
        refine h1.mpr ⟨apply (ρ ih) z, apply_mem hhM (hT hPM hzP), ?_⟩
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hhM), realize_ex]
        refine ⟨pair_apply_mem (isFunction_of_isFunc hhFunc)
          ((dom_eq_of_isFunc hhFunc).symm ▸ hzP),
          apply (ρ ig) z, apply_mem hgM (hT hPM hzP), ?_⟩
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_mem]
        exact ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
          ((dom_eq_of_isFunc hgFunc).symm ▸ hzP), hmem⟩
    exact hAEq ▸ hAU
  · intro hSepU
    refine ⟨ZFSet.sep (fun z => apply (ρ ih) z ∈ apply (ρ ig) z) (ρ iP), hSepU, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hPM)]
    intro z hzP
    rw [realize_iff, realize_mem, realize_ex]
    simp only [envCons_zero, envCons_succ, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, hmem⟩
      refine ⟨apply (ρ ih) z, apply_mem hhM (hT hPM hzP), ?_⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hhM), realize_ex]
      refine ⟨pair_apply_mem (isFunction_of_isFunc hhFunc)
        ((dom_eq_of_isFunc hhFunc).symm ▸ hzP),
        apply (ρ ig) z, apply_mem hgM (hT hPM hzP), ?_⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_mem]
      exact ⟨pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((dom_eq_of_isFunc hgFunc).symm ▸ hzP), hmem⟩
    · rintro ⟨a, _, ha⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hhM), realize_ex] at ha
      obtain ⟨hza, b, _, hb⟩ := ha
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hgM), realize_mem] at hb
      simp only [envCons_zero, envCons_succ] at hza hb
      rw [apply_eq_of_mem (isFunction_of_isFunc hhFunc) hza,
        apply_eq_of_mem (isFunction_of_isFunc hgFunc) hb.1]
      exact ⟨hzP, hb.2⟩

/-- `IsUltCollapseApprox v_P v_U v_D v_pi`. -/
def ZFFormula.isUltCollapseApproxF (P U D pi : ℕ) : ZFFormula :=
  .and (isFunctionF pi)
    (.and (isDomF pi D)
      (ball D (all ((ZFFormula.ex (.and (pairMemF 2 0 (pi + 3)) (.mem 1 0))).iff
        (bex (D + 2) (.and (ultMemInUF (P + 3) (U + 3) 0 2) (pairMemF 0 1 (pi + 3))))))))

theorem realize_isUltCollapseApproxF {iP iU iD ipi : ℕ} {V : ZFSet.{u}} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ iP ∈ M) (hUM : ρ iU ∈ M) (hUSub : ∀ A ∈ ρ iU, A ⊆ ρ iP)
    (hVM : V ∈ M) (hDDef : ρ iD = TransitiveModel.funsIn M (ρ iP) V)
    (hpiM : ρ ipi ∈ M) :
    Realize M (isUltCollapseApproxF iP iU iD ipi) ρ ↔
      IsUltCollapseApprox (ρ iP) (ρ iU) (ρ iD) (ρ ipi) := by
  have hT := TransitiveModel.trans (M := M)
  have hDM : ρ iD ∈ M := hDDef ▸ TransitiveModel.funsIn_mem hPM hVM
  rw [isUltCollapseApproxF, IsUltCollapseApprox, realize_and, realize_and,
    realize_isFunctionF hpiM, realize_isDomF hpiM hDM,
    realize_ball_of_transitive hT hDM]
  refine and_congr_right fun hFn => (and_congr eq_comm Iff.rfl).trans ?_
  refine and_congr_right fun hDom => forall_congr' fun g => imp_congr_right fun hgD => ?_
  have hgF : ZFSet.IsFunc (ρ iP) V g := ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hgD)).2
  have hgM : g ∈ M := hT hDM hgD
  rw [realize_all]
  constructor
  · intro hall w
    constructor
    · intro hwApp
      have hwM : w ∈ M := hT (apply_mem hpiM hgM) hwApp
      have h1 := hall w hwM
      rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hDM)] at h1
      have hLHS : ∃ y ∈ M, Realize M (.and (pairMemF 2 0 (ipi + 3)) (.mem 1 0))
          (envCons y (envCons w (envCons g ρ))) := by
        refine ⟨apply (ρ ipi) g, apply_mem hpiM hgM, ?_⟩
        rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hpiM), realize_mem]
        exact ⟨pair_apply_mem hFn (hDom.symm ▸ hgD), hwApp⟩
      obtain ⟨h, hhD, hh⟩ := h1.mp hLHS
      have hhM : h ∈ M := hT hDM hhD
      have hhF : ZFSet.IsFunc (ρ iP) V h :=
        ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hhD)).2
      rw [realize_and, realize_ultMemInUF (by simpa using hPM) (by simpa using hUM)
        (by simpa using hUSub) hhM hhF hgM hgF, realize_pairMemF (by simpa using hpiM)] at hh
      exact ⟨h, hhD, hh.1, (apply_eq_of_mem hFn hh.2).symm⟩
    · rintro ⟨h, hhD, hUmem, hwEq⟩
      have hhM : h ∈ M := hT hDM hhD
      have hhF : ZFSet.IsFunc (ρ iP) V h :=
        ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hhD)).2
      have hwM : w ∈ M := hwEq ▸ apply_mem hpiM hhM
      have h1 := hall w hwM
      rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hDM)] at h1
      have hRHS : ∃ h ∈ ρ iD, Realize M (.and (ultMemInUF (iP + 3) (iU + 3) 0 2)
          (pairMemF 0 1 (ipi + 3))) (envCons h (envCons w (envCons g ρ))) := by
        refine ⟨h, hhD, ?_⟩
        rw [realize_and, realize_ultMemInUF (by simpa using hPM) (by simpa using hUM)
          (by simpa using hUSub) hhM hhF hgM hgF, realize_pairMemF (by simpa using hpiM)]
        exact ⟨hUmem, hwEq ▸ pair_apply_mem hFn (hDom.symm ▸ hhD)⟩
      obtain ⟨y, _, hy⟩ := h1.mpr hRHS
      rw [realize_and, realize_pairMemF (by simpa using hpiM), realize_mem] at hy
      exact (apply_eq_of_mem hFn hy.1) ▸ hy.2
  · intro hall w hwM
    rw [realize_iff, realize_ex, realize_bex_of_transitive hT (by simpa using hDM)]
    constructor
    · rintro ⟨y, _, hy⟩
      rw [realize_and, realize_pairMemF (by simpa using hpiM), realize_mem] at hy
      have hwApp : w ∈ apply (ρ ipi) g := (apply_eq_of_mem hFn hy.1) ▸ hy.2
      obtain ⟨h, hhD, hUmem, hwEq⟩ := (hall w).mp hwApp
      have hhM : h ∈ M := hT hDM hhD
      have hhF : ZFSet.IsFunc (ρ iP) V h :=
        ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hhD)).2
      refine ⟨h, hhD, ?_⟩
      rw [realize_and, realize_ultMemInUF (by simpa using hPM) (by simpa using hUM)
        (by simpa using hUSub) hhM hhF hgM hgF, realize_pairMemF (by simpa using hpiM)]
      exact ⟨hUmem, hwEq ▸ pair_apply_mem hFn (hDom.symm ▸ hhD)⟩
    · rintro ⟨h, hhD, hh⟩
      have hhM : h ∈ M := hT hDM hhD
      have hhF : ZFSet.IsFunc (ρ iP) V h :=
        ((TransitiveModel.mem_funsIn hPM hVM).mp (hDDef ▸ hhD)).2
      rw [realize_and, realize_ultMemInUF (by simpa using hPM) (by simpa using hUM)
        (by simpa using hUSub) hhM hhF hgM hgF, realize_pairMemF (by simpa using hpiM)] at hh
      have hwApp : w ∈ apply (ρ ipi) g :=
        (hall w).mpr ⟨h, hhD, hh.1, (apply_eq_of_mem hFn hh.2).symm⟩
      refine ⟨apply (ρ ipi) g, apply_mem hpiM hgM, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hpiM), realize_mem]
      exact ⟨pair_apply_mem hFn (hDom.symm ▸ hgD), hwApp⟩

/-- `UltApplyAtKappaEq M v_α v_lam v_U v_r v_x`. -/
def ZFFormula.isUltApplyAtKappaEqF (α lam U r x : ℕ) : ZFFormula :=
  .ex (.and (isPKappaLambdaF (α + 1) (lam + 1) 0)
    (.ex (.and (isVStageF (α + 2) 0)
      (.ex (.and (isFunsInF 2 1 0)
        (bex 0 (.and (isLaverEvalFunF (α + 4) 3 2 (r + 4) 0)
          (.ex (.and (isUltCollapseApproxF 4 (U + 5) 2 0) (pairMemF 1 (x + 5) 0))))))))))

theorem realize_isUltApplyAtKappaEqF {iα ilam iU ir ix : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hαM : ρ iα ∈ M) (hWα : ZFSet.omega.{u} ∈ ρ iα) (hαOrd : ZFSet.IsOrdinal (ρ iα))
    (hlamM : ρ ilam ∈ M) (hUM : ρ iU ∈ M)
    (hUSub : ∀ A ∈ ρ iU, A ⊆ pKappaLambdaIn M (ρ iα) (ρ ilam))
    (hrM : ρ ir ∈ M) (hrFunc : ZFSet.IsFunc (ρ iα) (vStageIn M (ρ iα)) (ρ ir)) :
    Realize M (isUltApplyAtKappaEqF iα ilam iU ir ix) ρ ↔
      UltApplyAtKappaEq M (ρ iα) (ρ ilam) (ρ iU) (ρ ir) (ρ ix) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM := pKappaLambdaIn_mem (M := M) hαM hlamM
  have hVM := vStageIn_mem (M := M) hαM
  have hDM := TransitiveModel.funsIn_mem hPM hVM
  rw [isUltApplyAtKappaEqF, UltApplyAtKappaEq]
  constructor
  · rintro ⟨P, hPM', hP, V, hVM', hV, D, hDM', hD, hRest⟩
    rw [realize_isPKappaLambdaF (by simpa using hαM) (by simpa using hlamM) hPM'] at hP
    rw [realize_isVStageF (by simpa using hαM) (by simpa using hαOrd) hVM'] at hV
    rw [realize_isFunsInF (by simpa using hPM') (by simpa using hVM') hDM'] at hD
    simp only [envCons_zero, envCons_succ] at hP hV hD
    rw [realize_bex_of_transitive hT hDM'] at hRest
    obtain ⟨h, hhD, hEval, π, hπM, hApprox, hPair⟩ := hRest
    rw [realize_isLaverEvalFunF (by simpa using hαM) (by simpa using hWα) (by simpa using hαOrd)
      hlamM (by simpa using hP) (by simpa using hV) (by simpa using hrM) (by simpa using hrFunc)
      (hT hDM' hhD)] at hEval
    rw [realize_isUltCollapseApproxF (by simpa using hPM') (by simpa using hUM)
      (by simpa [hP] using hUSub) hVM' (by simpa using hD) hπM] at hApprox
    rw [realize_pairMemF hπM] at hPair
    simp only [envCons_zero, envCons_succ] at hEval hApprox hPair
    rw [hD, hP, hV] at hApprox
    rw [hEval] at hPair
    exact ⟨π, hπM, hApprox, hPair⟩
  · rintro ⟨π, hπM, hπ, hPair⟩
    have hEvalD := laverEvalFun_mem_funsIn hαM hWα hαOrd hlamM hrM hrFunc
    refine ⟨pKappaLambdaIn M (ρ iα) (ρ ilam), hPM,
      (realize_isPKappaLambdaF (by simpa using hαM) (by simpa using hlamM) hPM).mpr rfl,
      vStageIn M (ρ iα), hVM,
      (realize_isVStageF (by simpa using hαM) (by simpa using hαOrd) hVM).mpr rfl,
      TransitiveModel.funsIn M (pKappaLambdaIn M (ρ iα) (ρ ilam)) (vStageIn M (ρ iα)), hDM,
      (realize_isFunsInF (by simpa using hPM) (by simpa using hVM) hDM).mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT hDM]
    refine ⟨laverEvalFun M (ρ iα) (ρ ilam) (ρ ir), hEvalD,
      (realize_isLaverEvalFunF (by simpa using hαM) (by simpa using hWα) (by simpa using hαOrd)
        hlamM rfl rfl (by simpa using hrM) (by simpa using hrFunc)
        (hT hDM hEvalD)).mpr rfl,
      π, hπM, ?_, ?_⟩
    · rw [realize_isUltCollapseApproxF (by simpa using hPM) (by simpa using hUM)
        (by simpa only [envCons_succ, envCons_zero] using hUSub) hVM rfl hπM]
      exact hπ
    · rw [realize_pairMemF hπM]; exact hPair

/-- `IsLaverCounterexampleIn M v_α v_r v_lam v_x`. -/
def ZFFormula.isLaverCounterexampleF (α r lam x : ℕ) : ZFFormula :=
  .and (.ex (.and (isTcSingletonF (x + 1) 0) (hasInjectionF 0 (lam + 1))))
    (.not (.ex (.and (isPKappaLambdaF (α + 1) (lam + 1) 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isNormalFineKappaCompleteUltrafilterF (α + 3) (lam + 3) 2 1 0)
          (isUltApplyAtKappaEqF (α + 3) (lam + 3) 0 (r + 3) (x + 3)))))))))

theorem realize_isLaverCounterexampleF {iα ir ilam ix : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hαM : ρ iα ∈ M) (hWα : ZFSet.omega.{u} ∈ ρ iα) (hαOrd : ZFSet.IsOrdinal (ρ iα))
    (hrM : ρ ir ∈ M) (hrFunc : ZFSet.IsFunc (ρ iα) (vStageIn M (ρ iα)) (ρ ir))
    (hlamM : ρ ilam ∈ M) (hxM : ρ ix ∈ M) :
    Realize M (isLaverCounterexampleF iα ir ilam ix) ρ ↔
      IsLaverCounterexampleIn M (ρ iα) (ρ ir) (ρ ilam) (ρ ix) := by
  have hT := TransitiveModel.trans (M := M)
  have hPM := pKappaLambdaIn_mem (M := M) hαM hlamM
  have hQM := TransitiveModel.powersetIn_mem hPM
  rw [isLaverCounterexampleF, IsLaverCounterexampleIn, realize_and, realize_ex, realize_not]
  refine and_congr ?_ (not_congr ?_)
  · constructor
    · rintro ⟨t, htM, ht, hInj⟩
      rw [realize_isTcSingletonF (by simpa only [envCons_succ] using hxM) htM] at ht
      rw [realize_hasInjectionF hT htM (by simpa only [envCons_succ] using hlamM)] at hInj
      exact ht ▸ hInj
    · intro hInj
      have hTcM := tc_mem (TransitiveModel.singleton_mem hxM)
      exact ⟨tc ({ρ ix} : ZFSet.{u}), hTcM,
        (realize_isTcSingletonF (by simpa only [envCons_succ] using hxM) hTcM).mpr rfl,
        (realize_hasInjectionF hT hTcM (by simpa only [envCons_succ] using hlamM)).mpr hInj⟩
  · constructor
    · rintro ⟨P, hPM', hP, Q, hQM', hQ, U, hUM, hU, hApp⟩
      rw [realize_isPKappaLambdaF (by simpa using hαM) (by simpa using hlamM) hPM'] at hP
      rw [realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hPM') hQM'] at hQ
      simp only [envCons_zero, envCons_succ] at hP hQ
      rw [realize_isNormalFineKappaCompleteUltrafilterF (by simpa using hαM) (by simpa using hlamM)
        hUM (by simpa using hP) (by simpa [hP] using hQ)] at hU
      have hUSub : ∀ A ∈ U, A ⊆ pKappaLambdaIn M (ρ iα) (ρ ilam) := fun A hA =>
        ((TransitiveModel.mem_powersetIn hPM).mp (hU.subset_powerset hA)).2
      rw [realize_isUltApplyAtKappaEqF (by simpa using hαM) (by simpa using hWα)
        (by simpa using hαOrd) (by simpa using hlamM) hUM (by simpa using hUSub)
        (by simpa using hrM) (by simpa using hrFunc)] at hApp
      exact ⟨U, hU, hApp⟩
    · rintro ⟨U, hU, hApp⟩
      have hUSub : ∀ A ∈ U, A ⊆ pKappaLambdaIn M (ρ iα) (ρ ilam) := fun A hA =>
        ((TransitiveModel.mem_powersetIn hPM).mp (hU.subset_powerset hA)).2
      refine ⟨pKappaLambdaIn M (ρ iα) (ρ ilam), hPM,
        (realize_isPKappaLambdaF (by simpa using hαM) (by simpa using hlamM) hPM).mpr rfl,
        TransitiveModel.powersetIn M (pKappaLambdaIn M (ρ iα) (ρ ilam)), hQM,
        (realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hPM) hQM).mpr rfl,
        U, hU.mem,
        (realize_isNormalFineKappaCompleteUltrafilterF (by simpa using hαM) (by simpa using hlamM)
          hU.mem rfl rfl).mpr hU,
        (realize_isUltApplyAtKappaEqF (by simpa using hαM) (by simpa using hWα)
          (by simpa using hαOrd) (by simpa using hlamM) hU.mem (by simpa using hUSub)
          (by simpa using hrM) (by simpa using hrFunc)).mpr hApp⟩

/-- First-order specification of Laver's candidate function `v_f` on `v_κ`. -/
def ZFFormula.isLaverSpecF (f κ : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isVStageF (κ + 2) 0)
      (.and (isFunc (κ + 2) 0 (f + 2))
        (ball (κ + 2)
          ((ZFFormula.and (.mem 2 0) (ZFFormula.isCardInF 0)).imp
            (all ((isVStageF 1 0).imp
              (all ((isRestrictF (f + 5) 2 0).imp
                ((isFunc 2 1 0).imp
                  ((bex (κ + 5) (.and (isOrdinal 0)
                    (.and (subset 3 0)
                      (bex 4 (isLaverCounterexampleF 4 2 1 0))))).imp
                    (bex (κ + 5) (.and (isOrdinal 0)
                      (.and (subset 3 0)
                        (.and (ball 0 ((subset 4 0).imp
                          (.not (bex 5 (isLaverCounterexampleF 5 3 1 0)))))
                          (bex 4 (.and (pairMemF 4 0 (f + 7))
                            (isLaverCounterexampleF 4 2 1 0)))))))))))))))))))

theorem realize_isLaverSpecF {f κ : ZFSet.{u}}
    (hfM : f ∈ M) (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ) :
    Realize M (isLaverSpecF 0 1) (fun | 0 => f | _ => κ) ↔
      ZFSet.IsFunc κ (vStageIn M κ) f ∧
      ∀ α ∈ κ, ZFSet.omega.{u} ∈ α → IsCardinalIn M α →
        ZFSet.IsFunc α (vStageIn M α) (restrict f α) →
        (∃ lam ∈ κ, ZFSet.IsOrdinal lam ∧ α ⊆ lam ∧
          ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α (restrict f α) lam x) →
        ∃ lam₁ ∈ κ, ZFSet.IsOrdinal lam₁ ∧ α ⊆ lam₁ ∧
          (∀ lam' ∈ lam₁, α ⊆ lam' →
            ¬ ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α (restrict f α) lam' x) ∧
          ∃ y ∈ vStageIn M κ, ZFSet.pair α y ∈ f ∧
            IsLaverCounterexampleIn M α (restrict f α) lam₁ y := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hVkM : vStageIn M κ ∈ M := vStageIn_mem hκM
  let ρ : ℕ → ZFSet.{u} := fun | 0 => f | _ => κ
  have hCeBex : ∀ (α Vα r lam : ZFSet.{u}), α ∈ M → ZFSet.omega.{u} ∈ α → ZFSet.IsOrdinal α →
      r ∈ M → ZFSet.IsFunc α (vStageIn M α) r → lam ∈ M →
      (Realize M (bex 4 (isLaverCounterexampleF 4 2 1 0))
        (envCons lam (envCons r (envCons Vα (envCons α (envCons (vStageIn M κ)
          (envCons ZFSet.omega.{u} ρ)))))) ↔
       ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam x) := by
    intro α Vα r lam hαM hWα hαOrd hrM hrFunc hlamM
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hVkM)]
    refine exists_congr fun x => and_congr_right fun hxVk => ?_
    exact realize_isLaverCounterexampleF (by simpa using hαM) (by simpa using hWα)
      (by simpa using hαOrd) (by simpa using hrM) (by simpa using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlamM) (hT hVkM hxVk)
  have hCeBex7 : ∀ (α Vα r lam₁ lam' : ZFSet.{u}), α ∈ M → ZFSet.omega.{u} ∈ α →
      ZFSet.IsOrdinal α → r ∈ M → ZFSet.IsFunc α (vStageIn M α) r → lam' ∈ M →
      (Realize M (bex 5 (isLaverCounterexampleF 5 3 1 0))
        (envCons lam' (envCons lam₁ (envCons r (envCons Vα (envCons α
          (envCons (vStageIn M κ) (envCons ZFSet.omega.{u} ρ))))))) ↔
       ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α r lam' x) := by
    intro α Vα r lam₁ lam' hαM hWα hαOrd hrM hrFunc hlam'M
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hVkM)]
    refine exists_congr fun x => and_congr_right fun hxVk => ?_
    exact realize_isLaverCounterexampleF (by simpa using hαM) (by simpa using hWα)
      (by simpa using hαOrd) (by simpa using hrM) (by simpa using hrFunc)
      (by simpa only [envCons_succ, envCons_zero] using hlam'M) (hT hVkM hxVk)
  change Realize M (isLaverSpecF 0 1) ρ ↔ _
  rw [isLaverSpecF, realize_ex]
  constructor
  · rintro ⟨w, hwM, hw, Vk, hVkM', hVk, hfFunc, hall⟩
    rw [realize_isOmega_iff hT hwM] at hw; subst hw
    rw [realize_isVStageF (by simpa [ρ] using hκM) (by simpa [ρ] using hκOrd) hVkM'] at hVk
    simp only [envCons_zero, envCons_succ, ρ] at hVk; subst hVk
    rw [realize_isFunc hT (by simpa [ρ] using hκM) hVkM (by simpa [ρ] using hfM)] at hfFunc
    rw [realize_ball_of_transitive hT (by simpa [ρ] using hκM)] at hall
    refine ⟨hfFunc, fun α hακ hWα hαCard hrFunc hEx => ?_⟩
    have hαM := hT hκM hακ
    have h1 := hall α hακ
    rw [realize_imp, realize_and, realize_mem, realize_isCardInF hαM, realize_all] at h1
    have h2 := h1 ⟨hWα, hαCard⟩ (vStageIn M α) (vStageIn_mem hαM)
    rw [realize_imp, realize_isVStageF (by simpa using hαM) (by simpa using hαCard.1)
      (vStageIn_mem hαM), realize_all] at h2
    have hrM : restrict f α ∈ M := restrict_mem hfM hαM
    have h3 := h2 rfl (restrict f α) hrM
    rw [realize_imp, realize_isRestrictF (by simpa [ρ] using hfM) (by simpa using hαM) hrM,
      realize_imp, realize_isFunc hT (by simpa using hαM) (by simpa using vStageIn_mem hαM) hrM,
      realize_imp, realize_bex_of_transitive hT (by simpa [ρ] using hκM),
      realize_bex_of_transitive hT (by simpa only [Nat.reduceAdd, envCons_succ, ρ] using hκM)] at h3
    have hExF : ∃ lam ∈ κ, Realize M (.and (isOrdinal 0) (.and (subset 3 0)
        (bex 4 (isLaverCounterexampleF 4 2 1 0))))
        (envCons lam (envCons (restrict f α) (envCons (vStageIn M α)
          (envCons α (envCons (vStageIn M κ) (envCons ZFSet.omega.{u} ρ)))))) := by
      obtain ⟨lam, hlamκ, hlamOrd, hαlam, hce⟩ := hEx
      refine ⟨lam, hlamκ, ?_⟩
      rw [realize_and, realize_and, realize_isOrdinal hT (hT hκM hlamκ),
        realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hαM),
        hCeBex α (vStageIn M α) (restrict f α) lam hαM hWα hαCard.1 hrM hrFunc (hT hκM hlamκ)]
      exact ⟨hlamOrd, hαlam, hce⟩
    obtain ⟨lam₁, hlam₁κ, hlam₁⟩ := h3 rfl hrFunc hExF
    have hlam₁M := hT hκM hlam₁κ
    rw [realize_and, realize_and, realize_and, realize_isOrdinal hT hlam₁M,
      realize_subset hT (by simpa using hαM), realize_ball_of_transitive hT hlam₁M,
      realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hVkM)] at hlam₁
    obtain ⟨hlam₁Ord, hαlam₁, hMin, y, hyVk, hy⟩ := hlam₁
    rw [realize_and, realize_pairMemF (by simpa only [zero_add, envCons_succ, ρ] using hfM),
      realize_isLaverCounterexampleF (by simpa using hαM) (by simpa using hWα)
        (by simpa using hαCard.1) (by simpa using hrM) (by simpa using hrFunc)
        (by simpa only [envCons_succ, envCons_zero] using hlam₁M) (hT hVkM hyVk)] at hy
    refine ⟨lam₁, hlam₁κ, hlam₁Ord, hαlam₁, fun lam' hlam' hαlam' => ?_, y, hyVk, hy⟩
    have hm := hMin lam' hlam'
    rw [realize_imp, realize_subset hT (by simpa using hαM), realize_not,
      hCeBex7 α (vStageIn M α) (restrict f α) lam₁ lam' hαM hWα hαCard.1 hrM hrFunc
        (hT hlam₁M hlam')] at hm
    exact hm hαlam'
  · rintro ⟨hfFunc, hall⟩
    refine ⟨ZFSet.omega.{u}, hW, (realize_isOmega_iff hT hW).mpr rfl,
      vStageIn M κ, hVkM, (realize_isVStageF (by simpa [ρ] using hκM)
        (by simpa only [Nat.reduceAdd, envCons_succ, ρ] using hκOrd) hVkM).mpr rfl,
      (realize_isFunc hT (by simpa [ρ] using hκM) hVkM (by simpa [ρ] using hfM)).mpr hfFunc, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [Nat.reduceAdd, envCons_succ, ρ] using hκM)]
    intro α hακ
    have hαM := hT hκM hακ
    rw [realize_imp, realize_and, realize_mem, realize_isCardInF hαM, realize_all]
    rintro ⟨hWα, hαCard⟩ Vα hVαM
    rw [realize_imp, realize_isVStageF (by simpa using hαM) (by simpa using hαCard.1) hVαM,
      realize_all]
    intro hVαEq r hrM
    simp only [envCons_zero, envCons_succ] at hVαEq; subst hVαEq
    rw [realize_imp, realize_isRestrictF (by simpa [ρ] using hfM) (by simpa using hαM) hrM,
      realize_imp, realize_isFunc hT (by simpa using hαM) (by simpa using vStageIn_mem hαM) hrM,
      realize_imp, realize_bex_of_transitive hT (by simpa [ρ] using hκM),
      realize_bex_of_transitive hT (by simpa only [Nat.reduceAdd, envCons_succ, ρ] using hκM)]
    intro hrEq hrFunc hExF
    simp only [envCons_zero, envCons_succ, ρ] at hrEq; subst hrEq
    have hEx : ∃ lam ∈ κ, ZFSet.IsOrdinal lam ∧ α ⊆ lam ∧
        ∃ x ∈ vStageIn M κ, IsLaverCounterexampleIn M α (restrict f α) lam x := by
      obtain ⟨lam, hlamκ, hlam⟩ := hExF
      rw [realize_and, realize_and, realize_isOrdinal hT (hT hκM hlamκ),
        realize_subset hT (by simpa only [envCons_succ, envCons_zero] using hαM),
        hCeBex α (vStageIn M α) (restrict f α) lam hαM hWα hαCard.1 hrM hrFunc
          (hT hκM hlamκ)] at hlam
      exact ⟨lam, hlamκ, hlam⟩
    obtain ⟨lam₁, hlam₁κ, hlam₁Ord, hαlam₁, hMin, y, hyVk, hyp, hyCe⟩ :=
      hall α hακ hWα hαCard hrFunc hEx
    have hlam₁M := hT hκM hlam₁κ
    refine ⟨lam₁, hlam₁κ, ?_⟩
    rw [realize_and, realize_and, realize_and, realize_isOrdinal hT hlam₁M,
      realize_subset hT (by simpa using hαM), realize_ball_of_transitive hT hlam₁M,
      realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hVkM)]
    refine ⟨hlam₁Ord, hαlam₁, fun lam' hlam' => ?_, y, hyVk, ?_⟩
    · rw [realize_imp, realize_subset hT (by simpa using hαM), realize_not,
        hCeBex7 α (vStageIn M α) (restrict f α) lam₁ lam' hαM hWα hαCard.1 hrM hrFunc
          (hT hlam₁M hlam')]
      exact hMin lam' hlam'
    · rw [realize_and, realize_pairMemF (by simpa only [zero_add, envCons_succ, ρ] using hfM),
        realize_isLaverCounterexampleF (by simpa using hαM) (by simpa using hWα)
          (by simpa using hαCard.1) (by simpa using hrM) (by simpa using hrFunc)
          (by simpa only [envCons_succ, envCons_zero] using hlam₁M) (hT hVkM hyVk)]
      exact ⟨hyp, hyCe⟩

end TopologyByExample.Forcing
