/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.BoundingStep
public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import all TopologyByExample.Forcing.FSRandom.TreeSpec
import all TopologyByExample.Forcing.FSRandom.Spec
import all TopologyByExample.Forcing.FSRandom.Exhaust
import all TopologyByExample.Forcing.FSRandom.BoundingStep

/-!
# Skolem Closure Helpers for Bounding Number `𝔟 = ℵ₁` in FS-Iterated Random Forcing

This module constructs the countable Skolem closure machinery used by `FSRandom/Bounding.lean`
to prove `𝔟 = ℵ₁` in the length-`ω₂` finite-support iteration of single-real random forcing:

- `fsRnd_exists_global_predenseName`: converts any `g ∈ omegaFunsIn M[G]` into a globally predense
  countable `P_{ω₂}`-name `U₀ ∈ M` agreeing with `g` on `G`.
- `fsRndSkolemStep` and `definable3_fsRndSkolemStep`: definable `ω`-recursion step closing a
  countable set of predense names `(α, U)` under limit support reduction (`fsRndSkolem_L1`),
  limit cofinal projection (`fsRndSkolem_L2`), and successor `(3/4)`-cylinder covering
  (`fsRndSkolem_Succ`).
- `fsRnd_exists_diag_fun`: diagonalizes a countable set of stage-`0` names by a single
  ground-model function `f ∈ omegaFunsIn M`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

section FSRandomBoundingMain

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Ground-Model Reals Stay Unbounded (`𝔟 = ℵ₁`) -/

/-- Subhelper: membership of the fiber family `Fam` in `M`. -/
private theorem fsRnd_global_fam_mem {P F₀ Abad : ZFSet.{u}}
    (hPM : P ∈ M) (hF₀M : F₀ ∈ M)
    (hF₀Func : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M P) F₀)
    (hAbadM : Abad ∈ M) :
    let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) P
    ZFSet.sep (fun Y => ∃ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      Y = ZFSet.sep (fun pr => ∃ r ∈ P, pr = ZFSet.pair mk r ∧
        (r ∈ apply F₀ mk ∨ (∃ m ∈ ZFSet.omega.{u}, mk = ZFSet.pair m ∅ ∧ r ∈ Abad))) Cont)
      (TransitiveModel.powersetIn M Cont) ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) P
  have hContM : Cont ∈ M := TransitiveModel.prod_mem hWW hPM
  have hRanF₀M := ran_mem hF₀M
  have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ mk ∈ σ 1,
        (∀ pr ∈ σ 0, ∃ r ∈ σ 2, pr = ZFSet.pair mk r ∧
          ((∃ A ∈ σ 3, ZFSet.pair mk A ∈ σ 4 ∧ r ∈ A) ∨
           (∃ m ∈ σ 5, mk = ZFSet.pair m (σ 6) ∧ r ∈ σ 7))) ∧
        (∀ r ∈ σ 2, ((∃ A ∈ σ 3, ZFSet.pair mk A ∈ σ 4 ∧ r ∈ A) ∨
           (∃ m ∈ σ 5, mk = ZFSet.pair m (σ 6) ∧ r ∈ σ 7)) → ZFSet.pair mk r ∈ σ 0)) := by
    let hC1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        (∃ A ∈ τ 6, ZFSet.pair (τ 2) A ∈ τ 7 ∧ τ 0 ∈ A) ∨
        (∃ m ∈ τ 8, τ 2 = ZFSet.pair m (τ 9) ∧ τ 0 ∈ τ 10)) :=
      (PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 8).and (PureDelta0.mem 1 0))).or
       (PureDelta0.bex 8 ((PureDelta0.isPair 0 10 3).and (PureDelta0.mem 1 11)))
    let hC2 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        (∃ A ∈ τ 5, ZFSet.pair (τ 1) A ∈ τ 6 ∧ τ 0 ∈ A) ∨
        (∃ m ∈ τ 7, τ 1 = ZFSet.pair m (τ 8) ∧ τ 0 ∈ τ 9)) :=
      (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0))).or
       (PureDelta0.bex 7 ((PureDelta0.isPair 0 9 2).and (PureDelta0.mem 1 10)))
    exact PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 4
      ((PureDelta0.isPair 2 0 1).and hC1))).and
      (PureDelta0.ball 3 (hC2.imp (PureDelta0.pair_mem 1 0 2))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    P, ran F₀, F₀, ZFSet.omega.{u}, (∅ : ZFSet.{u}), Abad] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hWW
      · exact hPM
      · exact hRanF₀M
      · exact hF₀M
      · exact hW
      · exact TransitiveModel.empty_mem M
      · exact hAbadM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun mk => and_congr_right fun hmk => ?_
    have hPair := pair_apply_mem (isFunction_of_isFunc hF₀Func)
      ((dom_eq_of_isFunc hF₀Func).symm ▸ hmk)
    have hAIff : ∀ r, (∃ A ∈ ran F₀, ZFSet.pair mk A ∈ F₀ ∧ r ∈ A) ↔ r ∈ apply F₀ mk :=
      fun r => ⟨fun ⟨A, _, hA, hr⟩ => (apply_eq_of_mem (isFunction_of_isFunc hF₀Func) hA) ▸ hr,
        fun hr => ⟨apply F₀ mk, mem_ran.mpr ⟨_, hPair⟩, hPair, hr⟩⟩
    constructor
    · rintro ⟨h1, h2⟩; ext pr; simp only [ZFSet.mem_sep]; constructor
      · intro hpr; obtain ⟨r, hrP, rfl, hOr⟩ := h1 pr hpr
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hmk, hrP⟩, r, hrP, rfl, hOr.imp (hAIff r).mp id⟩
      · rintro ⟨_, r, hrP, rfl, hOr⟩; exact h2 r hrP (hOr.imp (hAIff r).mpr id)
    · intro hEq; rw [hEq]; refine ⟨fun pr hpr => ?_, fun r hrP hOr => ?_⟩
      · obtain ⟨_, r, hrP, rfl, hOr⟩ := ZFSet.mem_sep.mp hpr
        exact ⟨r, hrP, rfl, hOr.imp (hAIff r).mpr id⟩
      · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmk, hrP⟩, r, hrP, rfl,
          hOr.imp (hAIff r).mp id⟩) (TransitiveModel.powersetIn_mem hContM)

/-- Helper: a countable union of countable `P`-fibers indexed by `ω × ω` is countable in `M`. -/
private theorem fsRnd_global_predenseName_countable {P F₀ Abad U₀ : ZFSet.{u}}
    (hPM : P ∈ M) (hF₀M : F₀ ∈ M)
    (hF₀Func : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M P) F₀)
    (hF₀Cnt : ∀ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, IsCountableIn M (apply F₀ mk))
    (hAbadM : Abad ∈ M) (hAbadCnt : IsCountableIn M Abad)
    (hU₀Eq : U₀ = ZFSet.sep (fun pr => ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ P,
        pr = ZFSet.pair (ZFSet.pair m k) r ∧
        (r ∈ apply F₀ (ZFSet.pair m k) ∨ (k = ∅ ∧ r ∈ Abad)))
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) P)) :
    IsCountableIn M U₀ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) P
  have hContM : Cont ∈ M := TransitiveModel.prod_mem hWW hPM
  let Fiber (mk : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun pr => ∃ r ∈ P, pr = ZFSet.pair mk r ∧
      (r ∈ apply F₀ mk ∨ (∃ m ∈ ZFSet.omega.{u}, mk = ZFSet.pair m ∅ ∧ r ∈ Abad))) Cont
  have hFibMem : ∀ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, Fiber mk ∈ M := fun mk hmk => by
    have hFmkM : apply F₀ mk ∈ M := apply_mem hF₀M (hTrans hWW hmk)
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ r ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) r ∧
          (r ∈ ρ 3 ∨ ∃ m ∈ ρ 4, ρ 2 = ZFSet.pair m (ρ 5) ∧ r ∈ ρ 6)) :=
      PureDelta0.bex 1 ((PureDelta0.isPair 3 0 1).and
        ((PureDelta0.mem 0 4).or
          (PureDelta0.bex 5 ((PureDelta0.isPair 0 7 4).and (PureDelta0.mem 1 8)))))
    have hD1 := hRaw.toDefinable1 (M := M) [P, mk, apply F₀ mk, ZFSet.omega.{u},
      (∅ : ZFSet.{u}), Abad] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hPM
        · exact hTrans hWW hmk
        · exact hFmkM
        · exact hW
        · exact TransitiveModel.empty_mem M
        · exact hAbadM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hContM
  let Fam := ZFSet.sep (fun Y => ∃ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    Y = Fiber mk) (TransitiveModel.powersetIn M Cont)
  have hRanF₀M := ran_mem hF₀M
  have hFamM : Fam ∈ M := fsRnd_global_fam_mem hPM hF₀M hF₀Func hAbadM
  have hFamCnt : IsCountableIn M Fam := by
    let surj := ZFSet.sep (fun pr => ∃ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      ∃ Y ∈ Fam, pr = ZFSet.pair mk Y ∧ Y = Fiber mk)
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) Fam)
    have hSurjM : surj ∈ M := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ mk ∈ σ 1, ∃ Y ∈ σ 2, σ 0 = ZFSet.pair mk Y ∧
            (∀ pr ∈ Y, ∃ r ∈ σ 3, pr = ZFSet.pair mk r ∧
              ((∃ A ∈ σ 4, ZFSet.pair mk A ∈ σ 5 ∧ r ∈ A) ∨
               (∃ m ∈ σ 6, mk = ZFSet.pair m (σ 7) ∧ r ∈ σ 8))) ∧
            (∀ r ∈ σ 3, ((∃ A ∈ σ 4, ZFSet.pair mk A ∈ σ 5 ∧ r ∈ A) ∨
               (∃ m ∈ σ 6, mk = ZFSet.pair m (σ 7) ∧ r ∈ σ 8)) → ZFSet.pair mk r ∈ Y)) := by
        let hC1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            (∃ A ∈ τ 8, ZFSet.pair (τ 3) A ∈ τ 9 ∧ τ 0 ∈ A) ∨
            (∃ m ∈ τ 10, τ 3 = ZFSet.pair m (τ 11) ∧ τ 0 ∈ τ 12)) :=
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 4 0 10).and (PureDelta0.mem 1 0))).or
           (PureDelta0.bex 10 ((PureDelta0.isPair 0 12 4).and (PureDelta0.mem 1 13)))
        let hC2 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            (∃ A ∈ τ 7, ZFSet.pair (τ 2) A ∈ τ 8 ∧ τ 0 ∈ A) ∨
            (∃ m ∈ τ 9, τ 2 = ZFSet.pair m (τ 10) ∧ τ 0 ∈ τ 11)) :=
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 3 0 9).and (PureDelta0.mem 1 0))).or
           (PureDelta0.bex 9 ((PureDelta0.isPair 0 11 3).and (PureDelta0.mem 1 12)))
        exact PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.bex 6 ((PureDelta0.isPair 3 0 1).and hC1))).and
           (PureDelta0.ball 5 (hC2.imp (PureDelta0.pair_mem 2 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        Fam, P, ran F₀, F₀, ZFSet.omega.{u}, (∅ : ZFSet.{u}), Abad] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hWW
          · exact hFamM
          · exact hPM
          · exact hRanF₀M
          · exact hF₀M
          · exact hW
          · exact TransitiveModel.empty_mem M
          · exact hAbadM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun mk => and_congr_right fun hmk => exists_congr fun Y =>
          and_congr_right fun _ => and_congr_right fun _ => ?_
        have hPair := pair_apply_mem (isFunction_of_isFunc hF₀Func)
          ((dom_eq_of_isFunc hF₀Func).symm ▸ hmk)
        have hAIff : ∀ r, (∃ A ∈ ran F₀, ZFSet.pair mk A ∈ F₀ ∧ r ∈ A) ↔ r ∈ apply F₀ mk :=
          fun r => ⟨fun ⟨A, _, hA, hr⟩ => (apply_eq_of_mem (isFunction_of_isFunc hF₀Func) hA) ▸ hr,
            fun hr => ⟨apply F₀ mk, mem_ran.mpr ⟨_, hPair⟩, hPair, hr⟩⟩
        constructor
        · rintro ⟨h1, h2⟩; ext pr; simp only [Fiber, ZFSet.mem_sep]; constructor
          · intro hpr; obtain ⟨r, hrP, rfl, hOr⟩ := h1 pr hpr
            exact ⟨ZFSet.pair_mem_prod.mpr ⟨hmk, hrP⟩, r, hrP, rfl, hOr.imp (hAIff r).mp id⟩
          · rintro ⟨_, r, hrP, rfl, hOr⟩; exact h2 r hrP (hOr.imp (hAIff r).mpr id)
        · intro hEq; rw [hEq]; refine ⟨fun pr hpr => ?_, fun r hrP hOr => ?_⟩
          · obtain ⟨_, r, hrP, rfl, hOr⟩ := ZFSet.mem_sep.mp hpr
            exact ⟨r, hrP, rfl, hOr.imp (hAIff r).mpr id⟩
          · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmk, hrP⟩, r, hrP, rfl,
              hOr.imp (hAIff r).mp id⟩) (TransitiveModel.prod_mem hWW hFamM)
    exact hasInjectionIn_trans hFamM hWW hW (hasInjectionIn_of_hasSurjectionIn hFamM hWW
      ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun mk hmk => by
        have hFM : Fiber mk ∈ Fam := ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn hContM).mpr ⟨hFibMem mk hmk, ZFSet.sep_subset⟩,
            mk, hmk, rfl⟩
        refine ⟨Fiber mk, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmk, hFM⟩, mk, hmk,
          Fiber mk, hFM, rfl, rfl⟩, fun Y hY => ?_⟩
        obtain ⟨_, _, _, _, _, hP, hE⟩ := ZFSet.mem_sep.mp hY
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact hE⟩, fun Y hY => by
        obtain ⟨_, mk, hmk, rfl⟩ := ZFSet.mem_sep.mp hY
        exact ⟨mk, hmk, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmk, hY⟩, mk, hmk, _, hY,
          rfl, rfl⟩⟩⟩) hasInjectionIn_omega_prod_omega
  have hU₀SUnion : U₀ = ZFSet.sUnion Fam := by
    rw [hU₀Eq]; ext pr; rw [ZFSet.mem_sUnion]; constructor
    · intro hpr
      obtain ⟨hprC, m, hmW, k, hkW, r, hrP, rfl, hOr⟩ := ZFSet.mem_sep.mp hpr
      have hmk := ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩
      exact ⟨Fiber (ZFSet.pair m k), ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hContM).mpr ⟨hFibMem _ hmk, ZFSet.sep_subset⟩, _, hmk,
          rfl⟩, ZFSet.mem_sep.mpr ⟨hprC, r, hrP, rfl,
            hOr.imp id fun ⟨hk0, hrA⟩ => ⟨m, hmW, hk0 ▸ rfl, hrA⟩⟩⟩
    · rintro ⟨Y, hYF, hprY⟩
      obtain ⟨_, mk, hmk, rfl⟩ := ZFSet.mem_sep.mp hYF
      obtain ⟨m, hmW, k, hkW, rfl⟩ := ZFSet.mem_prod.mp hmk
      obtain ⟨hprC, r, hrP, rfl, hOr⟩ := ZFSet.mem_sep.mp hprY
      exact ZFSet.mem_sep.mpr ⟨hprC, m, hmW, k, hkW, r, hrP, rfl,
        hOr.imp id fun ⟨_, _, hEq, hrA⟩ => ⟨(ZFSet.pair_inj.mp hEq).2, hrA⟩⟩
  rw [hU₀SUnion]
  refine isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt fun Y hYF => ?_
  obtain ⟨_, mk, hmk, rfl⟩ := ZFSet.mem_sep.mp hYF
  have hFmkM : apply F₀ mk ∈ M := apply_mem hF₀M (hTrans hWW hmk)
  have hUnionM := TransitiveModel.union_mem hFmkM hAbadM
  let proj := ZFSet.sep (fun pr => ∃ y ∈ Fiber mk, ∃ r ∈ apply F₀ mk ∪ Abad,
    pr = ZFSet.pair y r ∧ y = ZFSet.pair mk r) (ZFSet.prod (Fiber mk) (apply F₀ mk ∪ Abad))
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ y ∈ σ 1, ∃ r ∈ σ 2, σ 0 = ZFSet.pair y r ∧ y = ZFSet.pair (σ 3) r) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.isPair 5 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [Fiber mk, apply F₀ mk ∪ Abad, mk] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hFibMem mk hmk
      · exact hUnionM
      · exact hTrans hWW hmk)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (hFibMem mk hmk) hUnionM)
  refine hasInjectionIn_trans (hFibMem mk hmk) hUnionM hW ⟨proj, hProjM, ⟨ZFSet.sep_subset,
    fun y hy => ?_⟩, fun y₁ _ y₂ _ r _ h1 h2 => ?_⟩
    (isCountableIn_union hFmkM hAbadM (hF₀Cnt mk hmk) hAbadCnt)
  · obtain ⟨_, r, _, rfl, hOr⟩ := ZFSet.mem_sep.mp hy
    have hrU := ZFSet.mem_union.mpr (hOr.imp id fun ⟨_, _, _, hrA⟩ => hrA)
    refine ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hrU⟩, _, hy, r, hrU, rfl, rfl⟩,
      fun r' hr' => ?_⟩
    obtain ⟨_, _, _, _, _, hP, hY⟩ := ZFSet.mem_sep.mp hr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact (ZFSet.pair_inj.mp hY).2.symm
  · obtain ⟨_, _, _, _, _, hP1, hY1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hP2, hY2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
    exact hY1.trans hY2.symm

/-- Convert any `g ∈ omegaFunsIn M[G]` into a globally predense countable `P_{ω₂}`-name `U₀ ∈ M`
whose `G`-active entries agree with `g`. -/
theorem fsRnd_exists_global_predenseName (M : CTM.{u}) {book : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    {g : ZFSet.{u}}
    (hg : g ∈ omegaFunsIn (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier) (ZFSet.mem_insert _ _)) hG).carrier) :
    ∃ U₀ ∈ M.carrier,
      fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier))
        (aleph2In M.carrier) U₀ ∧
      ∀ m ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ∀ r ∈ fsDomain M.carrier (aleph2In M.carrier),
        ZFSet.pair (ZFSet.pair m k) r ∈ U₀ → r ∈ G → k = apply g m := by
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) (ZFSet.mem_insert _ _)
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc _ (ZFSet.mem_insert _ _)
  obtain ⟨hgMG, hgFunc⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨τ, hτM, hτName, hτVal⟩ := hgMG
  obtain ⟨F₀, hF₀Funs, _, hF₀Spec⟩ := ccc_nice_antichain_map M P₂ hWW hτM hτName
  obtain ⟨hF₀M, hF₀Func⟩ := (TransitiveModel.mem_funsIn hWW (antichainsIn_mem P₂)).mp hF₀Funs
  let Sbad := ZFSet.sep (fun p => ∃ m ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      ∀ r ∈ apply F₀ (ZFSet.pair m k), ∀ q ∈ P₂.P,
        ZFSet.pair q p ∈ P₂.le → ZFSet.pair q r ∉ P₂.le) P₂.P
  have hSbadM : Sbad ∈ M.carrier := by
    have hRanF₀M := ran_mem hF₀M
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ m ∈ σ 1, ∀ k ∈ σ 1, ∀ mk ∈ σ 2, mk = ZFSet.pair m k →
          ∀ A ∈ σ 3, ZFSet.pair mk A ∈ σ 4 → ∀ r ∈ A,
            ∀ q ∈ σ 5, ZFSet.pair q (σ 0) ∈ σ 6 → ZFSet.pair q r ∉ σ 6) :=
      PureDelta0.bex 1 (PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.isPair 2 1 0).imp
        (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.ball 0
          (PureDelta0.ball 10 ((PureDelta0.pair_mem 0 6 12).imp
            (PureDelta0.pair_mem 0 1 12).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u},
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ran F₀, F₀, P₂.P, P₂.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact hWW
        · exact hRanF₀M
        · exact hF₀M
        · exact P₂.P_mem
        · exact P₂.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun m => and_congr_right fun hmW => forall_congr' fun k =>
        imp_congr_right fun hkW => ?_
      have hmk := ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩
      have hPair := pair_apply_mem (isFunction_of_isFunc hF₀Func)
        ((dom_eq_of_isFunc hF₀Func).symm ▸ hmk)
      constructor
      · intro h r hr q hq hqp hqr
        exact h (ZFSet.pair m k) hmk rfl (apply F₀ (ZFSet.pair m k)) (mem_ran.mpr ⟨_, hPair⟩)
          hPair r hr q hq hqp hqr
      · intro h mk _ rfl A _ hA r hr q hq hqp hqr
        exact h r ((apply_eq_of_mem (isFunction_of_isFunc hF₀Func) hA) ▸ hr) q hq hqp hqr) P₂.P_mem
  have hSbadDisjG : ∀ p ∈ Sbad, p ∉ G := fun p hpS hpG => by
    obtain ⟨_, m, hmW, hNo⟩ := ZFSet.mem_sep.mp hpS
    have hkW : apply g m ∈ ZFSet.omega.{u} := apply_mem_codomain hgFunc hmW
    have hPairG : ZFSet.pair m (apply g m) ∈ val G τ := by
      rw [hτVal]; exact pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((dom_eq_of_isFunc hgFunc).symm ▸ hmW)
    obtain ⟨r, hrF, hrG⟩ := (hF₀Spec _ (ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩) G hG).mp hPairG
    obtain ⟨q, hqG, hqp, hqr⟩ := hG.directed hpG hrG
    exact hNo (apply g m) hkW r hrF q (hG.subset hqG) hqp hqr
  obtain ⟨Abad, hAbadM, hAbadSub, hAbadAnti, hAbadMax⟩ :=
    exists_maximal_antichain_in_subset P₂ hSbadM ZFSet.sep_subset
  have hAbadCnt : IsCountableIn M.carrier Abad := hCCC₂ Abad hAbadM hAbadAnti
  let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) P₂.P
  have hContM : Cont ∈ M.carrier := TransitiveModel.prod_mem hWW P₂.P_mem
  let U₀ := ZFSet.sep (fun pr => ∃ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ P₂.P,
      pr = ZFSet.pair (ZFSet.pair m k) r ∧
      (r ∈ apply F₀ (ZFSet.pair m k) ∨ (k = ∅ ∧ r ∈ Abad))) Cont
  have hU₀M : U₀ ∈ M.carrier := by
    have hRanF₀M := ran_mem hF₀M
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ m ∈ σ 1, ∃ k ∈ σ 1, ∃ r ∈ σ 2, ∃ mk ∈ σ 3, mk = ZFSet.pair m k ∧
          σ 0 = ZFSet.pair mk r ∧
          ((∃ A ∈ σ 4, ZFSet.pair mk A ∈ σ 5 ∧ r ∈ A) ∨ ((∀ x ∈ k, x ∉ k) ∧ r ∈ σ 6))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 4).and
          ((PureDelta0.bex 8 ((PureDelta0.pair_mem 1 0 10).and (PureDelta0.mem 2 0))).or
           ((PureDelta0.ball 2 (PureDelta0.mem 0 3).not).and (PureDelta0.mem 1 10))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, P₂.P,
      ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ran F₀, F₀, Abad] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact P₂.P_mem
        · exact hWW
        · exact hRanF₀M
        · exact hF₀M
        · exact hAbadM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun m => and_congr_right fun hmW => exists_congr fun k =>
        and_congr_right fun hkW => exists_congr fun r => and_congr_right fun _ => ?_
      have hmk := ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩
      have hPair := pair_apply_mem (isFunction_of_isFunc hF₀Func)
        ((dom_eq_of_isFunc hF₀Func).symm ▸ hmk)
      have hEmpIff : (∀ x ∈ k, x ∉ k) ↔ k = ∅ :=
        ⟨fun h => ZFSet.ext fun x => ⟨fun hx => (h x hx hx).elim,
          fun h0 => (ZFSet.notMem_empty _ h0).elim⟩,
         fun h => h ▸ fun x hx => (ZFSet.notMem_empty _ hx).elim⟩
      constructor
      · rintro ⟨_, _, rfl, hEq, hOr⟩
        exact ⟨hEq, hOr.imp (fun ⟨A, _, hA, hrA⟩ =>
          (apply_eq_of_mem (isFunction_of_isFunc hF₀Func) hA) ▸ hrA)
          (fun ⟨h0, hA⟩ => ⟨hEmpIff.mp h0, hA⟩)⟩
      · rintro ⟨hEq, hOr⟩
        exact ⟨ZFSet.pair m k, hmk, rfl, hEq, hOr.imp
          (fun hrF => ⟨apply F₀ (ZFSet.pair m k), mem_ran.mpr ⟨_, hPair⟩, hPair, hrF⟩)
          (fun ⟨h0, hA⟩ => ⟨hEmpIff.mpr h0, hA⟩)⟩) hContM
  have hF₀FuncP : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (TransitiveModel.powersetIn M.carrier P₂.P) F₀ :=
    ⟨fun z hz => by
      obtain ⟨mk, hmk, A, hAAnt, rfl⟩ := ZFSet.mem_prod.mp (hF₀Func.1 hz)
      have hA := (mem_antichainsIn P₂).mp hAAnt
      exact ZFSet.pair_mem_prod.mpr ⟨hmk, (TransitiveModel.mem_powersetIn P₂.P_mem).mpr
        ⟨hA.1, hA.2.1⟩⟩, hF₀Func.2⟩
  have hU₀Cnt : IsCountableIn M.carrier U₀ :=
    fsRnd_global_predenseName_countable P₂.P_mem hF₀M hF₀FuncP (fun mk hmk => by
      have hA := (mem_antichainsIn P₂).mp (apply_mem_codomain hF₀Func hmk)
      exact hCCC₂ _ hA.1 hA.2) hAbadM hAbadCnt rfl
  refine ⟨U₀, hU₀M, ⟨ZFSet.sep_subset, hU₀Cnt, fun m hmW p hp => ?_⟩,
    fun m hmW k hkW r hrP hInU₀ hrG => ?_⟩
  · by_cases hHit : ∃ k ∈ ZFSet.omega.{u}, ∃ r ∈ apply F₀ (ZFSet.pair m k),
        ∃ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le ∧ ZFSet.pair q r ∈ P₂.le
    · obtain ⟨k, hkW, r, hrF, q, hqP, hqp, hqr⟩ := hHit
      have hrP : r ∈ P₂.P := ((mem_antichainsIn P₂).mp
        (apply_mem_codomain hF₀Func (ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩))).2.1 hrF
      exact ⟨k, hkW, r, hrP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩, hrP⟩, m, hmW, k, hkW, r, hrP, rfl, Or.inl hrF⟩,
        q, hqP, hqp, hqr⟩
    · push Not at hHit
      obtain ⟨r, hrAbad, q, hqP, hqp, hqr⟩ := hAbadMax p (ZFSet.mem_sep.mpr ⟨hp, m, hmW, hHit⟩)
      have hrP : r ∈ P₂.P := (ZFSet.mem_sep.mp (hAbadSub hrAbad)).1
      exact ⟨∅, ZFSet.omega_zero, r, hrP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, ZFSet.omega_zero⟩, hrP⟩, m, hmW, ∅, ZFSet.omega_zero,
        r, hrP, rfl, Or.inr ⟨rfl, hrAbad⟩⟩, q, hqP, hqp, hqr⟩
  · obtain ⟨_, m', _, k', _, r', _, hEq, hOr⟩ := ZFSet.mem_sep.mp hInU₀
    obtain ⟨hMK, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hMK
    rcases hOr with hrF | ⟨_, hrAbad⟩
    · have hInG : ZFSet.pair m k ∈ g := by
        rw [← hτVal]; exact (hF₀Spec _ (ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩) G hG).mpr ⟨r, hrF, hrG⟩
      exact (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hInG).symm
    · exact (hSbadDisjG r (hAbadSub hrAbad) hrG).elim

/-- Support-reduction preservation of `fsRndPredenseName`: if `U` is a predense stage-`α` name
whose condition domains all lie inside `γ ∈ α`, then `U` is a predense stage-`γ` name. -/
private theorem fsRndPredenseName_of_dom_subset {book α γ U : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hγα : γ ∈ α)
    (hU : fsRndPredenseName M (fsIterLe M book (aleph2In M)) α U)
    (hSubγ : ∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      ∀ r ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k) r → dom r ⊆ γ) :
    fsRndPredenseName M (fsIterLe M book (aleph2In M)) γ U := by
  have hTrans := TransitiveModel.trans (M := M)
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact hTrans aleph2In_mem h
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact hω2Ord.isTransitive _ h
  have hγM : γ ∈ M := hTrans hαM hγα
  have hγSubα : γ ⊆ α := hαOrd.isTransitive _ hγα
  have hγSub2 : γ ⊆ aleph2In M := fun _ h => hαSub (hγSubα h)
  refine ⟨fun pr hpr => ?_, hU.2.1, fun m hmW p hpγ => ?_⟩
  · obtain ⟨mk, hmk, r, hrα, rfl⟩ := ZFSet.mem_prod.mp (hU.1 hpr)
    obtain ⟨m, hmW, k, hkW, rfl⟩ := ZFSet.mem_prod.mp hmk
    have hr2 := fsDomain_mono hαM aleph2In_mem hαSub hrα
    exact ZFSet.pair_mem_prod.mpr ⟨hmk, (mem_fsDomain_iff_dom_subset hγM hαM hγSubα).mpr
      ⟨hrα, hSubγ _ hpr m hmW k hkW r hr2 rfl⟩⟩
  · obtain ⟨k, hkW, r, hrα, hInU, q, hqα, hqp, hqr⟩ :=
      hU.2.2 m hmW p (fsDomain_mono hγM hαM hγSubα hpγ)
    have hr2 := fsDomain_mono hαM aleph2In_mem hαSub hrα
    have hrγ : r ∈ fsDomain M γ := (mem_fsDomain_iff_dom_subset hγM hαM hγSubα).mpr
      ⟨hrα, hSubγ _ hInU m hmW k hkW r hr2 rfl⟩
    have hqγ := restrict_mem_fsDomain hαM hγM hγSubα hqα
    have hResMono : ∀ x ∈ fsDomain M γ,
        ZFSet.pair q x ∈ fsIterLe M book (aleph2In M) →
        ZFSet.pair (restrict q γ) x ∈ fsIterLe M book (aleph2In M) := fun x hxγ hqx => by
      have hqx' := (mem_fsIterLe_iff (fun _ h => h) aleph2In_mem).mp hqx
      have hqFn := ((mem_fsDomain hαM).mp hqα).2.2.1
      have hxDom : dom x ⊆ γ := ((mem_fsDomain_iff_dom_subset hγM hαM hγSubα).mp hxγ).2
      rw [mem_fsIterLe_iff (fun _ h => h) aleph2In_mem]
      refine ⟨fsDomain_mono hγM aleph2In_mem hγSub2 hqγ, fsDomain_mono hγM aleph2In_mem hγSub2 hxγ,
        fun δ hδx => ?_, fun δ hδx hGoodδ => ?_⟩
      · have hδq := hqx'.2.2.1 hδx
        exact mem_dom.mpr ⟨apply q δ,
          mem_restrict.mpr ⟨pair_apply_mem hqFn hδq, δ, hxDom hδx, apply q δ, rfl⟩⟩
      · have hδq := hqx'.2.2.1 hδx
        have hδγ := hxDom hδx
        have hResEq : restrict (restrict q γ) δ = restrict q δ := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨hz, _⟩, c, hc, d, hE⟩ => ⟨hz, c, hc, d, hE⟩,
            fun ⟨hz, c, hc, d, hE⟩ => ⟨⟨hz, c, (hαOrd.mem hγα).isTransitive _ hδγ hc, d, hE⟩,
              c, hc, d, hE⟩⟩
        have hAppQ : apply (restrict q γ) δ = apply q δ :=
          apply_eq_of_mem (isFunction_restrict hqFn)
            (mem_restrict.mpr ⟨pair_apply_mem hqFn hδq, δ, hδγ, apply q δ, rfl⟩)
        rw [hResEq, hAppQ]; exact hqx'.2.2.2 δ hδx hGoodδ
    exact ⟨k, hkW, r, hrγ, hInU, restrict q γ, hqγ, hResMono p hpγ hqp, hResMono r hrγ hqr⟩

/-- Definability of `fsRndPredenseName M le₂ α U` in `(α, U)` for `α ≤ ω₂^M`. -/
private theorem definable2_fsRndPredenseName {le₂ : ZFSet.{u}} (hle₂M : le₂ ∈ M) :
    Definable2 M (fun α U =>
      α ∈ insert (aleph2In M) (aleph2In M) → fsRndPredenseName M le₂ α U) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  -- `U ⊆ (ω×ω) × fsDomain M α` and predensity are `PureDelta0` in `(α, U)`.
  have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      (∀ pr ∈ σ 1, ∃ mk ∈ σ 3, ∃ r ∈ σ 4, pr = ZFSet.pair mk r ∧
        ∀ z ∈ r, ∃ γ ∈ σ 0, ∃ η ∈ σ 6, z = ZFSet.pair γ η) ∧
      (∀ m ∈ σ 2, ∀ p ∈ σ 4, (∀ z ∈ p, ∃ γ ∈ σ 0, ∃ η ∈ σ 6, z = ZFSet.pair γ η) →
        ∃ k ∈ σ 2, ∃ r ∈ σ 4, (∀ z ∈ r, ∃ γ ∈ σ 0, ∃ η ∈ σ 6, z = ZFSet.pair γ η) ∧
          ∃ mk ∈ σ 3, mk = ZFSet.pair m k ∧ ZFSet.pair mk r ∈ σ 1 ∧
          ∃ q ∈ σ 4, (∀ z ∈ q, ∃ γ ∈ σ 0, ∃ η ∈ σ 6, z = ZFSet.pair γ η) ∧
            ZFSet.pair q p ∈ σ 5 ∧ ZFSet.pair q r ∈ σ 5)) := by
    let hSub1 := PureDelta0.ball 1 (PureDelta0.bex 4 (PureDelta0.bex 6
      ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 0 (PureDelta0.bex 4 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2)))))))
    let hDomP := PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.bex 10 (PureDelta0.isPair 1 0 2)))
    let hDomR := PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2)))
    let hDomQ := PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex 14 (PureDelta0.isPair 1 0 2)))
    let hPred := PureDelta0.ball 2 (PureDelta0.ball 5 (hDomP.imp
      (PureDelta0.bex 4 (PureDelta0.bex 7 (hDomR.and
        (PureDelta0.bex 7 ((PureDelta0.isPair 4 2 0).and ((PureDelta0.pair_mem 0 1 6).and
          (PureDelta0.bex 9 (hDomQ.and
            ((PureDelta0.pair_mem 0 4 11).and (PureDelta0.pair_mem 0 2 11))))))))))))
    exact hSub1.and hPred
  have hD2 := hRaw.toDefinable2 (M := M) [ZFSet.omega.{u},
    ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, fsDomain M (aleph2In M), le₂, aleph1In M]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hW
      · exact hWW
      · exact hP2M
      · exact hle₂M
      · exact h1M)
  have hCnt : Definable2 M (fun _ U => IsCountableIn M U) :=
    ((Delta0Pred.isInjection hTrans hNe 2 0 1).toDefinable.spec hW |>.reindex
      (fun | 0 => 0 | _ => 2)).ex.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, IsCountableIn, HasInjectionIn]
  exact ((DefinablePred.mem_const hIns2M 0).imp (hD2.and hCnt)).of_iff fun σ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine imp_congr_right fun hαIns => ?_
    have hαM : σ 0 ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hαIns with h | h
      · exact h ▸ aleph2In_mem
      · exact hTrans aleph2In_mem h
    have hαSub : σ 0 ⊆ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hαIns with h | h
      · exact h ▸ fun _ hx => hx
      · exact isOrdinal_aleph2In.isTransitive _ h
    have hDomIff : ∀ r ∈ fsDomain M (aleph2In M),
        (∀ z ∈ r, ∃ γ ∈ σ 0, ∃ η ∈ aleph1In M, z = ZFSet.pair γ η) ↔ r ∈ fsDomain M (σ 0) :=
      fun r hr2 => by
        rw [mem_fsDomain_iff_dom_subset hαM aleph2In_mem hαSub]
        refine ⟨fun h => ⟨hr2, fun γ hγ => ?_⟩, fun ⟨_, hSub⟩ z hz => ?_⟩
        · obtain ⟨y, hy⟩ := mem_dom.mp hγ
          obtain ⟨γ', hγ', η', _, hP⟩ := h _ hy
          exact (ZFSet.pair_inj.mp hP).1 ▸ hγ'
        · obtain ⟨γ, _, η, hη, rfl⟩ :=
            ZFSet.mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hr2).2.1 hz)
          exact ⟨γ, hSub (mem_dom.mpr ⟨η, hz⟩), η, hη, rfl⟩
    simp only [fsRndPredenseName]
    constructor
    · rintro ⟨⟨hSub, hPred⟩, hCnt'⟩
      refine ⟨fun pr hpr => ?_, hCnt', fun m hmW p hpα => ?_⟩
      · obtain ⟨mk, hmk, r, hr2, rfl, hrDom⟩ := hSub pr hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hmk, (hDomIff r hr2).mp hrDom⟩
      · have hp2 := fsDomain_mono hαM aleph2In_mem hαSub hpα
        obtain ⟨k, hkW, r, hr2, hrDom, mk, _, rfl, hInU, q, hq2, hqDom, hqp, hqr⟩ :=
          hPred m hmW p hp2 ((hDomIff p hp2).mpr hpα)
        exact ⟨k, hkW, r, (hDomIff r hr2).mp hrDom, hInU, q, (hDomIff q hq2).mp hqDom, hqp, hqr⟩
    · rintro ⟨hSub, hCnt', hPred⟩
      refine ⟨⟨fun pr hpr => ?_, fun m hmW p hp2 hpDom => ?_⟩, hCnt'⟩
      · obtain ⟨mk, hmk, r, hrα, rfl⟩ := ZFSet.mem_prod.mp (hSub hpr)
        have hr2 := fsDomain_mono hαM aleph2In_mem hαSub hrα
        exact ⟨mk, hmk, r, hr2, rfl, (hDomIff r hr2).mpr hrα⟩
      · obtain ⟨k, hkW, r, hrα, hInU, q, hqα, hqp, hqr⟩ :=
          hPred m hmW p ((hDomIff p hp2).mp hpDom)
        have hr2 := fsDomain_mono hαM aleph2In_mem hαSub hrα
        have hq2 := fsDomain_mono hαM aleph2In_mem hαSub hqα
        exact ⟨k, hkW, r, hr2, (hDomIff r hr2).mpr hrα, ZFSet.pair m k,
          ZFSet.pair_mem_prod.mpr ⟨hmW, hkW⟩, rfl, hInU, q, hq2, (hDomIff q hq2).mpr hqα, hqp, hqr⟩

/-- The `ω`-recursion step predicate for the countable Skolem closure `X` of `(ω₂^M, U₀)`. -/
def fsRndSkolemStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (le₂ eBook U₀ n r Y : ZFSet.{u}) : Prop :=
  let Ins2 := insert (aleph2In M) (aleph2In M)
  let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))
  let PCont := TransitiveModel.powersetIn M Cont
  let Univ := ZFSet.prod Ins2 PCont
  let PUniv := TransitiveModel.powersetIn M Univ
  IsCountableIn M Y ∧
  (∀ pr ∈ Y, ∃ α ∈ Ins2, ∃ U ∈ PCont, pr = ZFSet.pair α U ∧ fsRndPredenseName M le₂ α U) ∧
  (n = ∅ → ZFSet.pair (aleph2In M) U₀ ∈ Y) ∧
  (∀ k ∈ n, n = insert k k → ∀ Z ∈ PUniv, ZFSet.pair k Z ∈ r →
    Z ⊆ Y ∧
    ∀ α ∈ Ins2, ∀ U ∈ PCont, ZFSet.pair α U ∈ Z →
      ((α ≠ ∅ ∧ (∀ β ∈ α, α ≠ insert β β) ∧
        (∃ γ ∈ α, ∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
          ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ)) →
        ∃ γ ∈ α, (∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
          ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ) ∧
          ZFSet.pair γ U ∈ Y) ∧
      ((α ≠ ∅ ∧ ∀ β ∈ α, α ≠ insert β β) →
        ∀ β ∈ α, (∃ pr ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u},
          ∃ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x) →
          ZFSet.pair β (fsRndNameProj M β U) ∈ Y) ∧
      (∀ β ∈ α, α = insert β β → ∀ s ∈ rndBinSeqs.{u},
        ∃ V ∈ PCont, fsRndPredenseName M le₂ β V ∧ fsRndSuccCovers M le₂ eBook β U s V ∧
          ZFSet.pair β V ∈ Y))

/-- PureDelta0 formula for the limit-stage clauses `(L1)` and `(L2)` in `fsRndSkolemStep`. -/
private theorem pureDelta0_fsRndSkolem_lim :
    PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ k ∈ σ 0, ((∀ x ∈ σ 0, x = k ∨ x ∈ k) ∧ (∀ x ∈ k, x ∈ σ 0)) →
        ∀ Z ∈ σ 3, ZFSet.pair k Z ∈ σ 1 →
          (∀ z ∈ Z, z ∈ σ 2) ∧
          ∀ α ∈ σ 4, ∀ U ∈ σ 5, ZFSet.pair α U ∈ Z →
            ((((∃ z ∈ α, z = z) ∧ (∀ β ∈ α, ¬ ((∀ x ∈ α, x = β ∨ x ∈ β) ∧ ∀ x ∈ β, x ∈ α))) ∧
              (∃ γ ∈ α, ∀ pr ∈ U, ∀ m ∈ σ 6, ∀ k' ∈ σ 6, ∀ x ∈ σ 8, ∀ mk ∈ σ 7,
                mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
                ∀ z ∈ x, ∃ δ ∈ γ, ∃ η ∈ σ 9, z = ZFSet.pair δ η)) →
              ∃ γ ∈ α, (∀ pr ∈ U, ∀ m ∈ σ 6, ∀ k' ∈ σ 6, ∀ x ∈ σ 8, ∀ mk ∈ σ 7,
                mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
                ∀ z ∈ x, ∃ δ ∈ γ, ∃ η ∈ σ 9, z = ZFSet.pair δ η) ∧ ZFSet.pair γ U ∈ σ 2) ∧
            (((∃ z ∈ α, z = z) ∧ (∀ β ∈ α, ¬ ((∀ x ∈ α, x = β ∨ x ∈ β) ∧ ∀ x ∈ β, x ∈ α))) →
              ∀ β ∈ α, (∃ pr ∈ U, ∃ m ∈ σ 6, ∃ k' ∈ σ 6, ∃ x ∈ σ 8, ∃ mk ∈ σ 7,
                mk = ZFSet.pair m k' ∧ pr = ZFSet.pair mk x ∧ ∃ η ∈ σ 9, ZFSet.pair β η ∈ x) →
                ∃ V ∈ σ 5, ZFSet.pair β V ∈ σ 2 ∧
                  (∀ pr ∈ V, ∃ m ∈ σ 6, ∃ k' ∈ σ 6, ∃ x ∈ σ 8, ∃ mk ∈ σ 7,
                    mk = ZFSet.pair m k' ∧ ZFSet.pair mk x ∈ U ∧ ∃ q ∈ σ 8, pr = ZFSet.pair mk q ∧
                    (∀ z ∈ q, z ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ σ 9, z = ZFSet.pair δ η) ∧
                    (∀ z ∈ x, (∃ δ ∈ β, ∃ η ∈ σ 9, z = ZFSet.pair δ η) → z ∈ q)) ∧
                  (∀ m ∈ σ 6, ∀ k' ∈ σ 6, ∀ x ∈ σ 8, ∀ mk ∈ σ 7,
                    mk = ZFSet.pair m k' → ZFSet.pair mk x ∈ U →
                    ∀ q ∈ σ 8, (∀ z ∈ q, z ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ σ 9, z = ZFSet.pair δ η) →
                    (∀ z ∈ x, (∃ δ ∈ β, ∃ η ∈ σ 9, z = ZFSet.pair δ η) → z ∈ q) →
                    ZFSet.pair mk q ∈ V))) := by
  let hSuccEq0 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      (∀ x ∈ τ 1, x = τ 0 ∨ x ∈ τ 0) ∧ ∀ x ∈ τ 0, x ∈ τ 1) :=
    (PureDelta0.ball 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
      (PureDelta0.ball 0 (PureDelta0.mem 0 2))
  let hLimA : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      (∃ z ∈ τ 1, z = z) ∧ ∀ β ∈ τ 1, ¬ ((∀ x ∈ τ 1, x = β ∨ x ∈ β) ∧ ∀ x ∈ β, x ∈ τ 1)) :=
    (PureDelta0.bex 1 (PureDelta0.eq 0 0)).and
      (PureDelta0.ball 1 ((PureDelta0.ball 2 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        (PureDelta0.ball 0 (PureDelta0.mem 0 3))).not)
  let hDomSubG : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ pr ∈ τ 1, ∀ m ∈ τ 11, ∀ k' ∈ τ 11, ∀ x ∈ τ 13, ∀ mk ∈ τ 12,
        mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
        ∀ z ∈ x, ∃ δ ∈ τ 0, ∃ η ∈ τ 14, z = ZFSet.pair δ η) :=
    PureDelta0.ball 1 (PureDelta0.ball 12 (PureDelta0.ball 13 (PureDelta0.ball 16
      (PureDelta0.ball 16 ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.isPair 0 1 4).imp
        (PureDelta0.ball 1 (PureDelta0.bex 6 (PureDelta0.bex 21 (PureDelta0.isPair 1 0 2))))))))))
  let hL1 := (hLimA.and (PureDelta0.bex 1 hDomSubG)).imp
    (PureDelta0.bex 1 (hDomSubG.and (PureDelta0.pair_mem 0 1 7)))
  let hInSupp : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∃ pr ∈ τ 1, ∃ m ∈ τ 11, ∃ k' ∈ τ 11, ∃ x ∈ τ 13, ∃ mk ∈ τ 12,
        mk = ZFSet.pair m k' ∧ pr = ZFSet.pair mk x ∧ ∃ η ∈ τ 14, ZFSet.pair (τ 0) η ∈ x) :=
    PureDelta0.bex 1 (PureDelta0.bex 12 (PureDelta0.bex 13 (PureDelta0.bex 16
      (PureDelta0.bex 16 ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 4).and
        (PureDelta0.bex 19 (PureDelta0.pair_mem 6 0 2))))))))
  let hRes1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      (∀ z ∈ τ 0, z ∈ τ 2 ∧ ∃ δ ∈ τ 7, ∃ η ∈ τ 21, z = ZFSet.pair δ η) ∧
      (∀ z ∈ τ 2, (∃ δ ∈ τ 7, ∃ η ∈ τ 21, z = ZFSet.pair δ η) → z ∈ τ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
      (PureDelta0.bex 8 (PureDelta0.bex 23 (PureDelta0.isPair 1 0 2))))).and
     (PureDelta0.ball 2 ((PureDelta0.bex 8 (PureDelta0.bex 23 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  let hR2a : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z ∈ τ 0, z ∈ τ 2 ∧ ∃ δ ∈ τ 6, ∃ η ∈ τ 20, z = ZFSet.pair δ η) :=
    PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
      (PureDelta0.bex 7 (PureDelta0.bex 22 (PureDelta0.isPair 1 0 2))))
  let hR2b : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z ∈ τ 2, (∃ δ ∈ τ 6, ∃ η ∈ τ 20, z = ZFSet.pair δ η) → z ∈ τ 0) :=
    PureDelta0.ball 2 ((PureDelta0.bex 7 (PureDelta0.bex 22 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1))
  let hProjFwd := PureDelta0.ball 0 (PureDelta0.bex 13 (PureDelta0.bex 14 (PureDelta0.bex 17
    (PureDelta0.bex 17 ((PureDelta0.isPair 3 2 0).and ((PureDelta0.pair_mem 0 1 7).and
      (PureDelta0.bex 19 ((PureDelta0.isPair 1 0 5).and hRes1))))))))
  let hProjBwd := PureDelta0.ball 12 (PureDelta0.ball 13 (PureDelta0.ball 16 (PureDelta0.ball 16
    ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.pair_mem 0 1 6).imp
      (PureDelta0.ball 18 (hR2a.imp (hR2b.imp (PureDelta0.pair_mem 1 0 5)))))))))
  let hL2 := hLimA.imp (PureDelta0.ball 1 (hInSupp.imp
    (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 8).and (hProjFwd.and hProjBwd)))))
  exact PureDelta0.ball 0 (hSuccEq0.imp (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 3).imp
    ((PureDelta0.ball 0 (PureDelta0.mem 0 5)).and
     (PureDelta0.ball 6 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 2).imp (hL1.and hL2))))))))

/-- Membership of `fsRndNameProj M β U` in `powersetIn M ((ω × ω) × P₂)`. -/
private theorem fsRndNameProj_mem_pcont {β U : ZFSet.{u}}
    (hβ2 : β ∈ aleph2In M) (hUM : U ∈ M) :
    fsRndNameProj M β U ∈ TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  have hβM : β ∈ M := hTrans aleph2In_mem hβ2
  have hβSub2 : β ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ2
  have hPβM := fsDomain_mem (M := M) hβM
  have hResEq : ∀ x ∈ fsDomain M (aleph2In M), ∀ q,
      ((∀ z ∈ q, z ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) ∧
       (∀ z ∈ x, (∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) → z ∈ q)) ↔
      q = restrict x β := fun x hx2 q => by
    constructor
    · rintro ⟨h1, h2⟩; ext z; rw [mem_restrict]; constructor
      · intro hz; obtain ⟨hzx, δ, hδ, η, _, rfl⟩ := h1 z hz; exact ⟨hzx, δ, hδ, η, rfl⟩
      · rintro ⟨hzx, δ, hδ, η, rfl⟩
        exact h2 _ hzx ⟨δ, hδ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hzx)).2, rfl⟩
    · rintro rfl; refine ⟨fun z hz => ?_, fun z hzx ⟨δ, hδ, η, _, hE⟩ =>
        mem_restrict.mpr ⟨hzx, δ, hδ, η, hE⟩⟩
      obtain ⟨hzx, δ, hδ, η, rfl⟩ := mem_restrict.mp hz
      exact ⟨hzx, δ, hδ, η,
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hzx)).2, rfl⟩
  have hProjM : fsRndNameProj M β U ∈ M := by
    have hRawP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ m ∈ ρ 1, ∃ k' ∈ ρ 1, ∃ x ∈ ρ 2, ∃ mk ∈ ρ 7, mk = ZFSet.pair m k' ∧
          ZFSet.pair mk x ∈ ρ 3 ∧ ∃ q ∈ ρ 4, ρ 0 = ZFSet.pair mk q ∧
          (∀ z ∈ q, z ∈ x ∧ ∃ δ ∈ ρ 5, ∃ η ∈ ρ 6, z = ZFSet.pair δ η) ∧
          (∀ z ∈ x, (∃ δ ∈ ρ 5, ∃ η ∈ ρ 6, z = ZFSet.pair δ η) → z ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 10
        ((PureDelta0.isPair 3 2 0).and ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.bex 8
          ((PureDelta0.isPair 1 0 5).and
            ((PureDelta0.ball 0 ((PureDelta0.mem 0 3).and (PureDelta0.bex 11
              (PureDelta0.bex 13 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 2 ((PureDelta0.bex 11 (PureDelta0.bex 13
              (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))
    have hDP := hRawP.toDefinable1 (M := M) [ZFSet.omega.{u}, fsDomain M (aleph2In M), U,
      fsDomain M β, β, aleph1In M, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hDP.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun m => and_congr_right fun hmW => exists_congr fun k' =>
        and_congr_right fun hk'W => exists_congr fun x => and_congr_right fun hx2 => ?_
      constructor
      · rintro ⟨_, _, rfl, hInU, q, _, hEq, hR⟩
        exact ⟨hInU, (hResEq x hx2 q).mp hR ▸ hEq⟩
      · rintro ⟨hInU, hEq⟩
        exact ⟨ZFSet.pair m k', ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩, rfl, hInU, restrict x β,
          restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hx2, hEq, (hResEq x hx2 _).mpr rfl⟩)
      (TransitiveModel.prod_mem hWW hPβM)
  exact (TransitiveModel.mem_powersetIn hContM).mpr ⟨hProjM, fun z hz => by
    obtain ⟨mk, hmk, q, hqβ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hmk, fsDomain_mono hβM aleph2In_mem hβSub2 hqβ⟩⟩

/-- Definability of the `(L1)` and `(L2)` limit-stage clauses in `fsRndSkolemStep`. -/
private theorem definable3_fsRndSkolem_lim {le₂ eBook U₀ : ZFSet.{u}} :
    let Ins2 := insert (aleph2In M) (aleph2In M)
    let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))
    let PCont := TransitiveModel.powersetIn M Cont
    let PUniv := TransitiveModel.powersetIn M (ZFSet.prod Ins2 PCont)
    Definable3 M (fun n r Y =>
      ∀ k ∈ n, n = insert k k → ∀ Z ∈ PUniv, ZFSet.pair k Z ∈ r →
        Z ⊆ Y ∧
        ∀ α ∈ Ins2, ∀ U ∈ PCont, ZFSet.pair α U ∈ Z →
          ((α ≠ ∅ ∧ (∀ β ∈ α, α ≠ insert β β) ∧
            (∃ γ ∈ α, ∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
              ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ)) →
            ∃ γ ∈ α, (∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
              ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ) ∧
              ZFSet.pair γ U ∈ Y) ∧
          ((α ≠ ∅ ∧ ∀ β ∈ α, α ≠ insert β β) →
            ∀ β ∈ α, (∃ pr ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u},
              ∃ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x) →
              ZFSet.pair β (fsRndNameProj M β U) ∈ Y)) := by
  have _ := le₂; have _ := eBook; have _ := U₀
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  have hPContM := TransitiveModel.powersetIn_mem hContM
  have hPUnivM := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hIns2M hPContM)
  have hD3 := pureDelta0_fsRndSkolem_lim.toDefinable3 (M := M) [TransitiveModel.powersetIn M
    (ZFSet.prod (insert (aleph2In M) (aleph2In M)) (TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))))),
    insert (aleph2In M) (aleph2In M),
    TransitiveModel.powersetIn M (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (fsDomain M (aleph2In M))),
    ZFSet.omega.{u}, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, fsDomain M (aleph2In M),
    aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hPUnivM
      · exact hIns2M
      · exact hPContM
      · exact hW
      · exact hWW
      · exact hP2M
      · exact h1M)
  exact hD3.of_iff fun σ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hEqIns : ∀ a b : ZFSet.{u}, b ∈ a →
        (((∀ x ∈ a, x = b ∨ x ∈ b) ∧ ∀ x ∈ b, x ∈ a) ↔ a = insert b b) := fun a b hba =>
      ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun x => by
        rw [ZFSet.mem_insert_iff]
        exact ⟨h1 x, fun h => h.elim (fun he => he ▸ hba) (h2 x)⟩,
       fun h => h ▸ ⟨fun x hx => ZFSet.mem_insert_iff.mp hx,
        fun x hx => ZFSet.mem_insert_of_mem _ hx⟩⟩
    have hNeIff : ∀ a : ZFSet.{u}, (∃ z ∈ a, True) ↔ a ≠ ∅ := fun a =>
      ⟨fun ⟨z, hz, _⟩ h0 => ZFSet.notMem_empty z (h0 ▸ hz),
       fun hne => let ⟨z, hz⟩ := (ZFSet.eq_empty_or_nonempty a).resolve_left hne; ⟨z, hz, trivial⟩⟩
    refine forall_congr' fun k => imp_congr_right fun hkn => imp_congr (hEqIns _ k hkn) ?_
    refine forall_congr' fun Z => imp_congr_right fun _ => imp_congr_right fun _ =>
      and_congr Iff.rfl (forall_congr' fun α => imp_congr_right fun hαIns =>
        forall_congr' fun U => imp_congr_right fun hUP => imp_congr_right fun _ => ?_)
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
      · exact aleph2In_mem
      · exact hTrans aleph2In_mem h
    have hαSub : α ⊆ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
      · exact fun _ hx => hx
      · exact isOrdinal_aleph2In.isTransitive _ h
    have hLimIff : ((∃ z ∈ α, True) ∧
        ∀ β ∈ α, ¬ ((∀ x ∈ α, x = β ∨ x ∈ β) ∧ ∀ x ∈ β, x ∈ α)) ↔
        (α ≠ ∅ ∧ ∀ β ∈ α, α ≠ insert β β) :=
      and_congr (hNeIff α) (forall_congr' fun β => imp_congr_right fun hβα =>
        not_congr (hEqIns α β hβα))
    have hDomIff : ∀ x ∈ fsDomain M (aleph2In M), ∀ γ,
        (∀ z ∈ x, ∃ δ ∈ γ, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) ↔ dom x ⊆ γ := fun x hx2 γ => by
      constructor
      · intro h δ hδ
        obtain ⟨η, hδη⟩ := mem_dom.mp hδ
        obtain ⟨δ', hδ', _, _, hP⟩ := h _ hδη
        exact (ZFSet.pair_inj.mp hP).1 ▸ hδ'
      · intro h z hz
        obtain ⟨δ, _, η, hη, rfl⟩ := ZFSet.mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hz)
        exact ⟨δ, h (mem_dom.mpr ⟨η, hz⟩), η, hη, rfl⟩
    have hSubGIff : ∀ γ, (∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
        ∀ x ∈ fsDomain M (aleph2In M), ∀ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
          ∀ z ∈ x, ∃ δ ∈ γ, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) ↔
        (∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
          ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ) :=
      fun γ => forall_congr' fun pr => imp_congr_right fun _ => forall_congr' fun m =>
        imp_congr_right fun hmW => forall_congr' fun k' => imp_congr_right fun hk'W =>
        forall_congr' fun x => imp_congr_right fun hx2 =>
        ⟨fun h hEq => (hDomIff x hx2 γ).mp (h _ (ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩) rfl hEq),
         fun h mk _ hmk hEq => (hDomIff x hx2 γ).mpr (h (hmk ▸ hEq))⟩
    refine and_congr (imp_congr ((and_congr hLimIff (exists_congr fun γ =>
        and_congr_right fun _ => hSubGIff γ)).trans and_assoc)
      (exists_congr fun γ => and_congr_right fun _ => and_congr (hSubGIff γ) Iff.rfl))
      (imp_congr hLimIff (forall_congr' fun β => imp_congr_right fun hβα => ?_))
    have hβM : β ∈ M := hTrans hαM hβα
    have hβSub2 : β ⊆ aleph2In M := fun _ h =>
      hαSub ((by rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h'
                 · exact isOrdinal_aleph2In
                 · exact isOrdinal_aleph2In.mem h' : ZFSet.IsOrdinal α).isTransitive _ hβα h)
    have hInSIff : (∃ pr ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u},
        ∃ x ∈ fsDomain M (aleph2In M), ∃ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mk = ZFSet.pair m k' ∧ pr = ZFSet.pair mk x ∧ ∃ η ∈ aleph1In M, ZFSet.pair β η ∈ x) ↔
        (∃ pr ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u},
          ∃ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x) :=
      exists_congr fun pr => and_congr_right fun _ => exists_congr fun m =>
        and_congr_right fun hmW => exists_congr fun k' => and_congr_right fun hk'W =>
        exists_congr fun x => and_congr_right fun hx2 =>
        ⟨fun ⟨_, _, rfl, hEq, η, _, hβη⟩ => ⟨hEq, mem_dom.mpr ⟨η, hβη⟩⟩,
         fun ⟨hEq, hβD⟩ => let ⟨η, hβη⟩ := mem_dom.mp hβD
          ⟨ZFSet.pair m k', ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩, rfl, hEq, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hβη)).2, hβη⟩⟩
    refine imp_congr hInSIff ?_
    have hResEq : ∀ x ∈ fsDomain M (aleph2In M), ∀ q,
        ((∀ z ∈ q, z ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) ∧
         (∀ z ∈ x, (∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) → z ∈ q)) ↔
        q = restrict x β := fun x hx2 q => by
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [mem_restrict]; constructor
        · intro hz; obtain ⟨hzx, δ, hδ, η, _, rfl⟩ := h1 z hz; exact ⟨hzx, δ, hδ, η, rfl⟩
        · rintro ⟨hzx, δ, hδ, η, rfl⟩
          exact h2 _ hzx ⟨δ, hδ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hzx)).2, rfl⟩
      · rintro rfl; refine ⟨fun z hz => ?_, fun z hzx ⟨δ, hδ, η, _, hE⟩ =>
          mem_restrict.mpr ⟨hzx, δ, hδ, η, hE⟩⟩
        obtain ⟨hzx, δ, hδ, η, rfl⟩ := mem_restrict.mp hz
        exact ⟨hzx, δ, hδ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hzx)).2, rfl⟩
    have hProjMemPCont : fsRndNameProj M β U ∈
        TransitiveModel.powersetIn M (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M (aleph2In M))) :=
      fsRndNameProj_mem_pcont (hαSub hβα) (hTrans hPContM hUP)
    constructor
    · rintro ⟨V, _, hVInY, hFwd, hBwd⟩
      have hVEq : V = fsRndNameProj M β U := by
        ext pr; simp only [fsRndNameProj, ZFSet.mem_sep]; constructor
        · intro hpr
          obtain ⟨m, hmW, k', hk'W, x, hx2, mk, _, rfl, hInU, q, _, rfl, hR⟩ := hFwd pr hpr
          have hqEq := (hResEq x hx2 q).mp hR
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩,
            hqEq ▸ restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hx2⟩,
            m, hmW, k', hk'W, x, hx2, hInU, hqEq ▸ rfl⟩
        · rintro ⟨_, m, hmW, k', hk'W, x, hx2, hInU, rfl⟩
          exact hBwd m hmW k' hk'W x hx2 (ZFSet.pair m k') (ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩)
            rfl hInU (restrict x β) (fsDomain_mono hβM aleph2In_mem hβSub2
              (restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hx2))
            ((hResEq x hx2 _).mpr rfl).1 ((hResEq x hx2 _).mpr rfl).2
      exact hVEq ▸ hVInY
    · intro hInY
      refine ⟨fsRndNameProj M β U, hProjMemPCont, hInY, fun pr hpr => ?_,
        fun m hmW k' hk'W x hx2 mk _ hmk hInU q _ hR1 hR2 => ?_⟩
      · obtain ⟨_, m, hmW, k', hk'W, x, hx2, hInU, rfl⟩ := ZFSet.mem_sep.mp hpr
        exact ⟨m, hmW, k', hk'W, x, hx2, ZFSet.pair m k', ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩,
          rfl, hInU, restrict x β, fsDomain_mono hβM aleph2In_mem hβSub2
            (restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hx2), rfl, (hResEq x hx2 _).mpr rfl⟩
      · rw [hmk] at hInU ⊢
        have hqEq := (hResEq x hx2 q).mp ⟨hR1, hR2⟩
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩,
          hqEq ▸ restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hx2⟩,
          m, hmW, k', hk'W, x, hx2, hInU, hqEq ▸ rfl⟩

/-- Definability of `fsRndSuccCovers M le₂ eBook β U s V` in `(β, U, s, V)` for `β ∈ ω₂^M`. -/
private theorem definable4_fsRndSuccCovers {le₂ eBook : ZFSet.{u}}
    (hle₂M : le₂ ∈ M) (heBookM : eBook ∈ M)
    (heFunsAll : ∀ α ∈ aleph2In M,
      apply eBook α ∈ TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M α)) :
    DefinablePred M (fun σ =>
      σ 0 ∈ aleph2In M → fsRndSuccCovers M le₂ eBook (σ 0) (σ 1) (σ 2) (σ 3)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  -- Inner vars under `∀ m ∈ ω, ∀ K₀ ∈ ω, ∀ w ∈ P₂, ∀ mk ∈ ω×ω`:
  -- `0=mk, 1=w, 2=K₀, 3=m, 4=β, 5=U, 6=s, 7=V`.
  have hCovAt := definablePred_fsRndSuccCoversAt hle₂M heBookM heFunsAll
  have hCovSh := hCovAt.reindex (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | _ => 1)
  have hIsMK := (Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable
  have hInV := (Delta0Pred.pair_mem hTrans hNe 0 1 7).toDefinable
  -- `dom w ⊆ β` in `(w=1, β=4)`:
  have hDomRaw : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
      ∀ z ∈ τ 0, ∃ γ ∈ τ 1, ∃ η ∈ τ 2, z = ZFSet.pair γ η) :=
    PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))
  have hDomDef : DefinablePred M (fun τ => ∀ z ∈ τ 1, ∃ γ ∈ τ 4, ∃ η ∈ aleph1In M,
      z = ZFSet.pair γ η) :=
    (hDomRaw.toDefinable2 (M := M) [aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ h1M)).reindex
        (fun | 0 => 1 | _ => 4) |>.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero]
  have hBody := ((DefinablePred.mem_const hWW 0).imp
    ((hIsMK.and (hInV.and hDomDef)).imp hCovSh)).all
  have hAllW := ((DefinablePred.mem_const hP2M 0).imp hBody).all
  have hAllK := ((DefinablePred.mem_const hW 0).imp hAllW).all
  have hAllM := ((DefinablePred.mem_const hW 0).imp hAllK).all
  exact ((DefinablePred.mem_const aleph2In_mem 0).imp hAllM).of_iff fun σ _ => by
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine imp_congr_right fun hβ2 => ?_
    have hβM : σ 0 ∈ M := hTrans aleph2In_mem hβ2
    have hβSub : σ 0 ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ2
    have hDomIff : ∀ w ∈ fsDomain M (aleph2In M),
        (∀ z ∈ w, ∃ γ ∈ σ 0, ∃ η ∈ aleph1In M, z = ZFSet.pair γ η) ↔ w ∈ fsDomain M (σ 0) :=
      fun w hw2 => by
        rw [mem_fsDomain_iff_dom_subset hβM aleph2In_mem hβSub]
        refine ⟨fun h => ⟨hw2, fun γ hγ => ?_⟩, fun ⟨_, hS⟩ z hz => ?_⟩
        · obtain ⟨η, hγη⟩ := mem_dom.mp hγ
          obtain ⟨γ', hγ', _, _, hP⟩ := h _ hγη; exact (ZFSet.pair_inj.mp hP).1 ▸ hγ'
        · obtain ⟨γ, _, η, hη, rfl⟩ :=
            ZFSet.mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hw2).2.1 hz)
          exact ⟨γ, hS (mem_dom.mpr ⟨η, hz⟩), η, hη, rfl⟩
    simp only [fsRndSuccCovers]
    constructor
    · intro h m hmW K₀ hK₀W w hwβ hInV'
      have hw2 := fsDomain_mono hβM aleph2In_mem hβSub hwβ
      have hmk := ZFSet.pair_mem_prod.mpr ⟨hmW, hK₀W⟩
      exact h m (hTrans hW hmW) hmW K₀ (hTrans hW hK₀W) hK₀W w (hTrans hP2M hw2) hw2
        (ZFSet.pair m K₀) (hTrans hWW hmk) hmk ⟨rfl, hInV', (hDomIff w hw2).mpr hwβ⟩ hβ2 hmW hK₀W
    · intro h m _ hmW K₀ _ hK₀W w _ hw2 mk _ _ ⟨hmk, hInV', hDomW⟩ _ _ _
      rw [hmk] at hInV'
      exact h m hmW K₀ hK₀W w ((hDomIff w hw2).mp hDomW) hInV'

/-- Definability of `fsRndSkolemStep`. -/
theorem definable3_fsRndSkolemStep {le₂ eBook U₀ : ZFSet.{u}}
    (hle₂M : le₂ ∈ M) (heBookM : eBook ∈ M)
    (heFunsAll : ∀ α ∈ aleph2In M,
      apply eBook α ∈ TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M α))
    (hU₀M : U₀ ∈ M) :
    Definable3 M (fsRndSkolemStep M le₂ eBook U₀) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  have hPContM := TransitiveModel.powersetIn_mem hContM
  have hPUnivM := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hIns2M hPContM)
  have hPredDef := definable2_fsRndPredenseName hle₂M
  have hCovDef := definable4_fsRndSuccCovers hle₂M heBookM heFunsAll
  have hCnt : Definable3 M (fun _ _ Y => IsCountableIn M Y) :=
    ((Delta0Pred.isInjection hTrans hNe 3 0 1).toDefinable.spec hW |>.reindex
      (fun | 0 => 0 | _ => 3)).ex.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, IsCountableIn, HasInjectionIn]
  have hAllPred : Definable3 M (fun _ _ Y =>
      ∀ pr ∈ Y, ∃ α ∈ insert (aleph2In M) (aleph2In M),
        ∃ U ∈ TransitiveModel.powersetIn M
          (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
          pr = ZFSet.pair α U ∧ fsRndPredenseName M le₂ α U) := by
    -- Under `∀ pr ∈ Y, ∃ α ∈ Ins2, ∃ U ∈ PCont`: `0=U, 1=α, 2=pr, 3=n, 4=r, 5=Y`.
    have hIsPr := (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable
    have hPSh := hPredDef.reindex (fun | 0 => 1 | _ => 0)
    have hExU := ((DefinablePred.mem_const hPContM 0).and (hIsPr.and hPSh)).ex
    have hExA := ((DefinablePred.mem_const hIns2M 0).and hExU).ex
    exact (((Delta0Pred.mem hNe 0 3).toDefinable).imp hExA).all.of_iff fun σ hσM => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · intro h pr hpr
        obtain ⟨α, _, hα, U, _, hU, hEq, hP⟩ := h pr (hTrans (hσM 2) hpr) hpr
        exact ⟨α, hα, U, hU, hEq, hP hα⟩
      · intro h pr _ hpr
        obtain ⟨α, hα, U, hU, hEq, hP⟩ := h pr hpr
        exact ⟨α, hTrans hIns2M hα, hα, U, hTrans hPContM hU, hU, hEq, fun _ => hP⟩
  have hZero : Definable3 M (fun n _ Y => n = ∅ → ZFSet.pair (aleph2In M) U₀ ∈ Y) := by
    have h0Eq : DefinablePred M (fun σ => σ 0 = ∅) :=
      ((Delta0Pred.mem hNe 0 1).toDefinable.not).all.of_iff fun σ hσM => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h => ZFSet.ext fun x => ⟨fun hx => (h x (hTrans (hσM 0) hx) hx).elim,
            fun h0 => (ZFSet.notMem_empty _ h0).elim⟩,
          fun h x _ hx => ZFSet.notMem_empty x (h ▸ hx)⟩
    have hPairM := TransitiveModel.pair_mem aleph2In_mem hU₀M
    have hInY : DefinablePred M (fun σ => ZFSet.pair (aleph2In M) U₀ ∈ σ 2) :=
      ((Delta0Pred.mem hNe 0 3).toDefinable.spec hPairM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact h0Eq.imp hInY
  have hLim := definable3_fsRndSkolem_lim (M := M) (le₂ := le₂) (eBook := eBook) (U₀ := U₀)
  -- Successor clause: under `∀ k ∈ n, ∀ Z, ∀ α, ∀ U, ∀ β ∈ α, ∀ s ∈ B, ∃ V ∈ PCont`:
  -- `0=V, 1=s, 2=β, 3=U, 4=α, 5=Z, 6=k, 7=n, 8=r, 9=Y`.
  have hSucc : Definable3 M (fun n r Y =>
      ∀ k ∈ n, n = insert k k → ∀ Z ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (insert (aleph2In M) (aleph2In M))
          (TransitiveModel.powersetIn M
            (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))))),
        ZFSet.pair k Z ∈ r →
        ∀ α ∈ insert (aleph2In M) (aleph2In M),
          ∀ U ∈ TransitiveModel.powersetIn M
            (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
            ZFSet.pair α U ∈ Z →
            ∀ β ∈ α, α = insert β β → ∀ s ∈ rndBinSeqs.{u},
              ∃ V ∈ TransitiveModel.powersetIn M
                (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
                fsRndPredenseName M le₂ β V ∧ fsRndSuccCovers M le₂ eBook β U s V ∧
                ZFSet.pair β V ∈ Y) := by
    have hPSh := hPredDef.reindex (fun | 0 => 2 | _ => 0)
    have hCSh := hCovDef.reindex (fun | 0 => 2 | 1 => 3 | 2 => 1 | _ => 0)
    have hInY := (Delta0Pred.pair_mem hTrans hNe 2 0 9).toDefinable
    have hExV := ((DefinablePred.mem_const hPContM 0).and (hPSh.and (hCSh.and hInY))).ex
    have hAllS := ((DefinablePred.mem_const rndBinSeqs_mem 0).imp hExV).all
    -- `α = insert β β` where `0=β, 1=U, 2=α`:
    have hEqAB : DefinablePred M (fun τ => τ 0 ∈ τ 2 → τ 2 = insert (τ 0) (τ 0)) := by
      have h1 := ((Delta0Pred.mem hNe 0 3).toDefinable.imp
        ((Delta0Pred.eq hNe 0 1).toDefinable.or (Delta0Pred.mem hNe 0 1).toDefinable)).all
      have h2 := ((Delta0Pred.mem hNe 0 1).toDefinable.imp (Delta0Pred.mem hNe 0 3).toDefinable).all
      exact ((Delta0Pred.mem hNe 0 2).toDefinable.imp (h1.and h2)).of_iff fun τ hτM => by
        simp only [envCons_zero, envCons_succ]
        refine imp_congr_right fun hβα => ⟨fun ⟨ha, hb⟩ => ZFSet.ext fun x => ?_, fun h => ?_⟩
        · rw [ZFSet.mem_insert_iff]
          exact ⟨fun hx => ha x (hTrans (hτM 2) hx) hx,
            fun h => h.elim (fun he => he ▸ hβα) (fun hx => hb x (hTrans (hτM 0) hx) hx)⟩
        · exact ⟨fun x _ hx => ZFSet.mem_insert_iff.mp (h ▸ hx),
            fun x _ hx => h ▸ ZFSet.mem_insert_of_mem _ hx⟩
    have hAllB := (((Delta0Pred.mem hNe 0 2).toDefinable).imp (hEqAB.imp hAllS)).all
    have hAllU := ((DefinablePred.mem_const hPContM 0).imp
      (((Delta0Pred.pair_mem hTrans hNe 1 0 2).toDefinable).imp hAllB)).all
    have hAllA := ((DefinablePred.mem_const hIns2M 0).imp hAllU).all
    have hAllZ := ((DefinablePred.mem_const hPUnivM 0).imp
      (((Delta0Pred.pair_mem hTrans hNe 1 0 3).toDefinable).imp hAllA)).all
    have hEqNK : DefinablePred M (fun τ => τ 0 ∈ τ 1 → τ 1 = insert (τ 0) (τ 0)) := by
      have h1 := ((Delta0Pred.mem hNe 0 2).toDefinable.imp
        ((Delta0Pred.eq hNe 0 1).toDefinable.or (Delta0Pred.mem hNe 0 1).toDefinable)).all
      have h2 := ((Delta0Pred.mem hNe 0 1).toDefinable.imp (Delta0Pred.mem hNe 0 2).toDefinable).all
      exact ((Delta0Pred.mem hNe 0 1).toDefinable.imp (h1.and h2)).of_iff fun τ hτM => by
        simp only [envCons_zero, envCons_succ]
        refine imp_congr_right fun hkn => ⟨fun ⟨ha, hb⟩ => ZFSet.ext fun x => ?_, fun h => ?_⟩
        · rw [ZFSet.mem_insert_iff]
          exact ⟨fun hx => ha x (hTrans (hτM 1) hx) hx,
            fun h => h.elim (fun he => he ▸ hkn) (fun hx => hb x (hTrans (hτM 0) hx) hx)⟩
        · exact ⟨fun x _ hx => ZFSet.mem_insert_iff.mp (h ▸ hx),
            fun x _ hx => h ▸ ZFSet.mem_insert_of_mem _ hx⟩
    have hAllK := (((Delta0Pred.mem hNe 0 1).toDefinable).imp (hEqNK.imp hAllZ)).all
    exact hAllK.of_iff fun σ hσM => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · intro h k hkn hEqK Z hZP hkZ α hαIns U hUP hαU β hβα hEqA s hsB
        have hβ2 : β ∈ aleph2In M := by
          rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
          · exact hβα
          · exact isOrdinal_aleph2In.isTransitive _ h hβα
        obtain ⟨V, _, hVP, hPred, hCov, hInY⟩ :=
          h k (hTrans (hσM 0) hkn) hkn (fun _ => hEqK) Z (hTrans hPUnivM hZP) hZP hkZ
            α (hTrans hIns2M hαIns) hαIns U (hTrans hPContM hUP) hUP hαU
            β (hTrans (hTrans hIns2M hαIns) hβα) hβα (fun _ => hEqA)
            s (hTrans rndBinSeqs_mem hsB) hsB
        exact ⟨V, hVP, hPred (ZFSet.mem_insert_of_mem _ hβ2), hCov hβ2, hInY⟩
      · intro h k _ hkn hEqK Z _ hZP hkZ α _ hαIns U _ hUP hαU β _ hβα hEqA s _ hsB
        obtain ⟨V, hVP, hPred, hCov, hInY⟩ :=
          h k hkn (hEqK hkn) Z hZP hkZ α hαIns U hUP hαU β hβα (hEqA hβα) s hsB
        exact ⟨V, hTrans hPContM hVP, hVP, fun _ => hPred, fun _ => hCov, hInY⟩
  exact (hCnt.and (hAllPred.and (hZero.and (hLim.and hSucc)))).of_iff fun σ _ => by
    simp only [fsRndSkolemStep]
    exact ⟨fun ⟨h1, h2, h3, h4, h5⟩ => ⟨h1, h2, h3, fun k hkn hEq Z hZP hkZ =>
        ⟨(h4 k hkn hEq Z hZP hkZ).1, fun α hα U hU hαU =>
          ⟨((h4 k hkn hEq Z hZP hkZ).2 α hα U hU hαU).1,
           ((h4 k hkn hEq Z hZP hkZ).2 α hα U hU hαU).2,
           h5 k hkn hEq Z hZP hkZ α hα U hU hαU⟩⟩⟩,
      fun ⟨h1, h2, h3, h4⟩ => ⟨h1, h2, h3,
        fun k hkn hEq Z hZP hkZ => ⟨(h4 k hkn hEq Z hZP hkZ).1, fun α hα U hU hαU =>
          ⟨((h4 k hkn hEq Z hZP hkZ).2 α hα U hU hαU).1,
           ((h4 k hkn hEq Z hZP hkZ).2 α hα U hU hαU).2.1⟩⟩,
        fun k hkn hEq Z hZP hkZ α hα U hU hαU =>
          ((h4 k hkn hEq Z hZP hkZ).2 α hα U hU hαU).2.2⟩⟩

/-- Subhelper: membership of `Y₁` in `M` for `fsRndSkolem_L1`. -/
private theorem fsRndSkolem_L1_mem {Z : ZFSet.{u}} (hZM : Z ∈ M) :
    let Bdd (U γ : ZFSet.{u}) : Prop :=
      ∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
        ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ
    let IsMinBdd (α U γ : ZFSet.{u}) : Prop := γ ∈ α ∧ Bdd U γ ∧ ∀ γ' ∈ γ, ¬ Bdd U γ'
    ZFSet.sep (fun pr => ∃ γ ∈ insert (aleph2In M) (aleph2In M),
      ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        pr = ZFSet.pair γ U ∧ ∃ α ∈ insert (aleph2In M) (aleph2In M),
          ZFSet.pair α U ∈ Z ∧ IsMinBdd α U γ)
      (ZFSet.prod (insert (aleph2In M) (aleph2In M)) (TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M (aleph2In M))))) ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hPContM := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hWW hP2M)
  have hUnivM := TransitiveModel.prod_mem hIns2M hPContM
  let Bdd (U γ : ZFSet.{u}) : Prop :=
    ∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
      ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ
  have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ γ ∈ σ 1, ∃ U ∈ σ 2, σ 0 = ZFSet.pair γ U ∧ ∃ α ∈ σ 1, ZFSet.pair α U ∈ σ 3 ∧
        γ ∈ α ∧
        (∀ pr ∈ U, ∀ m ∈ σ 4, ∀ k' ∈ σ 4, ∀ x ∈ σ 6, ∀ mk ∈ σ 5,
          mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
          ∀ z ∈ x, ∃ δ ∈ γ, ∃ η ∈ σ 7, z = ZFSet.pair δ η) ∧
        ∀ γ' ∈ γ, ¬ (∀ pr ∈ U, ∀ m ∈ σ 4, ∀ k' ∈ σ 4, ∀ x ∈ σ 6, ∀ mk ∈ σ 5,
          mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
          ∀ z ∈ x, ∃ δ ∈ γ', ∃ η ∈ σ 7, z = ZFSet.pair δ η)) := by
    let hBddG : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        ∀ pr ∈ τ 1, ∀ m ∈ τ 7, ∀ k' ∈ τ 7, ∀ x ∈ τ 9, ∀ mk ∈ τ 8,
          mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
          ∀ z ∈ x, ∃ δ ∈ τ 2, ∃ η ∈ τ 10, z = ZFSet.pair δ η) :=
      PureDelta0.ball 1 (PureDelta0.ball 8 (PureDelta0.ball 9 (PureDelta0.ball 12
        (PureDelta0.ball 12 ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.isPair 0 1 4).imp
          (PureDelta0.ball 1 (PureDelta0.bex 8 (PureDelta0.bex 17
            (PureDelta0.isPair 1 0 2))))))))))
    let hBddG' : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        ∀ pr ∈ τ 2, ∀ m ∈ τ 8, ∀ k' ∈ τ 8, ∀ x ∈ τ 10, ∀ mk ∈ τ 9,
          mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
          ∀ z ∈ x, ∃ δ ∈ τ 0, ∃ η ∈ τ 11, z = ZFSet.pair δ η) :=
      PureDelta0.ball 2 (PureDelta0.ball 9 (PureDelta0.ball 10 (PureDelta0.ball 13
        (PureDelta0.ball 13 ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.isPair 0 1 4).imp
          (PureDelta0.ball 1 (PureDelta0.bex 6 (PureDelta0.bex 18
            (PureDelta0.isPair 1 0 2))))))))))
    exact PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 6).and ((PureDelta0.mem 2 0).and
        (hBddG.and (PureDelta0.ball 2 hBddG'.not)))))))
  have hD1 := hRaw.toDefinable1 (M := M) [insert (aleph2In M) (aleph2In M),
    TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
    Z, ZFSet.omega.{u}, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, fsDomain M (aleph2In M),
    aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hIns2M
      · exact hPContM
      · exact hZM
      · exact hW
      · exact hWW
      · exact hP2M
      · exact h1M)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hBddIff : ∀ U γ, (∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
        ∀ x ∈ fsDomain M (aleph2In M), ∀ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
          ∀ z ∈ x, ∃ δ ∈ γ, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) ↔ Bdd U γ := fun U γ =>
      forall_congr' fun pr => imp_congr_right fun _ => forall_congr' fun m =>
        imp_congr_right fun hmW => forall_congr' fun k' => imp_congr_right fun hk'W =>
        forall_congr' fun x => imp_congr_right fun hx2 =>
        ⟨fun h hEq δ hδ => let ⟨η, hδη⟩ := mem_dom.mp hδ
          let ⟨δ', hδ', _, _, hP⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩) rfl hEq _ hδη
          (ZFSet.pair_inj.mp hP).1 ▸ hδ',
         fun h mk _ hmk hEq z hz =>
          let ⟨δ, _, η, hη, hZ⟩ := ZFSet.mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hz)
          ⟨δ, h (hmk ▸ hEq) (mem_dom.mpr ⟨η, hZ ▸ hz⟩), η, hη, hZ⟩⟩
    refine exists_congr fun γ => and_congr_right fun _ => exists_congr fun U =>
      and_congr_right fun _ => and_congr_right fun _ => exists_congr fun α =>
      and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr (hBddIff U γ) (forall_congr' fun γ' => imp_congr_right fun _ =>
        not_congr (hBddIff U γ'))) hUnivM

/-- Helper L1 for `fsRndSkolem_step_exists`: given countable `Z ⊆ Univ`, build countable `Y₁ ⊆ Univ`
closing every limit `(α, U) ∈ Z` with bounded support under least support bound `(γ, U)`. -/
theorem fsRndSkolem_L1 {book Z : ZFSet.{u}}
    (hZM : Z ∈ M) (hZCnt : IsCountableIn M Z)
    (hZAll : ∀ pr ∈ Z, ∃ α ∈ insert (aleph2In M) (aleph2In M),
      ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        pr = ZFSet.pair α U ∧ fsRndPredenseName M (fsIterLe M book (aleph2In M)) α U) :
    let Ins2 := insert (aleph2In M) (aleph2In M)
    let PCont := TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))
    ∃ Y₁ ∈ M, Y₁ ⊆ ZFSet.prod Ins2 PCont ∧ IsCountableIn M Y₁ ∧
      (∀ pr ∈ Y₁, ∃ α ∈ Ins2, ∃ U ∈ PCont,
        pr = ZFSet.pair α U ∧ fsRndPredenseName M (fsIterLe M book (aleph2In M)) α U) ∧
      ∀ α ∈ Ins2, ∀ U ∈ PCont, ZFSet.pair α U ∈ Z →
        α ≠ ∅ → (∀ β ∈ α, α ≠ insert β β) →
        (∃ γ ∈ α, ∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
          ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ) →
        ∃ γ ∈ α, (∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
          ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ) ∧
          ZFSet.pair γ U ∈ Y₁ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hPContM := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hWW hP2M)
  let Bdd (U γ : ZFSet.{u}) : Prop :=
    ∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
      ∀ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x → dom x ⊆ γ
  let IsMinBdd (α U γ : ZFSet.{u}) : Prop := γ ∈ α ∧ Bdd U γ ∧ ∀ γ' ∈ γ, ¬ Bdd U γ'
  let Y₁ := ZFSet.sep (fun pr => ∃ γ ∈ insert (aleph2In M) (aleph2In M),
      ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        pr = ZFSet.pair γ U ∧ ∃ α ∈ insert (aleph2In M) (aleph2In M),
          ZFSet.pair α U ∈ Z ∧ IsMinBdd α U γ)
    (ZFSet.prod (insert (aleph2In M) (aleph2In M)) (TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))))
  have hY₁M : Y₁ ∈ M := fsRndSkolem_L1_mem hZM
  -- Countability: surjection `Z ↠ Y₁` (Wait: `Y₁` injects into `Z`? No, two `α` could share `U`,
  -- so map `(α, U) ∈ Z` to `(γ_min(α, U), U)` via a partial surjection from `Z`, i.e., `Y₁` is
  -- the range of a function on a subset of `Z`, hence `IsCountableIn M Y₁`!).
  have hY₁Cnt : IsCountableIn M Y₁ := by
    let F1 := ZFSet.sep (fun pr => ∃ a ∈ Z, ∃ b ∈ Y₁, pr = ZFSet.pair a b ∧
        ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ γ ∈ insert (aleph2In M) (aleph2In M),
        ∃ U ∈ TransitiveModel.powersetIn M
          (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
          a = ZFSet.pair α U ∧ b = ZFSet.pair γ U ∧ IsMinBdd α U γ) (ZFSet.prod Z Y₁)
    have hF1M : F1 ∈ M := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ a ∈ σ 1, ∃ b ∈ σ 2, σ 0 = ZFSet.pair a b ∧
            ∃ α ∈ σ 3, ∃ γ ∈ σ 3, ∃ U ∈ σ 4, a = ZFSet.pair α U ∧ b = ZFSet.pair γ U ∧ γ ∈ α ∧
            (∀ pr ∈ U, ∀ m ∈ σ 5, ∀ k' ∈ σ 5, ∀ x ∈ σ 7, ∀ mk ∈ σ 6,
              mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
              ∀ z ∈ x, ∃ δ ∈ γ, ∃ η ∈ σ 8, z = ZFSet.pair δ η) ∧
            ∀ γ' ∈ γ, ¬ (∀ pr ∈ U, ∀ m ∈ σ 5, ∀ k' ∈ σ 5, ∀ x ∈ σ 7, ∀ mk ∈ σ 6,
              mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
              ∀ z ∈ x, ∃ δ ∈ γ', ∃ η ∈ σ 8, z = ZFSet.pair δ η)) := by
        -- Under `∃ a, ∃ b, ∃ α, ∃ γ, ∃ U`: `0=U, 1=γ, 2=α, 3=b, 4=a, 5=pr0, 6=Z, 7=Y₁, 8=Ins2,
        -- 9=PCont, 10=ω, 11=ω×ω, 12=P₂, 13=ω₁`.
        let hBdd1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            ∀ pr ∈ τ 0, ∀ m ∈ τ 10, ∀ k' ∈ τ 10, ∀ x ∈ τ 12, ∀ mk ∈ τ 11,
              mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
              ∀ z ∈ x, ∃ δ ∈ τ 1, ∃ η ∈ τ 13, z = ZFSet.pair δ η) :=
          PureDelta0.ball 0 (PureDelta0.ball 11 (PureDelta0.ball 12 (PureDelta0.ball 15
            (PureDelta0.ball 15 ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.isPair 0 1 4).imp
              (PureDelta0.ball 1 (PureDelta0.bex 7 (PureDelta0.bex 20
                (PureDelta0.isPair 1 0 2))))))))))
        let hBdd2 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            ∀ pr ∈ τ 1, ∀ m ∈ τ 11, ∀ k' ∈ τ 11, ∀ x ∈ τ 13, ∀ mk ∈ τ 12,
              mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
              ∀ z ∈ x, ∃ δ ∈ τ 0, ∃ η ∈ τ 14, z = ZFSet.pair δ η) :=
          PureDelta0.ball 1 (PureDelta0.ball 12 (PureDelta0.ball 13 (PureDelta0.ball 16
            (PureDelta0.ball 16 ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.isPair 0 1 4).imp
              (PureDelta0.ball 1 (PureDelta0.bex 6 (PureDelta0.bex 21
                (PureDelta0.isPair 1 0 2))))))))))
        exact PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 2 0 4).and ((PureDelta0.isPair 1 0 3).and
              ((PureDelta0.mem 1 2).and (hBdd1.and (PureDelta0.ball 1 hBdd2.not))))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [Z, Y₁, insert (aleph2In M) (aleph2In M),
        TransitiveModel.powersetIn M
          (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        ZFSet.omega.{u}, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, fsDomain M (aleph2In M),
        aleph1In M] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hZM
          · exact hY₁M
          · exact hIns2M
          · exact hPContM
          · exact hW
          · exact hWW
          · exact hP2M
          · exact h1M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        have hBddIff : ∀ U γ, (∀ pr ∈ U, ∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u},
            ∀ x ∈ fsDomain M (aleph2In M), ∀ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
              mk = ZFSet.pair m k' → pr = ZFSet.pair mk x →
              ∀ z ∈ x, ∃ δ ∈ γ, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) ↔ Bdd U γ := fun U γ =>
          forall_congr' fun pr => imp_congr_right fun _ => forall_congr' fun m =>
            imp_congr_right fun hmW => forall_congr' fun k' => imp_congr_right fun hk'W =>
            forall_congr' fun x => imp_congr_right fun hx2 =>
            ⟨fun h hEq δ hδ => let ⟨η, hδη⟩ := mem_dom.mp hδ
              let ⟨δ', hδ', _, _, hP⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩) rfl hEq _ hδη
              (ZFSet.pair_inj.mp hP).1 ▸ hδ',
             fun h mk _ hmk hEq z hz =>
              let ⟨δ, _, η, hη, hZ⟩ :=
                ZFSet.mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hz)
              ⟨δ, h (hmk ▸ hEq) (mem_dom.mpr ⟨η, hZ ▸ hz⟩), η, hη, hZ⟩⟩
        refine exists_congr fun a => and_congr_right fun _ => exists_congr fun b =>
          and_congr_right fun _ => and_congr_right fun _ => exists_congr fun α =>
          and_congr_right fun _ => exists_congr fun γ => and_congr_right fun _ =>
          exists_congr fun U => and_congr_right fun _ => and_congr_right fun _ =>
          and_congr_right fun _ => and_congr_right fun _ =>
          and_congr (hBddIff U γ) (forall_congr' fun γ' => imp_congr_right fun _ =>
            not_congr (hBddIff U γ'))) (TransitiveModel.prod_mem hZM hY₁M)
    have hF1Fn : IsFunction F1 :=
      ⟨fun z hz => let ⟨a, _, b, _, h⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz); ⟨a, b, h⟩,
       fun a b₁ b₂ h1 h2 => by
      obtain ⟨_, _, _, _, _, hP1, α₁, hα₁, γ₁, _, U₁, _, hA1, hB1, hM1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hP2, α₂, _, γ₂, _, U₂, _, hA2, hB2, hM2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hA1.symm.trans hA2)
      have hαOrd : ZFSet.IsOrdinal α₁ := by
        rcases ZFSet.mem_insert_iff.mp hα₁ with rfl | h
        · exact isOrdinal_aleph2In
        · exact isOrdinal_aleph2In.mem h
      have hγEq : γ₁ = γ₂ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hM1.1) (hαOrd.mem hM2.1) with h | h | h
        · exact (hM2.2.2 γ₁ h hM1.2.1).elim
        · exact h
        · exact (hM1.2.2 γ₂ h hM2.2.1).elim
      rw [hB1, hB2, hγEq]⟩
    have hRanEq : ran F1 = Y₁ := by
      ext b; rw [mem_ran]; constructor
      · rintro ⟨a, hab⟩; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hab)).2
      · intro hb
        obtain ⟨_, γ, hγ, U, hU, rfl, α, hα, hαUZ, hMin⟩ := ZFSet.mem_sep.mp hb
        exact ⟨ZFSet.pair α U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαUZ, hb⟩,
          _, hαUZ, _, hb, rfl, α, hα, γ, hγ, U, hU, rfl, rfl, hMin⟩⟩
    have hDomSub : dom F1 ⊆ Z := fun a ha =>
      (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset (mem_dom.mp ha).choose_spec)).1
    have hDomM := dom_mem hF1M
    have hDomCnt : IsCountableIn M (dom F1) := isCountableIn_of_subset hDomM hZM hDomSub hZCnt
    have hRanInjDom : HasInjectionIn M Y₁ (dom F1) :=
      hasInjectionIn_of_hasSurjectionIn hY₁M hDomM ⟨F1, hF1M, ⟨fun z hz => by
        obtain ⟨a, b, rfl⟩ := hF1Fn.1 z hz
        exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hz⟩,
          (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hz)).2⟩, fun a ha => by
        obtain ⟨b, hab⟩ := mem_dom.mp ha; exact ⟨b, hab, fun b' hab' => hF1Fn.2 a b' b hab' hab⟩⟩,
        fun b hb => let ⟨a, hab⟩ := mem_ran.mp (hRanEq.symm ▸ hb)
          ⟨a, mem_dom.mpr ⟨b, hab⟩, hab⟩⟩
    exact hasInjectionIn_trans hY₁M hDomM hW hRanInjDom hDomCnt
  refine ⟨Y₁, hY₁M, ZFSet.sep_subset, hY₁Cnt, fun pr hpr => ?_,
    fun α hαIns U hUP hαUZ _ _ ⟨γ₀, hγ₀α, hBdd₀⟩ => ?_⟩
  · obtain ⟨_, γ, hγ, U, hUP, rfl, α, hα, hαUZ, hMin⟩ := ZFSet.mem_sep.mp hpr
    obtain ⟨α', _, U', _, hEq, hPred⟩ := hZAll _ hαUZ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨γ, hγ, U, hUP, rfl, fsRndPredenseName_of_dom_subset hα hMin.1 hPred hMin.2.1⟩
  · -- Pick the least `γ ∈ α` with `Bdd U γ` by `ZFSet.mem_wf.min`!
    classical
    let S : Set ZFSet.{u} := { γ | γ ∈ α ∧ Bdd U γ }
    have hSne : S.Nonempty := ⟨γ₀, hγ₀α, hBdd₀⟩
    let γMin := ZFSet.mem_wf.min S hSne
    have hMinMem : γMin ∈ S := ZFSet.mem_wf.min_mem S hSne
    have hMinLt : ∀ γ' ∈ γMin, ¬ Bdd U γ' := fun γ' hγ' hBdd' => by
      have hαOrd : ZFSet.IsOrdinal α := by
        rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
        · exact isOrdinal_aleph2In
        · exact isOrdinal_aleph2In.mem h
      exact ZFSet.mem_wf.not_lt_min S ⟨hαOrd.isTransitive _ hMinMem.1 hγ', hBdd'⟩ hγ'
    have hγIns : γMin ∈ insert (aleph2In M) (aleph2In M) := by
      rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
      · exact ZFSet.mem_insert_of_mem _ hMinMem.1
      · exact ZFSet.mem_insert_of_mem _ (isOrdinal_aleph2In.isTransitive _ h hMinMem.1)
    exact ⟨γMin, hMinMem.1, hMinMem.2, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγIns, hUP⟩,
      γMin, hγIns, U, hUP, rfl, α, hαIns, hαUZ, hMinMem.1, hMinMem.2, hMinLt⟩⟩

/-- Subhelper: first-order characterization of `V = fsRndNameProj M β U`. -/
private theorem fsRndSkolem_L2_proj_iff {β U V : ZFSet.{u}}
    (hβ2 : β ∈ aleph2In M) :
    ((∀ z ∈ V, ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u}, ∃ x ∈ fsDomain M (aleph2In M),
        ∃ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mk = ZFSet.pair m k' ∧ ZFSet.pair mk x ∈ U ∧ ∃ q ∈ fsDomain M (aleph2In M),
          z = ZFSet.pair mk q ∧
          (∀ t ∈ q, t ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ aleph1In M, t = ZFSet.pair δ η) ∧
          (∀ t ∈ x, (∃ δ ∈ β, ∃ η ∈ aleph1In M, t = ZFSet.pair δ η) → t ∈ q)) ∧
     (∀ m ∈ ZFSet.omega.{u}, ∀ k' ∈ ZFSet.omega.{u}, ∀ x ∈ fsDomain M (aleph2In M),
        ∀ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
          mk = ZFSet.pair m k' → ZFSet.pair mk x ∈ U →
          ∀ q ∈ fsDomain M (aleph2In M),
          (∀ t ∈ q, t ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ aleph1In M, t = ZFSet.pair δ η) →
          (∀ t ∈ x, (∃ δ ∈ β, ∃ η ∈ aleph1In M, t = ZFSet.pair δ η) → t ∈ q) →
          ZFSet.pair mk q ∈ V)) ↔ V = fsRndNameProj M β U := by
  have hTrans := TransitiveModel.trans (M := M)
  have hβM : β ∈ M := hTrans aleph2In_mem hβ2
  have hβSub2 : β ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ2
  have hRes : ∀ x ∈ fsDomain M (aleph2In M), ∀ q,
      ((∀ t ∈ q, t ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ aleph1In M, t = ZFSet.pair δ η) ∧
       (∀ t ∈ x, (∃ δ ∈ β, ∃ η ∈ aleph1In M, t = ZFSet.pair δ η) → t ∈ q)) ↔
      q = restrict x β := fun x hx2 q => by
    constructor
    · rintro ⟨h1, h2⟩; ext t; rw [mem_restrict]; constructor
      · intro ht; obtain ⟨htx, δ, hδ, η, _, rfl⟩ := h1 t ht; exact ⟨htx, δ, hδ, η, rfl⟩
      · rintro ⟨htx, δ, hδ, η, rfl⟩
        exact h2 _ htx ⟨δ, hδ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 htx)).2, rfl⟩
    · rintro rfl; refine ⟨fun t ht => ?_, fun t htx ⟨δ, hδ, η, _, hE⟩ =>
        mem_restrict.mpr ⟨htx, δ, hδ, η, hE⟩⟩
      obtain ⟨htx, δ, hδ, η, rfl⟩ := mem_restrict.mp ht
      exact ⟨htx, δ, hδ, η,
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 htx)).2, rfl⟩
  constructor
  · rintro ⟨h1, h2⟩; ext z; simp only [fsRndNameProj, ZFSet.mem_sep]; constructor
    · intro hz
      obtain ⟨m, hmW, k', hk'W, x, hx2, _, _, rfl, hInU, q, _, rfl, hR1, hR2⟩ := h1 z hz
      have hqEq := (hRes x hx2 q).mp ⟨hR1, hR2⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩,
        hqEq ▸ restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hx2⟩,
        m, hmW, k', hk'W, x, hx2, hInU, hqEq ▸ rfl⟩
    · rintro ⟨_, m, hmW, k', hk'W, x, hx2, hInU, rfl⟩
      exact h2 m hmW k' hk'W x hx2 _ (ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩) rfl hInU
        (restrict x β) (fsDomain_mono hβM aleph2In_mem hβSub2
          (restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hx2))
        ((hRes x hx2 _).mpr rfl).1 ((hRes x hx2 _).mpr rfl).2
  · rintro rfl; refine ⟨fun z hz => ?_, fun m hmW k' hk'W x hx2 mk _ hmk hInU q _ hR1 hR2 => ?_⟩
    · obtain ⟨_, m, hmW, k', hk'W, x, hx2, hInU, rfl⟩ := ZFSet.mem_sep.mp hz
      exact ⟨m, hmW, k', hk'W, x, hx2, _, ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩, rfl, hInU,
        restrict x β, fsDomain_mono hβM aleph2In_mem hβSub2
          (restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hx2), rfl, (hRes x hx2 _).mpr rfl⟩
    · rw [hmk] at hInU ⊢
      have hqEq := (hRes x hx2 q).mp ⟨hR1, hR2⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩,
        hqEq ▸ restrict_mem_fsDomain aleph2In_mem hβM hβSub2 hx2⟩,
        m, hmW, k', hk'W, x, hx2, hInU, hqEq ▸ rfl⟩

/-- Subhelper: membership in `M` of the triple index set `Idx` for `fsRndSkolem_L2`. -/
private theorem fsRndSkolem_L2_Idx_mem {Z : ZFSet.{u}} (hZM : Z ∈ M) :
    let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))
    let PCont := TransitiveModel.powersetIn M Cont
    ZFSet.sep (fun p => ∃ a ∈ Z, ∃ z ∈ Cont, ∃ β ∈ aleph2In M,
      p = ZFSet.pair a (ZFSet.pair z β) ∧
      ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ U ∈ PCont,
        a = ZFSet.pair α U ∧ z ∈ U ∧ β ∈ α ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u}, ∃ x ∈ fsDomain M (aleph2In M),
          z = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x)
      (ZFSet.prod Z (ZFSet.prod Cont (aleph2In M))) ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  have hPContM := TransitiveModel.powersetIn_mem hContM
  have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ a ∈ σ 1, ∃ z ∈ σ 2, ∃ β ∈ σ 3, ∃ zb ∈ σ 4, zb = ZFSet.pair z β ∧ σ 0 = ZFSet.pair a zb ∧
        ∃ α ∈ σ 5, ∃ U ∈ σ 6, a = ZFSet.pair α U ∧ z ∈ U ∧ β ∈ α ∧
        ∃ m ∈ σ 7, ∃ k' ∈ σ 7, ∃ x ∈ σ 9, ∃ mk ∈ σ 8, mk = ZFSet.pair m k' ∧
          z = ZFSet.pair mk x ∧ ∃ η ∈ σ 10, ZFSet.pair β η ∈ x) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
      ((PureDelta0.isPair 2 1 0).and ((PureDelta0.isPair 3 0 4).and
        (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.isPair 1 0 5).and
          ((PureDelta0.mem 4 0).and ((PureDelta0.mem 3 1).and
            (PureDelta0.bex 13 (PureDelta0.bex 14 (PureDelta0.bex 17 (PureDelta0.bex 17
              ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 8).and
                (PureDelta0.bex 20 (PureDelta0.pair_mem 8 0 2))))))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [Z, ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
    ZFSet.omega.{u}) (fsDomain M (aleph2In M)), aleph2In M,
    ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))
      (aleph2In M), insert (aleph2In M) (aleph2In M), TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
    ZFSet.omega.{u}, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, fsDomain M (aleph2In M),
    aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hZM
      · exact hContM
      · exact aleph2In_mem
      · exact TransitiveModel.prod_mem hContM aleph2In_mem
      · exact hIns2M
      · exact hPContM
      · exact hW
      · exact hWW
      · exact hP2M
      · exact h1M)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun a => and_congr_right fun _ => exists_congr fun z =>
      and_congr_right fun hzC => exists_congr fun β => and_congr_right fun hβ2 => ?_
    constructor
    · rintro ⟨_, _, rfl, hEq, α, hα, U, hUP, hA, hzU, hβα, m, hmW, k', hk'W, x, hx2, _, _, rfl,
          hZ, η, _, hβη⟩
      exact ⟨hEq, α, hα, U, hUP, hA, hzU, hβα, m, hmW, k', hk'W, x, hx2, hZ, mem_dom.mpr ⟨η, hβη⟩⟩
    · rintro ⟨hEq, α, hα, U, hUP, hA, hzU, hβα, m, hmW, k', hk'W, x, hx2, hZ, hβD⟩
      obtain ⟨η, hβη⟩ := mem_dom.mp hβD
      exact ⟨ZFSet.pair z β, ZFSet.pair_mem_prod.mpr ⟨hzC, hβ2⟩, rfl, hEq, α, hα, U, hUP, hA,
        hzU, hβα, m, hmW, k', hk'W, x, hx2, ZFSet.pair m k',
        ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩, rfl, hZ, η,
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hβη)).2, hβη⟩)
    (TransitiveModel.prod_mem hZM (TransitiveModel.prod_mem hContM aleph2In_mem))

/-- Subhelper: membership in `M` of the projection closure set `Y₂` for `fsRndSkolem_L2`. -/
private theorem fsRndSkolem_L2_Y2_mem {book Z : ZFSet.{u}} (hZM : Z ∈ M)
    (hZAll : ∀ pr ∈ Z, ∃ α ∈ insert (aleph2In M) (aleph2In M),
      ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        pr = ZFSet.pair α U ∧ fsRndPredenseName M (fsIterLe M book (aleph2In M)) α U) :
    let Ins2 := insert (aleph2In M) (aleph2In M)
    let PCont := TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))
    let Fib (α U : ZFSet.{u}) : ZFSet.{u} :=
      ZFSet.sep (fun pr => ∃ β ∈ α,
        (∃ z ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u},
          ∃ x ∈ fsDomain M (aleph2In M), z = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x) ∧
        pr = ZFSet.pair β (fsRndNameProj M β U)) (ZFSet.prod Ins2 PCont)
    ZFSet.sep (fun pr => ∃ α ∈ Ins2, ∃ U ∈ PCont, ZFSet.pair α U ∈ Z ∧ pr ∈ Fib α U)
      (ZFSet.prod Ins2 PCont) ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  have hPContM := TransitiveModel.powersetIn_mem hContM
  have hUnivM := TransitiveModel.prod_mem hIns2M hPContM
  have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ α ∈ σ 1, ∃ U ∈ σ 2, ZFSet.pair α U ∈ σ 3 ∧ ∃ β ∈ α,
        (∃ z ∈ U, ∃ m ∈ σ 4, ∃ k' ∈ σ 4, ∃ x ∈ σ 6, ∃ mk ∈ σ 5,
          mk = ZFSet.pair m k' ∧ z = ZFSet.pair mk x ∧ ∃ η ∈ σ 7, ZFSet.pair β η ∈ x) ∧
        ∃ V ∈ σ 2, σ 0 = ZFSet.pair β V ∧
          (∀ z ∈ V, ∃ m ∈ σ 4, ∃ k' ∈ σ 4, ∃ x ∈ σ 6, ∃ mk ∈ σ 5,
            mk = ZFSet.pair m k' ∧ ZFSet.pair mk x ∈ U ∧ ∃ q ∈ σ 6, z = ZFSet.pair mk q ∧
            (∀ t ∈ q, t ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ σ 7, t = ZFSet.pair δ η) ∧
            (∀ t ∈ x, (∃ δ ∈ β, ∃ η ∈ σ 7, t = ZFSet.pair δ η) → t ∈ q)) ∧
          (∀ m ∈ σ 4, ∀ k' ∈ σ 4, ∀ x ∈ σ 6, ∀ mk ∈ σ 5,
            mk = ZFSet.pair m k' → ZFSet.pair mk x ∈ U →
            ∀ q ∈ σ 6, (∀ t ∈ q, t ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ σ 7, t = ZFSet.pair δ η) →
            (∀ t ∈ x, (∃ δ ∈ β, ∃ η ∈ σ 7, t = ZFSet.pair δ η) → t ∈ q) →
            ZFSet.pair mk q ∈ V)) := by
    let hInS := PureDelta0.bex 1 (PureDelta0.bex 8 (PureDelta0.bex 9 (PureDelta0.bex 12
      (PureDelta0.bex 12 ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 4).and
        (PureDelta0.bex 15 (PureDelta0.pair_mem 6 0 2))))))))
    let hR1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        (∀ t ∈ τ 0, t ∈ τ 2 ∧ ∃ δ ∈ τ 7, ∃ η ∈ τ 17, t = ZFSet.pair δ η) ∧
        (∀ t ∈ τ 2, (∃ δ ∈ τ 7, ∃ η ∈ τ 17, t = ZFSet.pair δ η) → t ∈ τ 0)) :=
      (PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
        (PureDelta0.bex 8 (PureDelta0.bex 19 (PureDelta0.isPair 1 0 2))))).and
       (PureDelta0.ball 2 ((PureDelta0.bex 8 (PureDelta0.bex 19 (PureDelta0.isPair 1 0 2))).imp
        (PureDelta0.mem 0 1)))
    let hR2a : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        ∀ t ∈ τ 0, t ∈ τ 2 ∧ ∃ δ ∈ τ 6, ∃ η ∈ τ 16, t = ZFSet.pair δ η) :=
      PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
        (PureDelta0.bex 7 (PureDelta0.bex 18 (PureDelta0.isPair 1 0 2))))
    let hR2b : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        ∀ t ∈ τ 2, (∃ δ ∈ τ 6, ∃ η ∈ τ 16, t = ZFSet.pair δ η) → t ∈ τ 0) :=
      PureDelta0.ball 2 ((PureDelta0.bex 7 (PureDelta0.bex 18 (PureDelta0.isPair 1 0 2))).imp
        (PureDelta0.mem 0 1))
    let hPF := PureDelta0.ball 0 (PureDelta0.bex 9 (PureDelta0.bex 10 (PureDelta0.bex 13
      (PureDelta0.bex 13 ((PureDelta0.isPair 3 2 0).and ((PureDelta0.pair_mem 0 1 7).and
        (PureDelta0.bex 15 ((PureDelta0.isPair 1 0 5).and hR1))))))))
    let hPB := PureDelta0.ball 8 (PureDelta0.ball 9 (PureDelta0.ball 12 (PureDelta0.ball 12
      ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.pair_mem 0 1 6).imp
        (PureDelta0.ball 14 (hR2a.imp (hR2b.imp (PureDelta0.pair_mem 1 0 5)))))))))
    exact PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
      (PureDelta0.bex 1 (hInS.and (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 4).and
        (hPF.and hPB)))))))
  have hD1 := hRaw.toDefinable1 (M := M) [insert (aleph2In M) (aleph2In M),
    TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
    Z, ZFSet.omega.{u}, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, fsDomain M (aleph2In M),
    aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hIns2M
      · exact hPContM
      · exact hZM
      · exact hW
      · exact hWW
      · exact hP2M
      · exact h1M)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun hαIns => exists_congr fun U =>
      and_congr_right fun hUP => and_congr_right fun hαUZ => ?_
    have hUM : U ∈ M := hTrans hPContM hUP
    obtain ⟨α', _, U', _, hEq', hPred⟩ := hZAll _ hαUZ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
    simp only [ZFSet.mem_sep]
    constructor
    · rintro ⟨β, hβα, ⟨z, hzU, m, hmW, k', hk'W, x, hx2, _, _, rfl, hZ, η, _, hβη⟩,
          V, hVP, hEq, hProj⟩
      have hβ2 : β ∈ aleph2In M := by
        rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
        · exact hβα
        · exact isOrdinal_aleph2In.isTransitive _ h hβα
      have hVEq := (fsRndSkolem_L2_proj_iff (M := M) hβ2).mp hProj
      exact ⟨hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hβ2, hVP⟩, β, hβα,
        ⟨z, hzU, m, hmW, k', hk'W, x, hx2, hZ, mem_dom.mpr ⟨η, hβη⟩⟩, hVEq ▸ hEq⟩
    · rintro ⟨_, β, hβα, ⟨z, hzU, m, hmW, k', hk'W, x, hx2, hZ, hβD⟩, hEq⟩
      have hβ2 : β ∈ aleph2In M := by
        rcases ZFSet.mem_insert_iff.mp hαIns with rfl | h
        · exact hβα
        · exact isOrdinal_aleph2In.isTransitive _ h hβα
      have hProjPCont := fsRndNameProj_mem_pcont (M := M) hβ2 hUM
      obtain ⟨η, hβη⟩ := mem_dom.mp hβD
      exact ⟨β, hβα, ⟨z, hzU, m, hmW, k', hk'W, x, hx2, ZFSet.pair m k',
        ZFSet.pair_mem_prod.mpr ⟨hmW, hk'W⟩, rfl, hZ, η,
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1 hβη)).2, hβη⟩,
        fsRndNameProj M β U, hProjPCont, hEq, (fsRndSkolem_L2_proj_iff (M := M) hβ2).mpr rfl⟩)
    hUnivM

/-- Subhelper: membership and countability of `AZ := { (a, z) ∈ Z × Cont | z ∈ snd a }`. -/
private theorem fsRndSkolem_L2_AZ_mem_and_cnt {book Z : ZFSet.{u}}
    (hZM : Z ∈ M) (hZCnt : IsCountableIn M Z)
    (hZAll : ∀ pr ∈ Z, ∃ α ∈ insert (aleph2In M) (aleph2In M),
      ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        pr = ZFSet.pair α U ∧ fsRndPredenseName M (fsIterLe M book (aleph2In M)) α U) :
    let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))
    let PCont := TransitiveModel.powersetIn M Cont
    let AZ := ZFSet.sep (fun p => ∃ a ∈ Z, ∃ z ∈ Cont, p = ZFSet.pair a z ∧
      ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ U ∈ PCont, a = ZFSet.pair α U ∧ z ∈ U)
      (ZFSet.prod Z Cont)
    AZ ∈ M ∧ IsCountableIn M AZ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  have hPContM := TransitiveModel.powersetIn_mem hContM
  let AZ := ZFSet.sep (fun p => ∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
      ZFSet.omega.{u}) (fsDomain M (aleph2In M)), p = ZFSet.pair a z ∧
      ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        a = ZFSet.pair α U ∧ z ∈ U)
    (ZFSet.prod Z (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (fsDomain M (aleph2In M))))
  have hAZM : AZ ∈ M := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ a ∈ σ 1, ∃ z ∈ σ 2, σ 0 = ZFSet.pair a z ∧
          ∃ α ∈ σ 3, ∃ U ∈ σ 4, a = ZFSet.pair α U ∧ z ∈ U) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.mem 2 0))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Z, ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
      ZFSet.omega.{u}) (fsDomain M (aleph2In M)), insert (aleph2In M) (aleph2In M),
      TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hZM
        · exact hContM
        · exact hIns2M
        · exact hPContM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hZM hContM)
  refine ⟨hAZM, ?_⟩
  let FamA := ZFSet.sep (fun S => ∃ a ∈ Z, ∀ p, p ∈ S ↔ p ∈ AZ ∧ ∃ z, p = ZFSet.pair a z)
    (TransitiveModel.powersetIn M AZ)
  have hFamAM : FamA ∈ M := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ a ∈ σ 1, (∀ p ∈ σ 0, p ∈ σ 2 ∧ ∃ z ∈ σ 3, p = ZFSet.pair a z) ∧
          (∀ p ∈ σ 2, (∃ z ∈ σ 3, p = ZFSet.pair a z) → p ∈ σ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 5 (PureDelta0.isPair 2 0 1)))).and
        (PureDelta0.ball 3 ((PureDelta0.bex 5 (PureDelta0.isPair 2 0 1)).imp
          (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [Z, AZ, ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
      ZFSet.omega.{u}) (fsDomain M (aleph2In M))] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun a => and_congr_right fun _ => ?_
      constructor
      · rintro ⟨h1, h2⟩ p
        exact ⟨fun hp => let ⟨hA, z, _, hE⟩ := h1 p hp; ⟨hA, z, hE⟩,
          fun ⟨hA, z, hE⟩ => h2 p hA ⟨z,
            (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset (hE ▸ hA))).2, hE⟩⟩
      · intro h; refine ⟨fun p hp => let ⟨hA, z, hE⟩ := (h p).mp hp
          ⟨hA, z, (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset (hE ▸ hA))).2, hE⟩,
          fun p hA ⟨z, _, hE⟩ => (h p).mpr ⟨hA, z, hE⟩⟩) (TransitiveModel.powersetIn_mem hAZM)
  have hSliceA : ∀ a ∈ Z, ∃ Sa ∈ FamA, ∀ p, p ∈ Sa ↔ p ∈ AZ ∧ ∃ z, p = ZFSet.pair a z :=
    fun a ha => by
      let Sa := ZFSet.sep (fun p => ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
        ZFSet.omega.{u}) (fsDomain M (aleph2In M)), p = ZFSet.pair a z) AZ
      have hSaM : Sa ∈ M := by
        have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} => ∃ z ∈ σ 1, σ 0 = ZFSet.pair (σ 2) z) :=
          PureDelta0.bex 1 (PureDelta0.isPair 3 0 1)
        have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
          ZFSet.omega.{u}) (fsDomain M (aleph2In M)), a] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact hContM
            · exact hTrans hZM ha)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hAZM
      have hSp : ∀ p, p ∈ Sa ↔ p ∈ AZ ∧ ∃ z, p = ZFSet.pair a z := fun p => by
        simp only [Sa, ZFSet.mem_sep]
        exact ⟨fun ⟨hA, z, _, hE⟩ => ⟨hA, z, hE⟩,
          fun ⟨hA, z, hE⟩ => ⟨hA, z,
            (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset (hE ▸ hA))).2, hE⟩⟩
      exact ⟨Sa, ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hAZM).mpr ⟨hSaM, ZFSet.sep_subset⟩, a, ha, hSp⟩, hSp⟩
  have hFamACnt : IsCountableIn M FamA := by
    let surjA := ZFSet.sep (fun pr => ∃ a ∈ Z, ∃ S ∈ FamA, pr = ZFSet.pair a S ∧
      ∀ p, p ∈ S ↔ p ∈ AZ ∧ ∃ z, p = ZFSet.pair a z) (ZFSet.prod Z FamA)
    have hSurjAM : surjA ∈ M := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ a ∈ σ 1, ∃ S ∈ σ 2, σ 0 = ZFSet.pair a S ∧
            (∀ p ∈ S, p ∈ σ 3 ∧ ∃ z ∈ σ 4, p = ZFSet.pair a z) ∧
            (∀ p ∈ σ 3, (∃ z ∈ σ 4, p = ZFSet.pair a z) → p ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
            (PureDelta0.bex 7 (PureDelta0.isPair 3 0 1)))).and
           (PureDelta0.ball 5 ((PureDelta0.bex 7 (PureDelta0.isPair 3 0 1)).imp
            (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [Z, FamA, AZ, ZFSet.prod (ZFSet.prod
        ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun a => and_congr_right fun _ => exists_congr fun S =>
          and_congr_right fun _ => and_congr_right fun _ => ?_
        constructor
        · rintro ⟨h1, h2⟩ p
          exact ⟨fun hp => let ⟨hA, z, _, hE⟩ := h1 p hp; ⟨hA, z, hE⟩,
            fun ⟨hA, z, hE⟩ => h2 p hA ⟨z,
              (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset (hE ▸ hA))).2, hE⟩⟩
        · intro h; refine ⟨fun p hp => let ⟨hA, z, hE⟩ := (h p).mp hp
            ⟨hA, z, (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset (hE ▸ hA))).2, hE⟩,
            fun p hA ⟨z, _, hE⟩ => (h p).mpr ⟨hA, z, hE⟩⟩)
        (TransitiveModel.prod_mem hZM hFamAM)
    exact hasInjectionIn_trans hFamAM hZM hW (hasInjectionIn_of_hasSurjectionIn hFamAM hZM
      ⟨surjA, hSurjAM, ⟨ZFSet.sep_subset, fun a ha => by
        obtain ⟨Sa, hSaFam, hSaSpec⟩ := hSliceA a ha
        refine ⟨Sa, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hSaFam⟩, a, ha, Sa, hSaFam,
          rfl, hSaSpec⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hP, hSp⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ZFSet.ext fun p => (hSp p).trans (hSaSpec p).symm⟩, fun S hS => by
        obtain ⟨_, a, ha, hSp⟩ := ZFSet.mem_sep.mp hS
        exact ⟨a, ha, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hS⟩, a, ha, S, hS,
          rfl, hSp⟩⟩⟩) hZCnt
  have hAZEq : AZ = ZFSet.sUnion FamA := by
    ext p; rw [ZFSet.mem_sUnion]; constructor
    · intro hp
      obtain ⟨_, a, ha, z, _, rfl, _⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨Sa, hSaFam, hSp⟩ := hSliceA a ha
      exact ⟨Sa, hSaFam, (hSp _).mpr ⟨hp, z, rfl⟩⟩
    · rintro ⟨S, hSF, hpS⟩
      exact ((TransitiveModel.mem_powersetIn hAZM).mp (ZFSet.mem_sep.mp hSF).1).2 hpS
  change IsCountableIn M AZ; rw [hAZEq]
  refine isCountableIn_sUnion_of_isCountableIn hFamAM hFamACnt fun S hSF => ?_
  obtain ⟨hSP, a, ha, hSp⟩ := ZFSet.mem_sep.mp hSF
  have hSM : S ∈ M := hTrans (TransitiveModel.powersetIn_mem hAZM) hSP
  obtain ⟨α, _, U, hUP, rfl, hPred⟩ := hZAll a ha
  have hUM : U ∈ M := hTrans hPContM hUP
  let projU := ZFSet.sep (fun pr => ∃ p ∈ S, ∃ z ∈ U, pr = ZFSet.pair p z ∧
    p = ZFSet.pair (ZFSet.pair α U) z) (ZFSet.prod S U)
  have hProjUM : projU ∈ M := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ p ∈ σ 1, ∃ z ∈ σ 2, σ 0 = ZFSet.pair p z ∧ p = ZFSet.pair (σ 3) z) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.isPair 5 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [S, U, ZFSet.pair α U] (fun t ht => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
      rcases ht with rfl | rfl | rfl
      · exact hSM
      · exact hUM
      · exact hTrans hZM ha)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hSM hUM)
  refine hasInjectionIn_trans hSM hUM hW ⟨projU, hProjUM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩,
    fun p₁ _ p₂ _ z _ h1 h2 => ?_⟩ hPred.2.1
  · obtain ⟨hAZp, z, rfl⟩ := (hSp p).mp hp
    obtain ⟨_, _, _, _, _, hEq', α', _, U', _, hA', hzU'⟩ := ZFSet.mem_sep.mp hAZp
    obtain ⟨hAA, rfl⟩ := ZFSet.pair_inj.mp hEq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hAA.trans hA')
    refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hzU'⟩, _, hp, z, hzU', rfl, rfl⟩,
      fun z' hz' => ?_⟩
    obtain ⟨_, _, _, _, _, hP, hE⟩ := ZFSet.mem_sep.mp hz'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact (ZFSet.pair_inj.mp hE).2.symm
  · obtain ⟨_, _, _, _, _, hP1, hE1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hP2, hE2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
    exact hE1.trans hE2.symm

/-- Subhelper: membership and countability of the fiber family `FamI` for `Idx`. -/
private theorem fsRndSkolem_L2_FamI_mem_and_cnt {Z AZ Idx : ZFSet.{u}}
    (hZM : Z ∈ M) (hAZM : AZ ∈ M) (hAZCnt : IsCountableIn M AZ) (hIdxM : Idx ∈ M)
    (hAZEl : ∀ az ∈ AZ, ∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (fsDomain M (aleph2In M)), az = ZFSet.pair a z) :
    let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))
    let FamI := ZFSet.sep (fun S => ∃ az ∈ AZ, ∀ p, p ∈ S ↔ p ∈ Idx ∧
      ∃ a ∈ Z, ∃ z ∈ Cont, az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
        p = ZFSet.pair a (ZFSet.pair z β)) (TransitiveModel.powersetIn M Idx)
    FamI ∈ M ∧ IsCountableIn M FamI ∧
      ∀ az ∈ AZ, ∃ S ∈ FamI, ∀ p, p ∈ S ↔ p ∈ Idx ∧
        ∃ a ∈ Z, ∃ z ∈ Cont, az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
          p = ZFSet.pair a (ZFSet.pair z β) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  let FamI := ZFSet.sep (fun S => ∃ az ∈ AZ, ∀ p, p ∈ S ↔ p ∈ Idx ∧
      ∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (fsDomain M (aleph2In M)), az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
        p = ZFSet.pair a (ZFSet.pair z β)) (TransitiveModel.powersetIn M Idx)
  have hFamIM : FamI ∈ M := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ az ∈ σ 1,
          (∀ p ∈ σ 0, p ∈ σ 2 ∧ ∃ a ∈ σ 3, ∃ z ∈ σ 4, az = ZFSet.pair a z ∧
            ∃ β ∈ σ 5, ∃ zb ∈ σ 6, zb = ZFSet.pair z β ∧ p = ZFSet.pair a zb) ∧
          (∀ p ∈ σ 2, (∃ a ∈ σ 3, ∃ z ∈ σ 4, az = ZFSet.pair a z ∧
            ∃ β ∈ σ 5, ∃ zb ∈ σ 6, zb = ZFSet.pair z β ∧ p = ZFSet.pair a zb) → p ∈ σ 0)) := by
      let hEx : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
          ∃ a ∈ τ 5, ∃ z ∈ τ 6, τ 1 = ZFSet.pair a z ∧
            ∃ β ∈ τ 7, ∃ zb ∈ τ 8, zb = ZFSet.pair z β ∧ τ 0 = ZFSet.pair a zb) :=
        PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.isPair 2 1 0).and
            (PureDelta0.isPair 3 0 4))))))
      exact PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and hEx)).and
        (PureDelta0.ball 3 (hEx.imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [AZ, Idx, Z, ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
      ZFSet.omega.{u}) (fsDomain M (aleph2In M)), aleph2In M,
      ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (fsDomain M (aleph2In M))) (aleph2In M)] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hAZM
          · exact hIdxM
          · exact hZM
          · exact hContM
          · exact aleph2In_mem
          · exact TransitiveModel.prod_mem hContM aleph2In_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun az => and_congr_right fun _ => ?_
      have hIff : ∀ p, (∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M (aleph2In M)), az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
            ∃ zb ∈ ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
              (fsDomain M (aleph2In M))) (aleph2In M), zb = ZFSet.pair z β ∧
              p = ZFSet.pair a zb) ↔
          (∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
            (fsDomain M (aleph2In M)), az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
            p = ZFSet.pair a (ZFSet.pair z β)) := fun p =>
        exists_congr fun a => and_congr_right fun _ => exists_congr fun z =>
          and_congr_right fun hzC => and_congr_right fun _ => exists_congr fun β =>
          and_congr_right fun hβ2 =>
          ⟨fun ⟨_, _, rfl, h⟩ => h,
           fun h => ⟨ZFSet.pair z β, ZFSet.pair_mem_prod.mpr ⟨hzC, hβ2⟩, rfl, h⟩⟩
      exact ⟨fun ⟨h1, h2⟩ p => ⟨fun hp => let ⟨hI, hE⟩ := h1 p hp; ⟨hI, (hIff p).mp hE⟩,
          fun ⟨hI, hE⟩ => h2 p hI ((hIff p).mpr hE)⟩,
        fun h => ⟨fun p hp => let ⟨hI, hE⟩ := (h p).mp hp; ⟨hI, (hIff p).mpr hE⟩,
          fun p hI hE => (h p).mpr ⟨hI, (hIff p).mp hE⟩⟩⟩) (TransitiveModel.powersetIn_mem hIdxM)
  have hSliceI : ∀ az ∈ AZ, ∃ S ∈ FamI, ∀ p, p ∈ S ↔ p ∈ Idx ∧
      ∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (fsDomain M (aleph2In M)), az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
        p = ZFSet.pair a (ZFSet.pair z β) := fun az haz => by
    obtain ⟨a, ha, z, hzC, rfl⟩ := hAZEl az haz
    let S := ZFSet.sep (fun p => ∃ β ∈ aleph2In M, p = ZFSet.pair a (ZFSet.pair z β)) Idx
    have hSM : S ∈ M := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ β ∈ σ 1, ∃ zb ∈ σ 2, zb = ZFSet.pair (σ 3) β ∧ σ 0 = ZFSet.pair (σ 4) zb) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 1 0).and
          (PureDelta0.isPair 6 0 2)))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M,
        ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M (aleph2In M))) (aleph2In M), z, a] (fun t ht => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
            rcases ht with rfl | rfl | rfl | rfl
            · exact aleph2In_mem
            · exact TransitiveModel.prod_mem hContM aleph2In_mem
            · exact hTrans hContM hzC
            · exact hTrans hZM ha)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun β => and_congr_right fun hβ2 => ?_
        exact ⟨fun ⟨_, _, rfl, h⟩ => h,
          fun h => ⟨ZFSet.pair z β, ZFSet.pair_mem_prod.mpr ⟨hzC, hβ2⟩, rfl, h⟩⟩) hIdxM
    have hSpec : ∀ p, p ∈ S ↔ p ∈ Idx ∧ ∃ a' ∈ Z, ∃ z' ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
        ZFSet.omega.{u}) (fsDomain M (aleph2In M)), ZFSet.pair a z = ZFSet.pair a' z' ∧
        ∃ β ∈ aleph2In M, p = ZFSet.pair a' (ZFSet.pair z' β) := fun p => by
      simp only [S, ZFSet.mem_sep]
      exact ⟨fun ⟨hI, β, hβ2, hE⟩ => ⟨hI, a, ha, z, hzC, rfl, β, hβ2, hE⟩,
        fun ⟨hI, a', _, z', _, hEq, β, hβ2, hE⟩ => by
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact ⟨hI, β, hβ2, hE⟩⟩
    exact ⟨S, ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hIdxM).mpr
      ⟨hSM, ZFSet.sep_subset⟩, ZFSet.pair a z, haz, hSpec⟩, hSpec⟩
  have hFamICnt : IsCountableIn M FamI := by
    let surjI := ZFSet.sep (fun pr => ∃ az ∈ AZ, ∃ S ∈ FamI, pr = ZFSet.pair az S ∧
      ∀ p, p ∈ S ↔ p ∈ Idx ∧ ∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
        ZFSet.omega.{u}) (fsDomain M (aleph2In M)), az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
        p = ZFSet.pair a (ZFSet.pair z β)) (ZFSet.prod AZ FamI)
    have hSurjIM : surjI ∈ M := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ az ∈ σ 1, ∃ S ∈ σ 2, σ 0 = ZFSet.pair az S ∧
            (∀ p ∈ S, p ∈ σ 3 ∧ ∃ a ∈ σ 4, ∃ z ∈ σ 5, az = ZFSet.pair a z ∧
              ∃ β ∈ σ 6, ∃ zb ∈ σ 7, zb = ZFSet.pair z β ∧ p = ZFSet.pair a zb) ∧
            (∀ p ∈ σ 3, (∃ a ∈ σ 4, ∃ z ∈ σ 5, az = ZFSet.pair a z ∧
              ∃ β ∈ σ 6, ∃ zb ∈ σ 7, zb = ZFSet.pair z β ∧ p = ZFSet.pair a zb) → p ∈ S)) := by
        let hEx : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            ∃ a ∈ τ 7, ∃ z ∈ τ 8, τ 2 = ZFSet.pair a z ∧
              ∃ β ∈ τ 9, ∃ zb ∈ τ 10, zb = ZFSet.pair z β ∧ τ 0 = ZFSet.pair a zb) :=
          PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 1 0 4).and
            (PureDelta0.bex 11 (PureDelta0.bex 13 ((PureDelta0.isPair 2 1 0).and
              (PureDelta0.isPair 3 0 4))))))
        exact PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and hEx)).and
           (PureDelta0.ball 5 (hEx.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [AZ, FamI, Idx, Z, ZFSet.prod (ZFSet.prod
        ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)), aleph2In M,
        ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M (aleph2In M))) (aleph2In M)] (fun t ht => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
            rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl
            · exact hAZM
            · exact hFamIM
            · exact hIdxM
            · exact hZM
            · exact hContM
            · exact aleph2In_mem
            · exact TransitiveModel.prod_mem hContM aleph2In_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun az => and_congr_right fun _ => exists_congr fun S =>
          and_congr_right fun _ => and_congr_right fun _ => ?_
        have hIff : ∀ p, (∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
            (fsDomain M (aleph2In M)), az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
              ∃ zb ∈ ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
                (fsDomain M (aleph2In M))) (aleph2In M), zb = ZFSet.pair z β ∧
                p = ZFSet.pair a zb) ↔
            (∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
              (fsDomain M (aleph2In M)), az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
              p = ZFSet.pair a (ZFSet.pair z β)) := fun p =>
          exists_congr fun a => and_congr_right fun _ => exists_congr fun z =>
            and_congr_right fun hzC => and_congr_right fun _ => exists_congr fun β =>
            and_congr_right fun hβ2 =>
            ⟨fun ⟨_, _, rfl, h⟩ => h,
             fun h => ⟨ZFSet.pair z β, ZFSet.pair_mem_prod.mpr ⟨hzC, hβ2⟩, rfl, h⟩⟩
        exact ⟨fun ⟨h1, h2⟩ p => ⟨fun hp => let ⟨hI, hE⟩ := h1 p hp; ⟨hI, (hIff p).mp hE⟩,
            fun ⟨hI, hE⟩ => h2 p hI ((hIff p).mpr hE)⟩,
          fun h => ⟨fun p hp => let ⟨hI, hE⟩ := (h p).mp hp; ⟨hI, (hIff p).mpr hE⟩,
            fun p hI hE => (h p).mpr ⟨hI, (hIff p).mp hE⟩⟩⟩)
        (TransitiveModel.prod_mem hAZM hFamIM)
    exact hasInjectionIn_trans hFamIM hAZM hW (hasInjectionIn_of_hasSurjectionIn hFamIM hAZM
      ⟨surjI, hSurjIM, ⟨ZFSet.sep_subset, fun az haz => by
        obtain ⟨S, hSF, hSp⟩ := hSliceI az haz
        refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haz, hSF⟩, az, haz, S, hSF,
          rfl, hSp⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hP, hSp'⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        exact ZFSet.ext fun p => (hSp' p).trans (hSp p).symm⟩, fun S hS => by
        obtain ⟨_, az, haz, hSp⟩ := ZFSet.mem_sep.mp hS
        exact ⟨az, haz, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haz, hS⟩, az, haz, S, hS,
          rfl, hSp⟩⟩⟩) hAZCnt
  exact ⟨hFamIM, hFamICnt, hSliceI⟩

/-- Subhelper: countability of the triple index set `Idx` for `fsRndSkolem_L2`. -/
private theorem fsRndSkolem_L2_Idx_cnt {book Z : ZFSet.{u}}
    (hZM : Z ∈ M) (hZCnt : IsCountableIn M Z)
    (hZAll : ∀ pr ∈ Z, ∃ α ∈ insert (aleph2In M) (aleph2In M),
      ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        pr = ZFSet.pair α U ∧ fsRndPredenseName M (fsIterLe M book (aleph2In M)) α U) :
    let Cont := ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))
    let PCont := TransitiveModel.powersetIn M Cont
    IsCountableIn M (ZFSet.sep (fun p => ∃ a ∈ Z, ∃ z ∈ Cont, ∃ β ∈ aleph2In M,
      p = ZFSet.pair a (ZFSet.pair z β) ∧
      ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ U ∈ PCont,
        a = ZFSet.pair α U ∧ z ∈ U ∧ β ∈ α ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u}, ∃ x ∈ fsDomain M (aleph2In M),
          z = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x)
      (ZFSet.prod Z (ZFSet.prod Cont (aleph2In M)))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  let Idx := ZFSet.sep (fun p => ∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
      ZFSet.omega.{u}) (fsDomain M (aleph2In M)), ∃ β ∈ aleph2In M,
      p = ZFSet.pair a (ZFSet.pair z β) ∧
      ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        a = ZFSet.pair α U ∧ z ∈ U ∧ β ∈ α ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u}, ∃ x ∈ fsDomain M (aleph2In M),
          z = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x)
    (ZFSet.prod Z (ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (fsDomain M (aleph2In M))) (aleph2In M)))
  have hIdxM : Idx ∈ M := fsRndSkolem_L2_Idx_mem hZM
  let AZ := ZFSet.sep (fun p => ∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
      ZFSet.omega.{u}) (fsDomain M (aleph2In M)), p = ZFSet.pair a z ∧
      ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        a = ZFSet.pair α U ∧ z ∈ U)
    (ZFSet.prod Z (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (fsDomain M (aleph2In M))))
  obtain ⟨hAZM, hAZCnt⟩ := fsRndSkolem_L2_AZ_mem_and_cnt hZM hZCnt hZAll
  obtain ⟨hFamIM, hFamICnt, hSliceI⟩ := fsRndSkolem_L2_FamI_mem_and_cnt hZM hAZM hAZCnt hIdxM
    (fun az haz => let ⟨_, a, ha, z, hzC, hE, _⟩ := ZFSet.mem_sep.mp haz; ⟨a, ha, z, hzC, hE⟩)
  let FamI := ZFSet.sep (fun S => ∃ az ∈ AZ, ∀ p, p ∈ S ↔ p ∈ Idx ∧
      ∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (fsDomain M (aleph2In M)), az = ZFSet.pair a z ∧ ∃ β ∈ aleph2In M,
        p = ZFSet.pair a (ZFSet.pair z β)) (TransitiveModel.powersetIn M Idx)
  have hIdxEq : Idx = ZFSet.sUnion FamI := by
    ext p; rw [ZFSet.mem_sUnion]; constructor
    · intro hp
      obtain ⟨_, a, ha, z, hzC, β, hβ2, rfl, α, hα, U, hUP, hA, hzU, _⟩ := ZFSet.mem_sep.mp hp
      have haz : ZFSet.pair a z ∈ AZ := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hzC⟩,
        a, ha, z, hzC, rfl, α, hα, U, hUP, hA, hzU⟩
      obtain ⟨S, hSF, hSp⟩ := hSliceI _ haz
      exact ⟨S, hSF, (hSp _).mpr ⟨hp, a, ha, z, hzC, rfl, β, hβ2, rfl⟩⟩
    · rintro ⟨S, hSF, hpS⟩
      exact ((TransitiveModel.mem_powersetIn hIdxM).mp (ZFSet.mem_sep.mp hSF).1).2 hpS
  change IsCountableIn M Idx; rw [hIdxEq]
  refine isCountableIn_sUnion_of_isCountableIn hFamIM hFamICnt fun S hSF => ?_
  obtain ⟨hSP, az, haz, hSp⟩ := ZFSet.mem_sep.mp hSF
  have hSM : S ∈ M := hTrans (TransitiveModel.powersetIn_mem hIdxM) hSP
  obtain ⟨_, a, ha, z, hzC, rfl, _⟩ := ZFSet.mem_sep.mp haz
  obtain ⟨mk, _, x, hx2, rfl⟩ := ZFSet.mem_prod.mp hzC
  have hDomFin := ((mem_fsDomain aleph2In_mem).mp hx2).2.2.2
  have hDomM : dom x ∈ M := dom_mem (hTrans hP2M hx2)
  have hDomCnt : IsCountableIn M (dom x) := by
    obtain ⟨d, f, hfM, hfBij⟩ := hDomFin
    exact hasInjectionIn_trans hDomM (zfNat_mem_omega d |> hTrans hW) hW
      (hasInjectionIn_of_hasSurjectionIn hDomM (hTrans hW (zfNat_mem_omega d))
        ⟨f, hfM, hfBij.1.1, hfBij.2.2⟩)
      (hasInjectionIn_of_subset (hTrans hW (zfNat_mem_omega d))
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega d)))
  let projB := ZFSet.sep (fun pr => ∃ p ∈ S, ∃ β ∈ dom x, pr = ZFSet.pair p β ∧
    p = ZFSet.pair a (ZFSet.pair (ZFSet.pair mk x) β)) (ZFSet.prod S (dom x))
  have hProjBM : projB ∈ M := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∃ p ∈ σ 1, ∃ β ∈ σ 2, σ 0 = ZFSet.pair p β ∧
          ∃ zb ∈ σ 3, zb = ZFSet.pair (σ 4) β ∧ p = ZFSet.pair (σ 5) zb) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.isPair 7 1 0).and (PureDelta0.isPair 8 0 2)))))
    have hD1 := hRaw.toDefinable1 (M := M) [S, dom x,
      ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (fsDomain M (aleph2In M))) (aleph2In M), ZFSet.pair mk x, a] (fun t ht => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
          rcases ht with rfl | rfl | rfl | rfl | rfl
          · exact hSM
          · exact hDomM
          · exact TransitiveModel.prod_mem hContM aleph2In_mem
          · exact hTrans hContM hzC
          · exact hTrans hZM ha)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun p => and_congr_right fun _ => exists_congr fun β =>
        and_congr_right fun hβD => and_congr_right fun _ => ?_
      have hβ2 : β ∈ aleph2In M :=
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain aleph2In_mem).mp hx2).2.1
          (mem_dom.mp hβD).choose_spec)).1
      exact ⟨fun ⟨_, _, rfl, h⟩ => h,
        fun h => ⟨ZFSet.pair (ZFSet.pair mk x) β, ZFSet.pair_mem_prod.mpr ⟨hzC, hβ2⟩, rfl, h⟩⟩)
      (TransitiveModel.prod_mem hSM hDomM)
  refine hasInjectionIn_trans hSM hDomM hW ⟨projB, hProjBM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩,
    fun p₁ _ p₂ _ β _ h1 h2 => ?_⟩ hDomCnt
  · obtain ⟨hIp, a', _, z', _, hAZEq, β, hβ2, rfl⟩ := (hSp p).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hAZEq
    obtain ⟨_, _, _, _, _, _, _, hEqI, _, _, _, _, _, _, _, _, _, _, _, x', _, hZEq, hβDx'⟩ :=
      ZFSet.mem_sep.mp hIp
    obtain ⟨_, hZB⟩ := ZFSet.pair_inj.mp hEqI
    obtain ⟨hZ1, rfl⟩ := ZFSet.pair_inj.mp hZB
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hZ1.trans hZEq)
    refine ⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hβDx'⟩, _, hp, β, hβDx', rfl, rfl⟩,
      fun β' hβ' => ?_⟩
    obtain ⟨_, _, _, _, _, hP, hE⟩ := ZFSet.mem_sep.mp hβ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hE).2).2.symm
  · obtain ⟨_, _, _, _, _, hP1, hE1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hP2, hE2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
    exact hE1.trans hE2.symm

/-- Helper L2 for `fsRndSkolem_step_exists`: given countable `Z ⊆ Univ`, build countable `Y₂ ⊆ Univ`
closing every `(α, U) ∈ Z` under `(β, fsRndNameProj M β U)` for all `β ∈ supp(U)`. -/
theorem fsRndSkolem_L2 {book Z : ZFSet.{u}}
    (hZM : Z ∈ M) (hZCnt : IsCountableIn M Z)
    (hZAll : ∀ pr ∈ Z, ∃ α ∈ insert (aleph2In M) (aleph2In M),
      ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        pr = ZFSet.pair α U ∧ fsRndPredenseName M (fsIterLe M book (aleph2In M)) α U) :
    let Ins2 := insert (aleph2In M) (aleph2In M)
    let PCont := TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))
    ∃ Y₂ ∈ M, Y₂ ⊆ ZFSet.prod Ins2 PCont ∧ IsCountableIn M Y₂ ∧
      (∀ pr ∈ Y₂, ∃ α ∈ Ins2, ∃ U ∈ PCont,
        pr = ZFSet.pair α U ∧ fsRndPredenseName M (fsIterLe M book (aleph2In M)) α U) ∧
      ∀ α ∈ Ins2, ∀ U ∈ PCont, ZFSet.pair α U ∈ Z →
        ∀ β ∈ α, (∃ pr ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u},
          ∃ x ∈ fsDomain M (aleph2In M), pr = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x) →
        ZFSet.pair β (fsRndNameProj M β U) ∈ Y₂ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  have hPContM := TransitiveModel.powersetIn_mem hContM
  let Fib (α U : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun pr => ∃ β ∈ α,
      (∃ z ∈ U, ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u},
        ∃ x ∈ fsDomain M (aleph2In M), z = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x) ∧
      pr = ZFSet.pair β (fsRndNameProj M β U))
      (ZFSet.prod (insert (aleph2In M) (aleph2In M)) (TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))))
  let Y₂ := ZFSet.sep (fun pr => ∃ α ∈ insert (aleph2In M) (aleph2In M),
      ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        ZFSet.pair α U ∈ Z ∧ pr ∈ Fib α U)
    (ZFSet.prod (insert (aleph2In M) (aleph2In M)) (TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))))
  let Idx := ZFSet.sep (fun p => ∃ a ∈ Z, ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
      ZFSet.omega.{u}) (fsDomain M (aleph2In M)), ∃ β ∈ aleph2In M,
      p = ZFSet.pair a (ZFSet.pair z β) ∧
      ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        a = ZFSet.pair α U ∧ z ∈ U ∧ β ∈ α ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ k' ∈ ZFSet.omega.{u}, ∃ x ∈ fsDomain M (aleph2In M),
          z = ZFSet.pair (ZFSet.pair m k') x ∧ β ∈ dom x)
    (ZFSet.prod Z (ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (fsDomain M (aleph2In M))) (aleph2In M)))
  have hIdxM : Idx ∈ M := fsRndSkolem_L2_Idx_mem hZM
  have hY₂M : Y₂ ∈ M := fsRndSkolem_L2_Y2_mem hZM hZAll
  have hIdxCnt : IsCountableIn M Idx := fsRndSkolem_L2_Idx_cnt hZM hZCnt hZAll
  have hY₂Cnt : IsCountableIn M Y₂ := by
    let surjY := ZFSet.sep (fun pr => ∃ p ∈ Idx, ∃ y ∈ Y₂, pr = ZFSet.pair p y ∧
      ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ U ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
      ∃ z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)),
      ∃ β ∈ aleph2In M, p = ZFSet.pair (ZFSet.pair α U) (ZFSet.pair z β) ∧
        y = ZFSet.pair β (fsRndNameProj M β U)) (ZFSet.prod Idx Y₂)
    have hSurjYM : surjY ∈ M := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ p ∈ σ 1, ∃ y ∈ σ 2, σ 0 = ZFSet.pair p y ∧
            ∃ α ∈ σ 3, ∃ U ∈ σ 4, ∃ a ∈ σ 5, a = ZFSet.pair α U ∧
            ∃ z ∈ σ 6, ∃ β ∈ σ 7, ∃ zb ∈ σ 8, zb = ZFSet.pair z β ∧ p = ZFSet.pair a zb ∧
            ∃ V ∈ σ 4, y = ZFSet.pair β V ∧
              (∀ t ∈ V, ∃ m ∈ σ 9, ∃ k' ∈ σ 9, ∃ x ∈ σ 11, ∃ mk ∈ σ 10,
                mk = ZFSet.pair m k' ∧ ZFSet.pair mk x ∈ U ∧ ∃ q ∈ σ 11, t = ZFSet.pair mk q ∧
                (∀ w ∈ q, w ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ σ 12, w = ZFSet.pair δ η) ∧
                (∀ w ∈ x, (∃ δ ∈ β, ∃ η ∈ σ 12, w = ZFSet.pair δ η) → w ∈ q)) ∧
              (∀ m ∈ σ 9, ∀ k' ∈ σ 9, ∀ x ∈ σ 11, ∀ mk ∈ σ 10,
                mk = ZFSet.pair m k' → ZFSet.pair mk x ∈ U →
                ∀ q ∈ σ 11, (∀ w ∈ q, w ∈ x ∧ ∃ δ ∈ β, ∃ η ∈ σ 12, w = ZFSet.pair δ η) →
                (∀ w ∈ x, (∃ δ ∈ β, ∃ η ∈ σ 12, w = ZFSet.pair δ η) → w ∈ q) →
                ZFSet.pair mk q ∈ V)) := by
        let hR1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            (∀ w ∈ τ 0, w ∈ τ 2 ∧ ∃ δ ∈ τ 8, ∃ η ∈ τ 27, w = ZFSet.pair δ η) ∧
            (∀ w ∈ τ 2, (∃ δ ∈ τ 8, ∃ η ∈ τ 27, w = ZFSet.pair δ η) → w ∈ τ 0)) :=
          (PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
            (PureDelta0.bex 9 (PureDelta0.bex 29 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 2 ((PureDelta0.bex 9 (PureDelta0.bex 29 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1)))
        let hR2a : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            ∀ w ∈ τ 0, w ∈ τ 2 ∧ ∃ δ ∈ τ 7, ∃ η ∈ τ 26, w = ZFSet.pair δ η) :=
          PureDelta0.ball 0 ((PureDelta0.mem 0 3).and
            (PureDelta0.bex 8 (PureDelta0.bex 28 (PureDelta0.isPair 1 0 2))))
        let hR2b : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            ∀ w ∈ τ 2, (∃ δ ∈ τ 7, ∃ η ∈ τ 26, w = ZFSet.pair δ η) → w ∈ τ 0) :=
          PureDelta0.ball 2 ((PureDelta0.bex 8 (PureDelta0.bex 28 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1))
        let hPF := PureDelta0.ball 0 (PureDelta0.bex 19 (PureDelta0.bex 20 (PureDelta0.bex 23
          (PureDelta0.bex 23 ((PureDelta0.isPair 3 2 0).and ((PureDelta0.pair_mem 0 1 10).and
            (PureDelta0.bex 25 ((PureDelta0.isPair 1 0 5).and hR1))))))))
        let hPB := PureDelta0.ball 18 (PureDelta0.ball 19 (PureDelta0.ball 22 (PureDelta0.ball 22
          ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.pair_mem 0 1 9).imp
            (PureDelta0.ball 24 (hR2a.imp (hR2b.imp (PureDelta0.pair_mem 1 0 5)))))))))
        exact PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 2 1 0).and
            (PureDelta0.bex 11 (PureDelta0.bex 13 (PureDelta0.bex 15
              ((PureDelta0.isPair 2 1 0).and ((PureDelta0.isPair 3 0 7).and
                (PureDelta0.bex 12 ((PureDelta0.isPair 2 0 7).and (hPF.and hPB))))))))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [Idx, Y₂, insert (aleph2In M) (aleph2In M),
        TransitiveModel.powersetIn M
          (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        Z, ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)),
        aleph2In M, ZFSet.prod (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M (aleph2In M))) (aleph2In M), ZFSet.omega.{u},
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, fsDomain M (aleph2In M), aleph1In M]
        (fun t ht => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
          rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hIdxM
          · exact hY₂M
          · exact hIns2M
          · exact hPContM
          · exact hZM
          · exact hContM
          · exact aleph2In_mem
          · exact TransitiveModel.prod_mem hContM aleph2In_mem
          · exact hW
          · exact hWW
          · exact hP2M
          · exact h1M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun p => and_congr_right fun hpI => exists_congr fun y =>
          and_congr_right fun _ => and_congr_right fun _ => exists_congr fun α =>
          and_congr_right fun _ => exists_congr fun U => and_congr_right fun hUP => ?_
        have hUM : U ∈ M := hTrans hPContM hUP
        constructor
        · rintro ⟨_, _, rfl, z, hzC, β, hβ2, _, _, rfl, hpEq, V, _, hyEq, hProj⟩
          exact ⟨z, hzC, β, hβ2, hpEq, (fsRndSkolem_L2_proj_iff (M := M) hβ2).mp hProj ▸ hyEq⟩
        · rintro ⟨z, hzC, β, hβ2, hpEq, hyEq⟩
          have haZ : ZFSet.pair α U ∈ Z :=
            (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset (hpEq ▸ hpI))).1
          exact ⟨ZFSet.pair α U, haZ, rfl, z, hzC, β, hβ2, ZFSet.pair z β,
            ZFSet.pair_mem_prod.mpr ⟨hzC, hβ2⟩, rfl, hpEq, fsRndNameProj M β U,
            fsRndNameProj_mem_pcont (M := M) hβ2 hUM, hyEq,
            (fsRndSkolem_L2_proj_iff (M := M) hβ2).mpr rfl⟩) (TransitiveModel.prod_mem hIdxM hY₂M)
    exact hasInjectionIn_trans hY₂M hIdxM hW (hasInjectionIn_of_hasSurjectionIn hY₂M hIdxM
      ⟨surjY, hSurjYM, ⟨ZFSet.sep_subset, fun p hp => by
        obtain ⟨_, a, ha, z, hzC, β, hβ2, rfl, α, hα, U, hUP, rfl, hzU, hβα, m, hmW, k', hk'W,
          x, hx2, hZ, hβD⟩ := ZFSet.mem_sep.mp hp
        have hProjPCont := fsRndNameProj_mem_pcont (M := M) hβ2 (hTrans hPContM hUP)
        have hyInY₂ : ZFSet.pair β (fsRndNameProj M β U) ∈ Y₂ :=
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hβ2, hProjPCont⟩,
            α, hα, U, hUP, ha, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨ZFSet.mem_insert_of_mem _ hβ2, hProjPCont⟩, β, hβα,
              ⟨z, hzU, m, hmW, k', hk'W, x, hx2, hZ, hβD⟩, rfl⟩⟩
        refine ⟨ZFSet.pair β (fsRndNameProj M β U), ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hyInY₂⟩, _, hp, _, hyInY₂, rfl, α, hα, U, hUP, z, hzC,
            β, hβ2, rfl, rfl⟩, fun y' hy' => ?_⟩
        obtain ⟨_, _, _, _, _, hP, α', _, U', _, z', _, β', _, hEqP, hEqY⟩ := ZFSet.mem_sep.mp hy'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
        obtain ⟨hAU, hZB⟩ := ZFSet.pair_inj.mp hEqP
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hAU
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hZB
        exact hEqY⟩, fun y hy => by
        obtain ⟨_, α, hα, U, hUP, hαUZ, hFib⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨_, β, hβα, ⟨z, hzU, m, hmW, k', hk'W, x, hx2, hZ, hβD⟩, rfl⟩ :=
          ZFSet.mem_sep.mp hFib
        have hβ2 : β ∈ aleph2In M := by
          rcases ZFSet.mem_insert_iff.mp hα with rfl | h
          · exact hβα
          · exact isOrdinal_aleph2In.isTransitive _ h hβα
        have hzC : z ∈ ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
            (fsDomain M (aleph2In M)) := ((TransitiveModel.mem_powersetIn hContM).mp hUP).2 hzU
        have hpIdx : ZFSet.pair (ZFSet.pair α U) (ZFSet.pair z β) ∈ Idx :=
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαUZ, ZFSet.pair_mem_prod.mpr ⟨hzC, hβ2⟩⟩,
            _, hαUZ, z, hzC, β, hβ2, rfl, α, hα, U, hUP, rfl, hzU, hβα, m, hmW, k', hk'W, x, hx2,
            hZ, hβD⟩
        exact ⟨_, hpIdx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpIdx, hy⟩, _, hpIdx, _, hy,
          rfl, α, hα, U, hUP, z, hzC, β, hβ2, rfl, rfl⟩⟩⟩) hIdxCnt
  refine ⟨Y₂, hY₂M, ZFSet.sep_subset, hY₂Cnt, fun pr hpr => ?_,
    fun α hα U hUP hαUZ β hβα hSupp => ?_⟩
  · obtain ⟨_, α, hα, U, hUP, hαUZ, hFib⟩ := ZFSet.mem_sep.mp hpr
    obtain ⟨_, β, hβα, _, rfl⟩ := ZFSet.mem_sep.mp hFib
    obtain ⟨α', _, U', _, hEq', hPred⟩ := hZAll _ hαUZ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
    have hβ2 : β ∈ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact hβα
      · exact isOrdinal_aleph2In.isTransitive _ h hβα
    exact ⟨β, ZFSet.mem_insert_of_mem _ hβ2, fsRndNameProj M β U,
      fsRndNameProj_mem_pcont (M := M) hβ2 (hTrans hPContM hUP), rfl,
      (fsRndNameProj_mem_and_predense hα hβα (hTrans hPContM hUP) hPred).2⟩
  · have hβ2 : β ∈ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact hβα
      · exact isOrdinal_aleph2In.isTransitive _ h hβα
    have hProjPCont := fsRndNameProj_mem_pcont (M := M) hβ2 (hTrans hPContM hUP)
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hβ2, hProjPCont⟩,
      α, hα, U, hUP, hαUZ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_insert_of_mem _ hβ2, hProjPCont⟩, β, hβα, hSupp, rfl⟩⟩

/-- Subhelper: membership of the choice graph `F3` in `M` for `fsRndSkolem_Succ`. -/
private theorem fsRndSkolem_Succ_F3_mem {le₂ eBook Z θ W : ZFSet.{u}}
    (hle₂M : le₂ ∈ M) (heBookM : eBook ∈ M)
    (heFunsAll : ∀ α ∈ aleph2In M,
      apply eBook α ∈ TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M α))
    (hZM : Z ∈ M) (hθM : θ ∈ M) (hWM : W ∈ M) :
    let PCont := TransitiveModel.powersetIn M
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M)))
    let Univ := ZFSet.prod (insert (aleph2In M) (aleph2In M)) PCont
    let GoodV (β U s V : ZFSet.{u}) : Prop :=
      fsRndPredenseName M le₂ β V ∧ fsRndSuccCovers M le₂ eBook β U s V
    let IsMinV (β U s V : ZFSet.{u}) : Prop :=
      ∃ ξ ∈ θ, ZFSet.pair ξ V ∈ W ∧ GoodV β U s V ∧
        ∀ ξ' ∈ ξ, ∀ V' ∈ PCont, ZFSet.pair ξ' V' ∈ W → ¬ GoodV β U s V'
    ZFSet.sep (fun pr => ∃ a ∈ Z, ∃ s ∈ rndBinSeqs.{u}, ∃ y ∈ Univ,
      pr = ZFSet.pair (ZFSet.pair a s) y ∧
      ∃ α ∈ insert (aleph2In M) (aleph2In M), ∃ U ∈ PCont,
      a = ZFSet.pair α U ∧ ∃ β ∈ α, α = insert β β ∧
      ∃ V ∈ PCont, y = ZFSet.pair β V ∧ IsMinV β U s V)
      (ZFSet.prod (ZFSet.prod Z rndBinSeqs.{u}) Univ) ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hIns2M : insert (aleph2In M) (aleph2In M) ∈ M :=
    TransitiveModel.insert_mem aleph2In_mem aleph2In_mem
  have hPContM := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hWW hP2M)
  have hUnivM := TransitiveModel.prod_mem hIns2M hPContM
  have hZBM : ZFSet.prod Z rndBinSeqs.{u} ∈ M := TransitiveModel.prod_mem hZM rndBinSeqs_mem
  let GoodV (β U s V : ZFSet.{u}) : Prop :=
    fsRndPredenseName M le₂ β V ∧ fsRndSuccCovers M le₂ eBook β U s V
  let IsMinV (β U s V : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ θ, ZFSet.pair ξ V ∈ W ∧ GoodV β U s V ∧
      ∀ ξ' ∈ ξ, ∀ V' ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (fsDomain M (aleph2In M))),
        ZFSet.pair ξ' V' ∈ W → ¬ GoodV β U s V'
  have hGoodDef : DefinablePred M (fun σ =>
      σ 0 ∈ aleph2In M → GoodV (σ 0) (σ 1) (σ 2) (σ 3)) := by
    have hP := (definable2_fsRndPredenseName (M := M) hle₂M).reindex (fun | 0 => 0 | _ => 3)
    have hC := definable4_fsRndSuccCovers (M := M) hle₂M heBookM heFunsAll
    exact ((DefinablePred.mem_const aleph2In_mem 0).imp (hP.and hC)).of_iff fun σ _ => by
      simp only [Function.comp_apply, GoodV]
      refine imp_congr_right fun hβ2 => ?_
      exact ⟨fun ⟨h1, h2⟩ => ⟨h1 (ZFSet.mem_insert_of_mem _ hβ2), h2 hβ2⟩,
        fun ⟨h1, h2⟩ => ⟨fun _ => h1, fun _ => h2⟩⟩
  have hMinDef : DefinablePred M (fun σ =>
      σ 0 ∈ aleph2In M → IsMinV (σ 0) (σ 1) (σ 2) (σ 3)) := by
    have hWMem : DefinablePred M (fun τ => ZFSet.pair (τ 0) (τ 4) ∈ W) :=
      ((Delta0Pred.pair_mem hTrans hNe 1 5 0).toDefinable.spec hWM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hGSh := hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 4)
    have hWMem' : DefinablePred M (fun τ => ZFSet.pair (τ 1) (τ 0) ∈ W) :=
      ((Delta0Pred.pair_mem hTrans hNe 2 1 0).toDefinable.spec hWM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hGSh' := hGoodDef.reindex (fun | 0 => 3 | 1 => 4 | 2 => 5 | _ => 0)
    have hNoEarlier := (((Delta0Pred.mem hNe 0 1).toDefinable).imp
      (((DefinablePred.mem_const hPContM 0).imp (hWMem'.imp hGSh'.not)).all)).all
    have hExXi := ((DefinablePred.mem_const hθM 0).and (hWMem.and (hGSh.and hNoEarlier))).ex
    exact ((DefinablePred.mem_const aleph2In_mem 0).imp hExXi).of_iff fun σ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, IsMinV]
      refine imp_congr_right fun hβ2 => ⟨fun ⟨ξ, _, hξθ, hW1, hG, hNo⟩ => ?_,
        fun ⟨ξ, hξθ, hW1, hG, hNo⟩ => ?_⟩
      · exact ⟨ξ, hξθ, hW1, hG hβ2, fun ξ' hξ' V' hV'P hW' hG' =>
          hNo ξ' (hTrans (hTrans hθM hξθ) hξ') hξ' V' (hTrans hPContM hV'P) hV'P hW' (fun _ => hG')⟩
      · exact ⟨ξ, hTrans hθM hξθ, hξθ, hW1, fun _ => hG, fun ξ' _ hξ' V' _ hV'P hW' hG' =>
          hNo ξ' hξ' V' hV'P hW' (hG' hβ2)⟩
  have hIsAS := (Delta0Pred.isPair hTrans hNe 7 6 4).toDefinable
  have hIsPr := (Delta0Pred.isPair hTrans hNe 4 5 8).toDefinable
  have hIsA := (Delta0Pred.isPair hTrans hNe 3 2 7).toDefinable
  have hIsY := (Delta0Pred.isPair hTrans hNe 1 0 5).toDefinable
  have hEqAB : DefinablePred M (fun τ => τ 1 ∈ τ 3 → τ 3 = insert (τ 1) (τ 1)) := by
    have h1 := ((Delta0Pred.mem hNe 0 4).toDefinable.imp
      ((Delta0Pred.eq hNe 0 2).toDefinable.or (Delta0Pred.mem hNe 0 2).toDefinable)).all
    have h2 := ((Delta0Pred.mem hNe 0 2).toDefinable.imp (Delta0Pred.mem hNe 0 4).toDefinable).all
    exact ((Delta0Pred.mem hNe 1 3).toDefinable.imp (h1.and h2)).of_iff fun τ hτM => by
      simp only [envCons_zero, envCons_succ]
      refine imp_congr_right fun hβα => ⟨fun ⟨ha, hb⟩ => ZFSet.ext fun x => ?_, fun h => ?_⟩
      · rw [ZFSet.mem_insert_iff]
        exact ⟨fun hx => ha x (hTrans (hτM 3) hx) hx,
          fun h => h.elim (fun he => he ▸ hβα) (fun hx => hb x (hTrans (hτM 1) hx) hx)⟩
      · exact ⟨fun x _ hx => ZFSet.mem_insert_iff.mp (h ▸ hx),
          fun x _ hx => h ▸ ZFSet.mem_insert_of_mem _ hx⟩
  have hMinSh := hMinDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 6 | _ => 0)
  have hExV := ((DefinablePred.mem_const hPContM 0).and
    (hIsAS.and (hIsPr.and (hIsA.and (hIsY.and (hEqAB.and hMinSh)))))).ex
  have hExB := (((Delta0Pred.mem hNe 0 2).toDefinable).and hExV).ex
  have hExU := ((DefinablePred.mem_const hPContM 0).and hExB).ex
  have hExA := ((DefinablePred.mem_const hIns2M 0).and hExU).ex
  have hExAS := ((DefinablePred.mem_const hZBM 0).and hExA).ex
  have hExY := ((DefinablePred.mem_const hUnivM 0).and hExAS).ex
  have hExS := ((DefinablePred.mem_const rndBinSeqs_mem 0).and hExY).ex
  have hExa := ((DefinablePred.mem_const hZM 0).and hExS).ex
  exact TransitiveModel.sep_mem_of_definable (hExa.of_iff fun σ _ => by
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨a, _, ha, s, _, hs, y, _, hy, as, _, _, α, _, hα, U, _, hUP, β, _, hβα,
          V, _, hVP, rfl, hPr, hA, hY, hEqA, hMin⟩
      have hβ2 : β ∈ aleph2In M := by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_aleph2In.isTransitive _ h hβα
      exact ⟨a, ha, s, hs, y, hy, hPr, α, hα, U, hUP, hA, β, hβα, hEqA hβα, V, hVP, hY, hMin hβ2⟩
    · rintro ⟨a, ha, s, hs, y, hy, hPr, α, hα, U, hUP, hA, β, hβα, hEqA, V, hVP, hY, hMin⟩
      have has := ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩
      exact ⟨a, hTrans hZM ha, ha, s, hTrans rndBinSeqs_mem hs, hs, y, hTrans hUnivM hy, hy,
        ZFSet.pair a s, hTrans hZBM has, has, α, hTrans hIns2M hα, hα, U, hTrans hPContM hUP, hUP,
        β, hTrans (hTrans hIns2M hα) hβα, hβα, V, hTrans hPContM hVP, hVP, rfl, hPr, hA, hY,
        fun _ => hEqA, fun _ => hMin⟩) (TransitiveModel.prod_mem hZBM hUnivM)

/-- Helper Succ for `fsRndSkolem_step_exists`: given countable `Z ⊆ Univ`, pick a countable
`Y₃ ⊆ Univ` closing every successor `(insert β β, U) ∈ Z` and `s ∈ rndBinSeqs`. -/
theorem fsRndSkolem_Succ (M : CTM.{u}) {book eBook Z : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) (apply book α) (apply eBook α))
    (hZM : Z ∈ M.carrier) (hZCnt : IsCountableIn M.carrier Z)
    (hZAll : ∀ pr ∈ Z, ∃ α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier),
      ∃ U ∈ TransitiveModel.powersetIn M.carrier
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M.carrier (aleph2In M.carrier))),
        pr = ZFSet.pair α U ∧
        fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) α U) :
    let Ins2 := insert (aleph2In M.carrier) (aleph2In M.carrier)
    let PCont := TransitiveModel.powersetIn M.carrier
      (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (fsDomain M.carrier (aleph2In M.carrier)))
    ∃ Y₃ ∈ M.carrier, Y₃ ⊆ ZFSet.prod Ins2 PCont ∧ IsCountableIn M.carrier Y₃ ∧
      (∀ pr ∈ Y₃, ∃ α ∈ Ins2, ∃ U ∈ PCont, pr = ZFSet.pair α U ∧
        fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) α U) ∧
      ∀ α ∈ Ins2, ∀ U ∈ PCont, ZFSet.pair α U ∈ Z → ∀ β ∈ α, α = insert β β →
        ∀ s ∈ rndBinSeqs.{u}, ∃ V ∈ PCont,
          fsRndPredenseName M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) β V ∧
          fsRndSuccCovers M.carrier (fsIterLe M.carrier book (aleph2In M.carrier)) eBook β U s V ∧
          ZFSet.pair β V ∈ Y₃ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem aleph2In_mem
  have hContM := TransitiveModel.prod_mem hWW hP2M
  have hPContM := TransitiveModel.powersetIn_mem hContM
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have hle₂M : le₂ ∈ M.carrier := (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)).le_mem
  have heFunsAll : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α) :=
    fun α hα => (TransitiveModel.mem_funsIn h1M
      (fsRndTreeNames_mem (hTrans aleph2In_mem hα))).mpr
        ⟨apply_mem heBookM (hTrans aleph2In_mem hα), (heBookSpec α hα).2.2.1⟩
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hPContM
  let GoodV (β U s V : ZFSet.{u}) : Prop :=
    fsRndPredenseName M.carrier le₂ β V ∧ fsRndSuccCovers M.carrier le₂ eBook β U s V
  let IsMinV (β U s V : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ θ, ZFSet.pair ξ V ∈ W ∧ GoodV β U s V ∧
      ∀ ξ' ∈ ξ, ∀ V' ∈ TransitiveModel.powersetIn M.carrier
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M.carrier (aleph2In M.carrier))), ZFSet.pair ξ' V' ∈ W → ¬ GoodV β U s V'
  let ZB := ZFSet.prod Z rndBinSeqs.{u}
  have hZBM : ZB ∈ M.carrier := TransitiveModel.prod_mem hZM rndBinSeqs_mem
  let F3 := ZFSet.sep (fun pr => ∃ a ∈ Z, ∃ s ∈ rndBinSeqs.{u}, ∃ y ∈ ZFSet.prod
      (insert (aleph2In M.carrier) (aleph2In M.carrier))
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (fsDomain M.carrier (aleph2In M.carrier)))),
      pr = ZFSet.pair (ZFSet.pair a s) y ∧
      ∃ α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier),
      ∃ U ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
        ZFSet.omega.{u}) (fsDomain M.carrier (aleph2In M.carrier))),
      a = ZFSet.pair α U ∧ ∃ β ∈ α, α = insert β β ∧
      ∃ V ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
        ZFSet.omega.{u}) (fsDomain M.carrier (aleph2In M.carrier))),
      y = ZFSet.pair β V ∧ IsMinV β U s V)
    (ZFSet.prod ZB (ZFSet.prod (insert (aleph2In M.carrier) (aleph2In M.carrier))
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
        (fsDomain M.carrier (aleph2In M.carrier))))))
  have hF3M : F3 ∈ M.carrier :=
    fsRndSkolem_Succ_F3_mem hle₂M heBookM heFunsAll hZM hθM hWM
  have hF3Fn : IsFunction F3 :=
    ⟨fun z hz => let ⟨a, _, b, _, h⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz); ⟨a, b, h⟩,
     fun x y₁ y₂ h1 h2 => by
    obtain ⟨_, a₁, _, s₁, _, _, _, hP1, α₁, _, U₁, _, hA1, β₁, _, hEq1, V₁, _, hY1, hM1⟩ :=
      ZFSet.mem_sep.mp h1
    obtain ⟨_, a₂, _, s₂, _, _, _, hP2, α₂, _, U₂, _, hA2, β₂, _, hEq2, V₂, _, hY2, hM2⟩ :=
      ZFSet.mem_sep.mp h2
    obtain ⟨hX1, rfl⟩ := ZFSet.pair_inj.mp hP1; obtain ⟨hX2, rfl⟩ := ZFSet.pair_inj.mp hP2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hX1.symm.trans hX2)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hA1.symm.trans hA2)
    have hβEq : β₁ = β₂ := by
      have h12 := hEq1.symm.trans hEq2
      have hIn1 : β₁ ∈ insert β₂ β₂ := h12 ▸ ZFSet.mem_insert _ _
      have hIn2 : β₂ ∈ insert β₁ β₁ := h12.symm ▸ ZFSet.mem_insert _ _
      rcases ZFSet.mem_insert_iff.mp hIn1 with h | h1
      · exact h
      · rcases ZFSet.mem_insert_iff.mp hIn2 with h | h2
        · exact h.symm
        · exact (ZFSet.mem_asymm h1 h2).elim
    subst hβEq
    obtain ⟨ξ₁, hξ₁θ, hW1, hG1, hNo1⟩ := hM1
    obtain ⟨ξ₂, hξ₂θ, hW2, hG2, hNo2⟩ := hM2
    have hξEq : ξ₁ = ξ₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ₁θ) (hθOrd.mem hξ₂θ) with h | h | h
      · exact (hNo2 ξ₁ h V₁ (ZFSet.pair_mem_prod.mp (hWFunc.1 hW1)).2 hW1 hG1).elim
      · exact h
      · exact (hNo1 ξ₂ h V₂ (ZFSet.pair_mem_prod.mp (hWFunc.1 hW2)).2 hW2 hG2).elim
    have hVEq : V₁ = V₂ := (isFunction_of_isFunc hWFunc).2 ξ₁ V₁ V₂ hW1 (hξEq ▸ hW2)
    rw [hY1, hY2, hVEq]⟩
  let Y₃ := ran F3
  have hY₃M : Y₃ ∈ M.carrier := ran_mem hF3M
  have hZBCnt : IsCountableIn M.carrier ZB :=
    hasInjectionIn_trans hZBM (TransitiveModel.prod_mem hW hW) hW
      (hasInjectionIn_prod_map hZM rndBinSeqs_mem hW hW hZCnt isCountableIn_rndBinSeqs)
      hasInjectionIn_omega_prod_omega
  have hDomSub : dom F3 ⊆ ZB := fun x hx =>
    (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset (mem_dom.mp hx).choose_spec)).1
  have hY₃Cnt : IsCountableIn M.carrier Y₃ :=
    hasInjectionIn_trans hY₃M (dom_mem hF3M) hW
      (hasInjectionIn_of_hasSurjectionIn hY₃M (dom_mem hF3M)
      ⟨F3, hF3M, ⟨fun z hz => by
        obtain ⟨x, y, rfl⟩ := hF3Fn.1 z hz
        exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, mem_ran.mpr ⟨x, hz⟩⟩, fun x hx => by
        obtain ⟨y, hxy⟩ := mem_dom.mp hx; exact ⟨y, hxy, fun y' hxy' => hF3Fn.2 x y' y hxy' hxy⟩⟩,
        fun y hy => let ⟨x, hxy⟩ := mem_ran.mp hy; ⟨x, mem_dom.mpr ⟨y, hxy⟩, hxy⟩⟩)
      (isCountableIn_of_subset (dom_mem hF3M) hZBM hDomSub hZBCnt)
  refine ⟨Y₃, hY₃M, fun y hy => ?_, hY₃Cnt, fun y hy => ?_,
    fun α hα U hUP hαUZ β hβα hEqA s hsB => ?_⟩
  · obtain ⟨x, hxy⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hxy)).2
  · obtain ⟨x, hxy⟩ := mem_ran.mp hy
    obtain ⟨_, _, _, _, _, _, _, hP, _, _, _, _, _, β, hβα, _, V, hVP, hY, hM⟩ :=
      ZFSet.mem_sep.mp hxy
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hP
    have hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      (ZFSet.pair_mem_prod.mp (hY ▸ (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hxy)).2)).1
    obtain ⟨_, _, _, hGV, _⟩ := hM
    exact ⟨β, hβIns, V, hVP, hY, hGV.1⟩
  · obtain ⟨α', _, U', _, hEq', hPred⟩ := hZAll _ hαUZ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
    have hβ2 : β ∈ aleph2In M.carrier := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact hβα
      · exact isOrdinal_aleph2In.isTransitive _ h hβα
    have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
    have hβSub2 : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
    obtain ⟨V₀, hV₀M, hV₀Pred, hV₀Cov⟩ := exists_succ_predenseName M hBookM hBookFunc heBookM
      heBookSpec hβ2 (hTrans hPContM hUP) (hEqA ▸ hPred) hsB
    have hV₀PCont : V₀ ∈ TransitiveModel.powersetIn M.carrier
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M.carrier (aleph2In M.carrier))) :=
      (TransitiveModel.mem_powersetIn hContM).mpr ⟨hV₀M, fun t ht => by
        obtain ⟨mk, hmk, w, hwβ, rfl⟩ := ZFSet.mem_prod.mp (hV₀Pred.1 ht)
        exact ZFSet.pair_mem_prod.mpr ⟨hmk, fsDomain_mono hβM aleph2In_mem hβSub2 hwβ⟩⟩
    obtain ⟨ξ₀, hξ₀θ, hWξ₀⟩ := hWSurj V₀ hV₀PCont
    classical
    let S : Set ZFSet.{u} := { ξ | ξ ∈ θ ∧ ∃ V ∈ TransitiveModel.powersetIn M.carrier
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
          (fsDomain M.carrier (aleph2In M.carrier))), ZFSet.pair ξ V ∈ W ∧ GoodV β U s V }
    have hSne : S.Nonempty := ⟨ξ₀, hξ₀θ, V₀, hV₀PCont, hWξ₀, hV₀Pred, hV₀Cov⟩
    let ξMin := ZFSet.mem_wf.min S hSne
    obtain ⟨hξMinθ, V, hVP, hWV, hGV⟩ := ZFSet.mem_wf.min_mem S hSne
    have hMin : IsMinV β U s V := ⟨ξMin, hξMinθ, hWV, hGV, fun ξ' hξ' V' hV'P hW' hG' =>
      ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hξMinθ hξ', V', hV'P, hW', hG'⟩ hξ'⟩
    have hyU : ZFSet.pair β V ∈ ZFSet.prod (insert (aleph2In M.carrier) (aleph2In M.carrier))
        (TransitiveModel.powersetIn M.carrier (ZFSet.prod (ZFSet.prod ZFSet.omega.{u}
          ZFSet.omega.{u}) (fsDomain M.carrier (aleph2In M.carrier)))) :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hβ2, hVP⟩
    refine ⟨V, hVP, hGV.1, hGV.2, mem_ran.mpr ⟨ZFSet.pair (ZFSet.pair α U) s,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαUZ, hsB⟩, hyU⟩,
        _, hαUZ, s, hsB, _, hyU, rfl, α, hα, U, hUP, rfl, β, hβα, hEqA, V, hVP, rfl, hMin⟩⟩⟩

/-- Diagonalize a countable family `X₀ ⊆ PCont` of stage-`0` predense names in `M` by a single
ground-model function `f ∈ omegaFunsIn M`. -/
theorem fsRnd_exists_diag_fun {le₂ X₀ : ZFSet.{u}}
    (hX₀M : X₀ ∈ M) (hX₀Cnt : IsCountableIn M X₀)
    (hX₀Pred : ∀ U ∈ X₀, fsRndPredenseName M le₂ ∅ U) :
    ∃ f ∈ omegaFunsIn M, ∀ U ∈ X₀, ∃ N₀ ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, N₀ ⊆ m →
      ∃ k ∈ apply f m, ZFSet.pair (ZFSet.pair m k) ∅ ∈ U := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  rcases ZFSet.eq_empty_or_nonempty X₀ with rfl | ⟨U₀, hU₀⟩
  · -- Empty `X₀`: constant zero function!
    let f0 := ZFSet.sep (fun pr => ∃ m ∈ ZFSet.omega.{u}, pr = ZFSet.pair m ∅)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hf0M : f0 ∈ M := by
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} => ∃ m ∈ σ 1, σ 0 = ZFSet.pair m (σ 2)) :=
        PureDelta0.bex 1 (PureDelta0.isPair 0 3 1)
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, (∅ : ZFSet.{u})] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hW
        · exact TransitiveModel.empty_mem M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        hWW
    have hf0F : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} f0 :=
      ⟨ZFSet.sep_subset, fun m hm => ⟨∅, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.omega_zero⟩, m, hm, rfl⟩, fun y hy => by
          obtain ⟨_, _, _, hP⟩ := ZFSet.mem_sep.mp hy; exact (ZFSet.pair_inj.mp hP).2⟩⟩
    exact ⟨f0, mem_omegaFunsIn.mpr ⟨hf0M, hf0F⟩, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  · obtain ⟨e₀, he₀M, he₀Func, he₀Surj⟩ := hasSurjectionIn_of_hasInjectionIn hX₀M hW hU₀ hX₀Cnt
    have h0Dom0 : (∅ : ZFSet.{u}) ∈ fsDomain M ∅ := empty_mem_fsDomain (TransitiveModel.empty_mem M)
    have hHit0 : ∀ i ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
        ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair m k) ∅ ∈ apply e₀ i := fun i hi m hm => by
      have hPred := hX₀Pred _ (apply_mem_codomain he₀Func hi)
      obtain ⟨k, hkW, r, hr0, hInU, _⟩ := hPred.2.2 m hm ∅ h0Dom0
      have hrEq : r = ∅ := by
        obtain ⟨_, hrSub, _, _⟩ := (mem_fsDomain (TransitiveModel.empty_mem M)).mp hr0
        exact ZFSet.ext fun z => ⟨fun hz => by
          obtain ⟨a, ha, _, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz)
          exact (ZFSet.notMem_empty _ ha).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩
      exact ⟨k, hkW, hrEq ▸ hInU⟩
    let Good (m y : ZFSet.{u}) : Prop :=
      ∀ i ∈ insert m m, ∃ k ∈ y, ZFSet.pair (ZFSet.pair m k) ∅ ∈ apply e₀ i
    let f := ZFSet.sep (fun pr => ∃ m ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
        pr = ZFSet.pair m y ∧ Good m y ∧ ∀ y' ∈ y, ¬ Good m y')
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hfM : f ∈ M := by
      -- Params: `1=ω, 2=X₀, 3=e₀, 4=ω×ω, 5=∅`.
      have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
          ∃ m ∈ σ 1, ∃ y ∈ σ 1, σ 0 = ZFSet.pair m y ∧
            (∀ i ∈ σ 1, (i = m ∨ i ∈ m) → ∃ U ∈ σ 2, ZFSet.pair i U ∈ σ 3 ∧
              ∃ k ∈ y, ∃ mk ∈ σ 4, mk = ZFSet.pair m k ∧ ZFSet.pair mk (σ 5) ∈ U) ∧
            ∀ y' ∈ y, ¬ (∀ i ∈ σ 1, (i = m ∨ i ∈ m) → ∃ U ∈ σ 2, ZFSet.pair i U ∈ σ 3 ∧
              ∃ k ∈ y', ∃ mk ∈ σ 4, mk = ZFSet.pair m k ∧ ZFSet.pair mk (σ 5) ∈ U)) := by
        let hG1 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            ∀ i ∈ τ 3, (i = τ 1 ∨ i ∈ τ 1) → ∃ U ∈ τ 4, ZFSet.pair i U ∈ τ 5 ∧
              ∃ k ∈ τ 0, ∃ mk ∈ τ 6, mk = ZFSet.pair (τ 1) k ∧ ZFSet.pair mk (τ 7) ∈ U) :=
          PureDelta0.ball 3 (((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2)).imp
            (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.bex 2
              (PureDelta0.bex 9 ((PureDelta0.isPair 5 1 0).and (PureDelta0.pair_mem 0 11 2)))))))
        let hG2 : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
            ∀ i ∈ τ 4, (i = τ 2 ∨ i ∈ τ 2) → ∃ U ∈ τ 5, ZFSet.pair i U ∈ τ 6 ∧
              ∃ k ∈ τ 0, ∃ mk ∈ τ 7, mk = ZFSet.pair (τ 2) k ∧ ZFSet.pair mk (τ 8) ∈ U) :=
          PureDelta0.ball 4 (((PureDelta0.eq 0 3).or (PureDelta0.mem 0 3)).imp
            (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.bex 2
              (PureDelta0.bex 10 ((PureDelta0.isPair 6 1 0).and (PureDelta0.pair_mem 0 12 2)))))))
        exact PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
          (hG1.and (PureDelta0.ball 0 hG2.not))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, X₀, e₀,
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, (∅ : ZFSet.{u})] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hW
          · exact hX₀M
          · exact he₀M
          · exact hWW
          · exact TransitiveModel.empty_mem M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun σ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun m => and_congr_right fun hmW => exists_congr fun y =>
          and_congr_right fun hyW => and_congr_right fun _ => ?_
        have hGIff : ∀ y0 ∈ ZFSet.omega.{u},
            (∀ i ∈ ZFSet.omega.{u}, (i = m ∨ i ∈ m) → ∃ U ∈ X₀, ZFSet.pair i U ∈ e₀ ∧
              ∃ k ∈ y0, ∃ mk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
                mk = ZFSet.pair m k ∧ ZFSet.pair mk ∅ ∈ U) ↔ Good m y0 := fun y0 hy0 => by
          constructor
          · intro h i hi
            have hiW : i ∈ ZFSet.omega.{u} := by
              rcases ZFSet.mem_insert_iff.mp hi with rfl | hi'
              · exact hmW
              · exact isOrdinal_omega.isTransitive _ hmW hi'
            obtain ⟨U, _, hiU, k, hky, _, _, rfl, hInU⟩ := h i hiW (ZFSet.mem_insert_iff.mp hi)
            exact ⟨k, hky, (apply_eq_of_mem (isFunction_of_isFunc he₀Func) hiU) ▸ hInU⟩
          · intro h i hiW hiOr
            obtain ⟨k, hky, hInU⟩ := h i (ZFSet.mem_insert_iff.mpr hiOr)
            have hPair := pair_apply_mem (isFunction_of_isFunc he₀Func)
              ((dom_eq_of_isFunc he₀Func).symm ▸ hiW)
            exact ⟨apply e₀ i, apply_mem_codomain he₀Func hiW, hPair, k, hky, ZFSet.pair m k,
              ZFSet.pair_mem_prod.mpr ⟨hmW, isOrdinal_omega.isTransitive _ hy0 hky⟩, rfl, hInU⟩
        exact and_congr (hGIff y hyW) (forall_congr' fun y' => imp_congr_right fun hy' =>
          not_congr (hGIff y' (isOrdinal_omega.isTransitive _ hyW hy')))) hWW
    have hExGood : ∀ m ∈ ZFSet.omega.{u}, ∃ y : ℕ, Good m (zfNat.{u} y) := fun m hmW => by
      obtain ⟨nm, rfl⟩ := mem_omega_iff.mp hmW
      have hInd : ∀ d : ℕ, ∃ y : ℕ, ∀ j : ℕ, j < d →
          ∃ k ∈ zfNat.{u} y,
            ZFSet.pair (ZFSet.pair (zfNat.{u} nm) k) ∅ ∈ apply e₀ (zfNat.{u} j) := by
        intro d; induction d with
        | zero => exact ⟨0, fun _ h => (Nat.not_lt_zero _ h).elim⟩
        | succ d ih =>
          obtain ⟨y₁, hy₁⟩ := ih
          obtain ⟨k, hkW, hInU⟩ :=
            hHit0 (zfNat d) (zfNat_mem_omega d) (zfNat nm) (zfNat_mem_omega nm)
          obtain ⟨kd, rfl⟩ := mem_omega_iff.mp hkW
          refine ⟨max y₁ (kd + 1), fun j hj => ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | rfl
          · obtain ⟨k', hk', hIn⟩ := hy₁ j hlt
            obtain ⟨kk, rfl⟩ :=
              mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega y₁) hk')
            exact ⟨zfNat kk,
              zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hk') (le_max_left _ _)), hIn⟩
          · exact ⟨zfNat kd,
              zfNat_mem_iff.mpr (lt_of_lt_of_le (Nat.lt_succ_self kd) (le_max_right _ _)), hInU⟩
      obtain ⟨y, hy⟩ := hInd (nm + 1)
      refine ⟨y, fun i hi => ?_⟩
      have hiW : i ∈ ZFSet.omega.{u} := by
        rcases ZFSet.mem_insert_iff.mp hi with rfl | h
        · exact zfNat_mem_omega nm
        · exact isOrdinal_omega.isTransitive _ (zfNat_mem_omega nm) h
      obtain ⟨ni, rfl⟩ := mem_omega_iff.mp hiW
      have hLt : ni < nm + 1 := by
        rcases ZFSet.mem_insert_iff.mp hi with h | h
        · have := zfNat_injective h; omega
        · have := zfNat_mem_iff.mp h; omega
      exact hy ni hLt
    have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} f := by
      refine ⟨ZFSet.sep_subset, fun m hmW => ?_⟩
      classical
      let yMin := Nat.find (hExGood m hmW)
      refine ⟨zfNat yMin, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmW, zfNat_mem_omega _⟩,
        m, hmW, zfNat yMin, zfNat_mem_omega _, rfl, Nat.find_spec (hExGood m hmW), fun y' hy' => by
          obtain ⟨j, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hy')
          exact Nat.find_min (hExGood m hmW) (zfNat_mem_iff.mp hy')⟩, fun y hy => ?_⟩
      obtain ⟨_, _, _, _, hyW, hP, hGy, hMiny⟩ := ZFSet.mem_sep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hyW)
        (isOrdinal_omega.mem (zfNat_mem_omega yMin)) with h | h | h
      · obtain ⟨j, rfl⟩ := mem_omega_iff.mp hyW
        exact (Nat.find_min (hExGood m hmW) (zfNat_mem_iff.mp h) hGy).elim
      · exact h
      · exact (hMiny (zfNat yMin) h (Nat.find_spec (hExGood m hmW))).elim
    refine ⟨f, mem_omegaFunsIn.mpr ⟨hfM, hfFunc⟩, fun U hU => ?_⟩
    obtain ⟨i, hiW, hiU⟩ := he₀Surj U hU
    have hEqU : apply e₀ i = U := apply_eq_of_mem (isFunction_of_isFunc he₀Func) hiU
    refine ⟨i, hiW, fun m hmW him => ?_⟩
    have hPair :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hmW)
    obtain ⟨_, _, _, _, _, hP, hGm, _⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, hYE⟩ := ZFSet.pair_inj.mp hP
    have hiIns : i ∈ insert m m := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hiW)
        (isOrdinal_omega.mem hmW) with h | rfl | h
      · exact ZFSet.mem_insert_of_mem _ h
      · exact ZFSet.mem_insert _ _
      · exact (ZFSet.mem_irrefl m (him h)).elim
    exact hEqU ▸ hYE ▸ hGm i hiIns

end FSRandomBoundingMain

end TopologyByExample.Forcing
