/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Forcing with trees of positive measure

A condition is a countable support with a pruned tree of positive measure on it. Two conditions are
compatible if and only if their trees, pulled back to a common support, meet in a set of positive
measure.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Condition set of `randomPoset M κ`: pairs `(e, T)` with `e : ω ↪ κ`, `ω ⊆ ran e`,
`T` a pruned binary tree of strictly positive Lebesgue measure (expressed via finite-level
injections in `M`). -/
def rndPosetP (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ZFSet.sep (fun p => ∃ e ∈ ESet, ∃ T ∈ TSet, p = ZFSet.pair e T ∧
    (∀ i₁ ∈ ZFSet.omega.{u}, ∀ i₂ ∈ ZFSet.omega.{u}, ∀ x ∈ κ,
      ZFSet.pair i₁ x ∈ e → ZFSet.pair i₂ x ∈ e → i₁ = i₂) ∧
    (∀ x ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e) ∧
    rndIsPrunedTree T ∧
    ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      HasInjectionIn M (rndLevel n) (ZFSet.prod (insert k k) (T ∩ rndLevel n)))
    (ZFSet.prod ESet TSet)

/-- Membership of `rndPosetP M κ` in `M`. -/
theorem rndPosetP_mem {κ : ZFSet.{u}} (hκM : κ ∈ M) : rndPosetP M κ ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod rndBinSeqs.{u} WSet)
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hWSetM)
  have hInj : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ i₁ ∈ σ 2, ∀ i₂ ∈ σ 2, ∀ x ∈ σ 3,
        ZFSet.pair i₁ x ∈ σ 1 → ZFSet.pair i₂ x ∈ σ 1 → i₁ = i₂) :=
    PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 5
      ((PureDelta0.pair_mem 2 0 4).imp ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.eq 2 1)))))
  have hCovW : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ x ∈ σ 2, ∃ i ∈ σ 2, ZFSet.pair i x ∈ σ 1) :=
    PureDelta0.ball 2 (PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 3))
  let shInj : ℕ → ℕ := fun i => match i with | 0 => 0 | 1 => 1 | 2 => 5 | _ => 6
  let shPr : ℕ → ℕ := fun i => match i with | 0 => 0 | _ => 5
  let shPm : ℕ → ℕ := fun i =>
    match i with | 0 => 0 | 1 => 5 | 2 => 7 | 3 => 8 | _ => 9
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ e ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair e T ∧
        (∀ i₁ ∈ ρ 3, ∀ i₂ ∈ ρ 3, ∀ x ∈ ρ 4,
          ZFSet.pair i₁ x ∈ e → ZFSet.pair i₂ x ∈ e → i₁ = i₂) ∧
        (∀ x ∈ ρ 3, ∃ i ∈ ρ 3, ZFSet.pair i x ∈ e) ∧
        (∅ ∈ T ∧
          (∀ s ∈ T, ∀ m ∈ ρ 3, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
          (∀ s ∈ T, ∀ n ∈ ρ 3, dom s = n →
            ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
              n ∈ dom t ∧ s ⊆ t)) ∧
        (∃ k ∈ ρ 3, ∀ n ∈ ρ 3, ∃ f ∈ ρ 7,
          (∀ pr ∈ f, ∃ s ∈ ρ 5, ∃ y ∈ ρ 6, pr = ZFSet.pair s y ∧ dom s = n ∧
            ∃ a ∈ ρ 3, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
          (∀ s ∈ ρ 5, dom s = n → ∃ y ∈ ρ 6, ZFSet.pair s y ∈ f) ∧
          (∀ s ∈ ρ 5, ∀ y₁ ∈ ρ 6, ∀ y₂ ∈ ρ 6,
            ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
          (∀ s₁ ∈ ρ 5, ∀ s₂ ∈ ρ 5, ∀ y ∈ ρ 6,
            ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂))) :=
    PureDelta0.bex 1 (PureDelta0.bex 3
      ((PureDelta0.isPair 1 0 2).and
        ((hInj.reindex shInj).and
          ((hCovW.reindex shInj).and
            ((rnd_pureDelta0_isPrunedTree.reindex shPr).and
              (rnd_pureDelta0_posMeas.reindex shPm))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ESet, TSet, ZFSet.omega.{u}, κ, rndBinSeqs, WSet, FSet]
    (by simp [hESetM, hTSetM, hW, hκM, hB, hWSetM, hFSetM])
  unfold rndPosetP
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hESetM hTSetM)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun e => and_congr_right fun _ => exists_congr fun T =>
    and_congr_right fun hTT => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => ?_
  obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
  refine and_congr (rnd_isPrunedTree_iff_delta0 hTSub).symm ?_
  rw [← rnd_posMeas_iff_delta0 hTM hTSub, rndMeas_pos_iff]
  constructor
  · rintro ⟨k, hk⟩
    refine ⟨zfNat k, zfNat_mem_omega k, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    exact (rnd_level_inj_iff (M := M) hTM k n).mpr (hk n)
  · rintro ⟨kW, hkW, hkAll⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    exact ⟨k, fun n =>
      (rnd_level_inj_iff (M := M) hTM k n).mp (hkAll (zfNat n) (zfNat_mem_omega n))⟩

theorem mem_rndPosetP {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ rndPosetP M κ ↔
      ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
        ∃ T ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
          p = ZFSet.pair e T ∧ IsInjection ZFSet.omega.{u} κ e ∧
          ZFSet.omega.{u} ⊆ ran e ∧ rndIsPrunedTree T ∧ 0 < rndMeas T := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  simp only [rndPosetP, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, e, heE, T, hTT, rfl, hInj, hCov, hPr, kW, hkW, hkAll⟩
    obtain ⟨_, heFunc⟩ := (TransitiveModel.mem_funsIn hW hκM).mp heE
    obtain ⟨hTM, _⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    refine ⟨e, heE, T, hTT, rfl,
      ⟨heFunc, fun i₁ hi₁ i₂ hi₂ x hx h1 h2 => hInj i₁ hi₁ i₂ hi₂ x hx h1 h2⟩,
      fun x hx => ?_, hPr, (rndMeas_pos_iff T).mpr ⟨k, fun n =>
        (rnd_level_inj_iff (M := M) hTM k n).mp (hkAll (zfNat n) (zfNat_mem_omega n))⟩⟩
    obtain ⟨i, _, hix⟩ := hCov x hx; exact mem_ran.mpr ⟨i, hix⟩
  · rintro ⟨e, heE, T, hTT, rfl, heInj, hCov, hPr, hPos⟩
    obtain ⟨hTM, _⟩ := (TransitiveModel.mem_powersetIn hB).mp hTT
    obtain ⟨k, hk⟩ := (rndMeas_pos_iff T).mp hPos
    refine ⟨ZFSet.pair_mem_prod.mpr ⟨heE, hTT⟩, e, heE, T, hTT, rfl,
      fun i₁ hi₁ i₂ hi₂ x hx h1 h2 => heInj.2 i₁ hi₁ i₂ hi₂ x hx h1 h2, fun x hx => ?_, hPr,
      zfNat k, zfNat_mem_omega k, fun nW hnW => ?_⟩
    · obtain ⟨i, hix⟩ := mem_ran.mp (hCov hx)
      exact ⟨i, (ZFSet.pair_mem_prod.mp (heInj.1.1 hix)).1, hix⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      exact (rnd_level_inj_iff (M := M) hTM k n).mpr (hk n)

/-- Preorder relation of `randomPoset M κ`. -/
def rndPosetLe (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) : ZFSet.{u} :=
  let P := rndPosetP M κ
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  ZFSet.sep (fun pr => ∃ p₂ ∈ P, ∃ p₁ ∈ P, pr = ZFSet.pair p₂ p₁ ∧
    ∃ e₂ ∈ ESet, ∃ T₂ ∈ TSet, p₂ = ZFSet.pair e₂ T₂ ∧
    ∃ e₁ ∈ ESet, ∃ T₁ ∈ TSet, p₁ = ZFSet.pair e₁ T₁ ∧
    (∀ i ∈ ZFSet.omega.{u}, ∀ x ∈ κ, ZFSet.pair i x ∈ e₁ →
      ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair j x ∈ e₂) ∧
    (∀ t ∈ T₂, ∀ n ∈ ZFSet.omega.{u}, ∃ s ∈ T₁, dom s = n ∧
      ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e₁,
        ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s)) (ZFSet.prod P P)

/-- Membership of `rndPosetLe M κ` in `M`. -/
theorem rndPosetLe_mem {κ : ZFSet.{u}} (hκM : κ ∈ M) : rndPosetLe M κ ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let P := rndPosetP M κ
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPM : P ∈ M := rndPosetP_mem hκM
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hRanInc : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ i ∈ σ 10, ∀ x ∈ σ 11, ZFSet.pair i x ∈ σ 1 → ∃ j ∈ σ 10, ZFSet.pair j x ∈ σ 3) :=
    PureDelta0.ball 10 (PureDelta0.ball 12
      ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.bex 12 (PureDelta0.pair_mem 0 1 6))))
  have hPull : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ t ∈ σ 2, ∀ n ∈ σ 10, ∃ s ∈ σ 0, dom s = n ∧
        ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran (σ 1),
          ZFSet.pair j x ∈ σ 3 → ZFSet.pair i x ∈ σ 1 →
          ∀ b ∈ σ 12, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s) :=
    PureDelta0.ball 2 (PureDelta0.ball 11 (PureDelta0.bex 2
      ((rnd_pureDelta0_domEq 0 1).and
        (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 6
          ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.ball 18
              ((PureDelta0.pair_mem 3 0 6).imp (PureDelta0.pair_mem 2 0 4)))))))))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p₂ ∈ ρ 1, ∃ p₁ ∈ ρ 1, ρ 0 = ZFSet.pair p₂ p₁ ∧
        ∃ e₂ ∈ ρ 2, ∃ T₂ ∈ ρ 3, p₂ = ZFSet.pair e₂ T₂ ∧
        ∃ e₁ ∈ ρ 2, ∃ T₁ ∈ ρ 3, p₁ = ZFSet.pair e₁ T₁ ∧
        (∀ i ∈ ρ 4, ∀ x ∈ ρ 5, ZFSet.pair i x ∈ e₁ → ∃ j ∈ ρ 4, ZFSet.pair j x ∈ e₂) ∧
        (∀ t ∈ T₂, ∀ n ∈ ρ 4, ∃ s ∈ T₁, dom s = n ∧
          ∀ j ∈ dom t, ∀ i ∈ n, ∀ x ∈ ran e₁,
            ZFSet.pair j x ∈ e₂ → ZFSet.pair i x ∈ e₁ →
            ∀ b ∈ ρ 6, ZFSet.pair j b ∈ t → ZFSet.pair i b ∈ s)) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 6 (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 4).and
          (hRanInc.and hPull)))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [P, ESet, TSet, ZFSet.omega.{u}, κ, zfNat.{u} 2]
    (by simp [hPM, hESetM, hTSetM, hW, hκM, h2M])
  unfold rndPosetLe
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    rfl) (TransitiveModel.prod_mem hPM hPM)

theorem mem_rndPosetLe {κ e₂ T₂ e₁ T₁ : ZFSet.{u}} (hκM : κ ∈ M) :
    ZFSet.pair (ZFSet.pair e₂ T₂) (ZFSet.pair e₁ T₁) ∈ rndPosetLe M κ ↔
      ZFSet.pair e₂ T₂ ∈ rndPosetP M κ ∧ ZFSet.pair e₁ T₁ ∈ rndPosetP M κ ∧
      ran e₁ ⊆ ran e₂ ∧ T₂ ⊆ rndPullbackTree e₁ e₂ T₁ := by
  simp only [rndPosetLe, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp₂, hp₁⟩, p₂', _, p₁', _, hpr, e₂', _, T₂', _, hp2, e₁', _, T₁', _, hp1, hRan, hSub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨e₁'', _, T₁'', _, h1Eq, he₁Inj, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1Eq
    obtain ⟨e₂'', _, T₂'', hT₂T, h2Eq, _, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2Eq
    have hT₂Bin : T₂ ⊆ rndBinSeqs := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hT₂T).2
    refine ⟨hp₂, hp₁, fun x hx => ?_, fun t ht => ZFSet.mem_sep.mpr ⟨hT₂Bin ht, hSub t ht⟩⟩
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    obtain ⟨j, _, hjx⟩ := hRan i (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hix)).1
      x (ZFSet.pair_mem_prod.mp (he₁Inj.1.1 hix)).2 hix
    exact mem_ran.mpr ⟨j, hjx⟩
  · rintro ⟨hp₂, hp₁, hRan, hSub⟩
    obtain ⟨e₂', he₂E, T₂', hT₂T, h2Eq, _, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2Eq
    obtain ⟨e₁', he₁E, T₁', hT₁T, h1Eq, _, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1Eq
    obtain ⟨e₂'', _, _, _, h2Eq', he₂Inj, _, _, _⟩ := (mem_rndPosetP hκM).mp hp₂
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2Eq'
    refine ⟨⟨hp₂, hp₁⟩, _, hp₂, _, hp₁, rfl, e₂, he₂E, T₂, hT₂T, rfl, e₁, he₁E, T₁, hT₁T, rfl,
      fun i _ x _ hix => ?_, fun t ht n hn => (ZFSet.mem_sep.mp (hSub ht)).2 n hn⟩
    obtain ⟨j, hjx⟩ := mem_ran.mp (hRan (mem_ran.mpr ⟨i, hix⟩))
    exact ⟨j, (ZFSet.pair_mem_prod.mp (he₂Inj.1.1 hjx)).1, hjx⟩

theorem rndBinSeqs_isPrunedTree : rndIsPrunedTree (rndBinSeqs.{u}) := by
  refine ⟨⟨fun _ h => h, fun s hs m hm hSub => ?_⟩,
    mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
    fun s hs => ?_⟩
  · obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
    refine mem_finSeqs.mpr ⟨m, hm, ⟨fun pr hpr => ?_, fun x hx => ?_⟩⟩
    · obtain ⟨hprS, x, hx, y, rfl⟩ := mem_restrict.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hsF.1 hprS)).2⟩
    · obtain ⟨y, hxy, hyu⟩ := hsF.2 x (dom_eq_of_isFunc hsF ▸ hSub hx)
      exact ⟨y, mem_restrict.mpr ⟨hxy, x, hx, y, rfl⟩, fun y' hy' => hyu y' (mem_restrict.mp hy').1⟩
  · obtain ⟨n, hn, hsF⟩ := mem_finSeqs.mp hs
    have hDom : dom s = n := dom_eq_of_isFunc hsF
    have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
      change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
    rw [hDom]
    refine ⟨∅, h02, mem_finSeqs.mpr ⟨insert n n, ZFSet.omega_succ hn,
      ⟨fun pr hpr => ?_, fun x hx => ?_⟩⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hpr with rfl | hOld
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h02⟩
      · obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hOld)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, hb⟩
    · rcases ZFSet.mem_insert_iff.mp hx with rfl | hxn
      · refine ⟨∅, ZFSet.mem_insert _ _, fun y hy => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hOld
        · exact (ZFSet.pair_inj.mp hp).2
        · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsF.1 hOld)).1).elim
      · obtain ⟨y, hxy, hyu⟩ := hsF.2 x hxn
        refine ⟨y, ZFSet.mem_insert_of_mem _ hxy, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | hOld
        · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hp).1 ▸ hxn)).elim
        · exact hyu y' hOld

theorem rndMeas_rndBinSeqs : rndMeas (rndBinSeqs.{u}) = 1 := by
  have hAll : ∀ n : ℕ, rndDensity (rndBinSeqs.{u}) n = 1 := fun n => by
    unfold rndDensity rndLevelSet
    open Classical in
    have hEq : (Finset.univ.filter fun v : Fin n → Bool => rndOfFinBool.{u} v ∈ rndBinSeqs) =
        Finset.univ := by
      ext v; simp only [Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
      exact mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc v⟩
    rw [hEq, Finset.card_univ, Fintype.card_fun, Fintype.card_bool, Fintype.card_fin]
    push_cast; exact div_self (by positivity)
  exact le_antisymm (hAll 0 ▸ rndMeas_le_density rndBinSeqs 0)
    (le_rndMeas_iff.mpr fun n => by rw [hAll n])

theorem rnd_idFunc_isInjection {κ : ZFSet.{u}} (hωκ : ZFSet.omega.{u} ⊆ κ) :
    IsInjection ZFSet.omega.{u} κ (idFunc ZFSet.omega.{u}) := by
  have hBij := isBijection_idFunc ZFSet.omega.{u}
  refine ⟨⟨fun pr hpr => ?_, hBij.1.1.2⟩,
    fun x₁ hx₁ x₂ hx₂ y _ h1 h2 =>
      hBij.1.2 x₁ hx₁ x₂ hx₂ y ((pair_mem_idFunc.mp h1).2 ▸ hx₁) h1 h2⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hBij.1.1.1 hpr)
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hωκ hy⟩

/-- Random-real forcing `Random(κ)` in `M`: conditions are pairs `(e, T)` where `e : ω ↪ κ` is a
countable support enumeration with `ω ⊆ ran e` and `T ⊆ 2^{<ω}` is a pruned binary tree of
strictly positive Lebesgue measure (`0 < rndMeas T`), ordered by reverse cylinder inclusion (`ran
e₁ ⊆ ran e₂` and `T₂ ⊆ rndPullbackTree e₁ e₂ T₁`). -/
def randomPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) : ForcingPoset M where
  P := rndPosetP M κ
  le := rndPosetLe M κ
  one := ZFSet.pair (idFunc ZFSet.omega.{u}) rndBinSeqs.{u}
  P_mem := rndPosetP_mem hκM
  le_mem := rndPosetLe_mem hκM
  one_mem := TransitiveModel.pair_mem (idFunc_mem TransitiveModel.omega_mem) rndBinSeqs_mem
  one_mem_P := by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hIdInj := rnd_idFunc_isInjection hωκ
    refine (mem_rndPosetP (M := M) hκM).mpr ⟨idFunc ZFSet.omega.{u},
      (TransitiveModel.mem_funsIn hW hκM).mpr ⟨idFunc_mem hW, hIdInj.1⟩,
      rndBinSeqs,
      (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨rndBinSeqs_mem, fun _ h => h⟩,
      rfl, hIdInj, fun x hx => mem_ran.mpr ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩⟩,
      rndBinSeqs_isPrunedTree, by rw [rndMeas_rndBinSeqs]; norm_num⟩
  le_subset := by unfold rndPosetLe; exact ZFSet.sep_subset
  le_refl := fun p hp => by
    obtain ⟨e, _, T, _, rfl, heInj, _, hPr, _⟩ := (mem_rndPosetP (M := M) hκM).mp hp
    exact (mem_rndPosetLe (M := M) hκM).mpr
      ⟨hp, hp, fun _ h => h, (rndPullbackTree_self heInj hPr).symm ▸ fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    have hLeSub : rndPosetLe M κ ⊆ ZFSet.prod (rndPosetP M κ) (rndPosetP M κ) := by
      unfold rndPosetLe; exact ZFSet.sep_subset
    have hpP := (ZFSet.pair_mem_prod.mp (hLeSub hpq)).1
    have hqP := (ZFSet.pair_mem_prod.mp (hLeSub hpq)).2
    have hrP := (ZFSet.pair_mem_prod.mp (hLeSub hqr)).2
    obtain ⟨ep, _, Tp, _, rfl, _, _, _, _⟩ := (mem_rndPosetP (M := M) hκM).mp hpP
    obtain ⟨eq_, _, Tq, _, rfl, heqInj, _, _, _⟩ := (mem_rndPosetP (M := M) hκM).mp hqP
    obtain ⟨er, _, Tr, _, rfl, herInj, _, _, _⟩ := (mem_rndPosetP (M := M) hκM).mp hrP
    obtain ⟨_, _, hRanQP, hSubPQ⟩ := (mem_rndPosetLe (M := M) hκM).mp hpq
    obtain ⟨_, _, hRanRQ, hSubQR⟩ := (mem_rndPosetLe (M := M) hκM).mp hqr
    exact (mem_rndPosetLe (M := M) hκM).mpr ⟨hpP, hrP, fun x hx => hRanQP (hRanRQ hx),
      fun t ht => rndPullbackTree_trans herInj heqInj hRanRQ hSubQR (hSubPQ ht)⟩
  le_one := fun p hp => by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hIdInj := rnd_idFunc_isInjection hωκ
    have hOneP : ZFSet.pair (idFunc ZFSet.omega.{u}) rndBinSeqs.{u} ∈ rndPosetP M κ :=
      (mem_rndPosetP (M := M) hκM).mpr ⟨idFunc ZFSet.omega.{u},
        (TransitiveModel.mem_funsIn hW hκM).mpr ⟨idFunc_mem hW, hIdInj.1⟩,
        rndBinSeqs,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨rndBinSeqs_mem, fun _ h => h⟩,
        rfl, hIdInj, fun x hx => mem_ran.mpr ⟨x, pair_mem_idFunc.mpr ⟨hx, rfl⟩⟩,
        rndBinSeqs_isPrunedTree, by rw [rndMeas_rndBinSeqs]; norm_num⟩
    obtain ⟨e, _, T, _, rfl, heInj, hCovW, hPr, _⟩ := (mem_rndPosetP (M := M) hκM).mp hp
    refine (mem_rndPosetLe (M := M) hκM).mpr ⟨hp, hOneP, fun x hx => ?_, fun t ht => ?_⟩
    · obtain ⟨i, hix⟩ := mem_ran.mp hx
      obtain ⟨hiW, rfl⟩ := pair_mem_idFunc.mp hix
      exact hCovW hiW
    · refine ZFSet.mem_sep.mpr ⟨hPr.1.1 ht, fun nW hnW => ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp (hPr.1.1 ht)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
      obtain ⟨w, rfl⟩ := exists_rndOfFinBool htF
      let u : Fin n → Bool := fun i => open Classical in
        if h : ∃ j : Fin m, apply e (zfNat.{u} j.val) = zfNat.{u} i.val
        then w (Classical.choose h) else false
      refine ⟨rndOfFinBool.{u} u,
        mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc u⟩,
        dom_eq_of_isFunc (rndOfFinBool_isFunc u),
        fun j _ i hi x _ hjx hix b _ hjb => ?_⟩
      obtain ⟨_, rfl⟩ := pair_mem_idFunc.mp hix
      obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      have hiv : iv < n := zfNat_mem_iff.mp hi
      have hApp : apply e (zfNat.{u} jf.val) = zfNat.{u} iv :=
        apply_eq_of_mem (isFunction_of_isFunc heInj.1) hjx
      have hex : ∃ j' : Fin m, apply e (zfNat.{u} j'.val) = zfNat.{u} iv := ⟨jf, hApp⟩
      have hch : Classical.choose hex = jf := Fin.ext (zfNat_injective
        (heInj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
          ((Classical.choose_spec hex).trans hApp.symm)))
      have huVal : u ⟨iv, hiv⟩ = w jf := by open Classical in simp only [u, hex, ↓reduceDIte, hch]
      rw [← huVal]
      exact (pair_mem_rndOfFinBool_iff u _ _).mpr ⟨⟨iv, hiv⟩, rfl, rfl⟩

/-- Membership characterization for `(randomPoset M κ hκM hωκ).P`. -/
theorem mem_randomPoset_P {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {p : ZFSet.{u}} :
    p ∈ (randomPoset M κ hκM hωκ).P ↔
      ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
        ∃ T ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
          p = ZFSet.pair e T ∧ IsInjection ZFSet.omega.{u} κ e ∧
          ZFSet.omega.{u} ⊆ ran e ∧ rndIsPrunedTree T ∧ 0 < rndMeas T :=
  mem_rndPosetP (M := M) hκM

/-- Order characterization for `(randomPoset M κ hκM hωκ).Le`. -/
theorem randomPoset_le_iff {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {e₂ T₂ e₁ T₁ : ZFSet.{u}} :
    (randomPoset M κ hκM hωκ).Le (ZFSet.pair e₂ T₂) (ZFSet.pair e₁ T₁) ↔
      ZFSet.pair e₂ T₂ ∈ (randomPoset M κ hκM hωκ).P ∧
      ZFSet.pair e₁ T₁ ∈ (randomPoset M κ hκM hωκ).P ∧
      ran e₁ ⊆ ran e₂ ∧ T₂ ⊆ rndPullbackTree e₁ e₂ T₁ :=
  mem_rndPosetLe (M := M) hκM

/-- Compatibility characterization in `randomPoset`: two conditions pulled back to any common
support `e` are compatible iff their pullback intersection has strictly positive measure. -/
theorem randomPoset_compat_iff {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {e₁ T₁ e₂ T₂ e : ZFSet.{u}}
    (hp₁ : ZFSet.pair e₁ T₁ ∈ (randomPoset M κ hκM hωκ).P)
    (hp₂ : ZFSet.pair e₂ T₂ ∈ (randomPoset M κ hκM hωκ).P)
    (heFuns : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e)
    (hRan1 : ran e₁ ⊆ ran e) (hRan2 : ran e₂ ⊆ ran e) :
    (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e₁ T₁) (ZFSet.pair e₂ T₂) ↔
      0 < rndMeas (rndPullbackTree e₁ e T₁ ∩ rndPullbackTree e₂ e T₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨heM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp heFuns
  obtain ⟨_, he₁F, _, hT₁P, h1Eq, he₁Inj, hCov₁, hPr₁, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1Eq
  obtain ⟨_, he₂F, _, hT₂P, h2Eq, he₂Inj, _, hPr₂, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2Eq
  have he₁M : e₁ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₁F).1
  have he₂M : e₂ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₂F).1
  have hT₁M : T₁ ∈ M := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hT₁P).1
  have hT₂M : T₂ ∈ M := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hT₂P).1
  let S₁ := rndPullbackTree e₁ e T₁
  let S₂ := rndPullbackTree e₂ e T₂
  have hS₁Pr : rndIsPrunedTree S₁ := rndPullbackTree_isPrunedTree he₁Inj heInj hPr₁
  have hS₂Pr : rndIsPrunedTree S₂ := rndPullbackTree_isPrunedTree he₂Inj heInj hPr₂
  have hS₁M : S₁ ∈ M := rndPullbackTree_mem he₁M heM hT₁M
  have hS₂M : S₂ ∈ M := rndPullbackTree_mem he₂M heM hT₂M
  have hInterTree : rndIsTree (S₁ ∩ S₂) :=
    ⟨fun s hs => hS₁Pr.1.1 (ZFSet.mem_inter.mp hs).1,
     fun s hs m hm hSub => ZFSet.mem_inter.mpr
       ⟨hS₁Pr.1.2 s (ZFSet.mem_inter.mp hs).1 m hm hSub,
        hS₂Pr.1.2 s (ZFSet.mem_inter.mp hs).2 m hm hSub⟩⟩
  constructor
  · rintro ⟨r, hrP, hr1, hr2⟩
    obtain ⟨er, herF, Tr, hTrP, rfl, herInj, hCovr, hPrr, hPosr⟩ :=
      (mem_randomPoset_P hκM hωκ).mp hrP
    obtain ⟨_, _, hRan1r, hSub1r⟩ := (randomPoset_le_iff hκM hωκ).mp hr1
    obtain ⟨_, _, hRan2r, hSub2r⟩ := (randomPoset_le_iff hκM hωκ).mp hr2
    have herM : er ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp herF).1
    have hRanECnt : IsCountableIn M (ran e) := by
      refine isCountableIn_of_hasSurjectionIn (ran_mem heM) hW ⟨e, heM,
        ⟨fun pr hpr => by
          obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (heInj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hpr⟩⟩,
         heInj.1.2⟩, fun y hy => ?_⟩ isCountableIn_omega
      obtain ⟨i, hiy⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (heInj.1.1 hiy)).1, hiy⟩
    have hRanRCnt : IsCountableIn M (ran er) := by
      refine isCountableIn_of_hasSurjectionIn (ran_mem herM) hW ⟨er, herM,
        ⟨fun pr hpr => by
          obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (herInj.1.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hpr⟩⟩,
         herInj.1.2⟩, fun y hy => ?_⟩ isCountableIn_omega
      obtain ⟨i, hiy⟩ := mem_ran.mp hy
      exact ⟨i, (ZFSet.pair_mem_prod.mp (herInj.1.1 hiy)).1, hiy⟩
    let U := ran e ∪ ran er
    have hUM : U ∈ M := TransitiveModel.union_mem (ran_mem heM) (ran_mem herM)
    have hUκ : U ⊆ κ := fun x hx => by
      rcases ZFSet.mem_union.mp hx with h | h
      · obtain ⟨i, hix⟩ := mem_ran.mp h; exact (ZFSet.pair_mem_prod.mp (heInj.1.1 hix)).2
      · obtain ⟨i, hix⟩ := mem_ran.mp h; exact (ZFSet.pair_mem_prod.mp (herInj.1.1 hix)).2
    obtain ⟨e₄, _, he₄Inj, hRan4⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
      (fun x hx => ZFSet.mem_union.mpr (Or.inr (hCovr hx))) hUκ
      (isCountableIn_union (ran_mem heM) (ran_mem herM) hRanECnt hRanRCnt)
    have hRanE4 : ran e ⊆ ran e₄ := hRan4 ▸ fun _ h => ZFSet.mem_union.mpr (Or.inl h)
    have hRanR4 : ran er ⊆ ran e₄ := hRan4 ▸ fun _ h => ZFSet.mem_union.mpr (Or.inr h)
    let Sr := rndPullbackTree er e₄ Tr
    have hSrPr : rndIsPrunedTree Sr := rndPullbackTree_isPrunedTree herInj he₄Inj hPrr
    have hSrSub1 : Sr ⊆ rndPullbackTree e₁ e₄ T₁ :=
      rndPullbackTree_trans he₁Inj herInj hRan1r hSub1r
    have hSrSub2 : Sr ⊆ rndPullbackTree e₂ e₄ T₂ :=
      rndPullbackTree_trans he₂Inj herInj hRan2r hSub2r
    have hSrSubInter : Sr ⊆ rndPullbackTree e e₄ (S₁ ∩ S₂) := by
      intro t ht
      obtain ⟨mW, hmW, htF⟩ := mem_finSeqs.mp (hSrPr.1.1 ht)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
      have hDomT : dom t = zfNat.{u} m := dom_eq_of_isFunc htF
      refine ZFSet.mem_sep.mpr ⟨hSrPr.1.1 ht, fun nW hnW => ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      have hCov : ∃ k : ℕ, m ≤ k ∧ ∀ i : Fin n,
          ∃ j : Fin k, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} j.val) := by
        let idxOf (i : Fin n) : ℕ := open Classical in
          if h : ∃ j : ℕ, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} j)
          then Classical.choose h + 1 else 0
        refine ⟨max m (Finset.univ.sup idxOf), le_max_left _ _, fun i => ?_⟩
        have hMem : apply e (zfNat.{u} i.val) ∈ ran e₄ := hRanE4 (mem_ran.mpr
          ⟨zfNat i.val, pair_apply_mem (isFunction_of_isFunc heInj.1)
            ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega i.val)⟩)
        obtain ⟨jW, hjW⟩ := mem_ran.mp hMem
        obtain ⟨jv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he₄Inj.1.1 hjW)).1
        have hEq := (apply_eq_of_mem (isFunction_of_isFunc he₄Inj.1) hjW).symm
        have hex : ∃ j : ℕ, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} j) := ⟨jv, hEq⟩
        have hch : Classical.choose hex = jv := zfNat_injective
          (he₄Inj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
            ((Classical.choose_spec hex).symm.trans hEq))
        have hle : idxOf i ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ i)
        have hidx : idxOf i = jv + 1 := by
          open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
        exact ⟨⟨jv, by omega⟩, hEq⟩
      obtain ⟨k, hmk, hkCov⟩ := hCov
      obtain ⟨t', ht'Sr, hDomT', htt'⟩ := rnd_pruned_extend hSrPr (k - m) ht hDomT
      have hEqK : m + (k - m) = k := by omega
      rw [hEqK] at hDomT'
      obtain ⟨_, _, ht'F⟩ := mem_finSeqs.mp (hSrPr.1.1 ht'Sr)
      have ht'Func : ZFSet.IsFunc (zfNat.{u} k) (zfNat.{u} 2) t' :=
        (dom_eq_of_isFunc ht'F ▸ hDomT') ▸ ht'F
      obtain ⟨w, hwEq⟩ := exists_rndOfFinBool ht'Func
      subst hwEq
      let φ : Fin n → Fin k := fun i => Classical.choose (hkCov i)
      have hφSpec : ∀ i : Fin n, apply e (zfNat.{u} i.val) = apply e₄ (zfNat.{u} (φ i).val) :=
        fun i => Classical.choose_spec (hkCov i)
      let u : Fin n → Bool := fun i => w (φ i)
      have huInPull : ∀ (ea Ta : ZFSet.{u}),
          rndOfFinBool.{u} w ∈ rndPullbackTree ea e₄ Ta →
          rndOfFinBool.{u} u ∈ rndPullbackTree ea e Ta := by
        intro ea Ta hwIn
        obtain ⟨_, hwSpec⟩ := ZFSet.mem_sep.mp hwIn
        refine ZFSet.mem_sep.mpr
          ⟨mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc u⟩,
          fun lW hlW => ?_⟩
        obtain ⟨s, hsTa, hDomS, hAg⟩ := hwSpec lW hlW
        refine ⟨s, hsTa, hDomS, fun j _ i hi x hx hjx hix b hb hjb => ?_⟩
        obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff u _ _).mp hjb
        have hxEq : x = apply e₄ (zfNat.{u} (φ jf).val) :=
          (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hjx).symm.trans (hφSpec jf)
        have hφx : ZFSet.pair (zfNat.{u} (φ jf).val) x ∈ e₄ := by
          rw [hxEq]
          exact pair_apply_mem (isFunction_of_isFunc he₄Inj.1)
            ((dom_eq_of_isFunc he₄Inj.1).symm ▸ zfNat_mem_omega (φ jf).val)
        have hφb : ZFSet.pair (zfNat.{u} (φ jf).val) (if u jf then zfNat.{u} 1 else ∅) ∈
            rndOfFinBool.{u} w := (pair_mem_rndOfFinBool_iff w _ _).mpr ⟨φ jf, rfl, rfl⟩
        exact hAg (zfNat (φ jf).val)
          (dom_eq_of_isFunc (rndOfFinBool_isFunc w) ▸ zfNat_mem_iff.mpr (φ jf).isLt)
          i hi x hx hφx hix _ hb hφb
      refine ⟨rndOfFinBool.{u} u,
        ZFSet.mem_inter.mpr ⟨huInPull e₁ T₁ (hSrSub1 ht'Sr), huInPull e₂ T₂ (hSrSub2 ht'Sr)⟩,
        dom_eq_of_isFunc (rndOfFinBool_isFunc u), fun j _ i hi x _ hjx hix b _ hjb => ?_⟩
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      have hiv : iv < n := zfNat_mem_iff.mp hi
      have hjb' : ZFSet.pair j b ∈ rndOfFinBool.{u} w := htt' hjb
      obtain ⟨jf, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hjb'
      have hEqApp : apply e₄ (zfNat.{u} jf.val) = apply e₄ (zfNat.{u} (φ ⟨iv, hiv⟩).val) :=
        (apply_eq_of_mem (isFunction_of_isFunc he₄Inj.1) hjx).trans
          ((apply_eq_of_mem (isFunction_of_isFunc heInj.1) hix).symm.trans (hφSpec ⟨iv, hiv⟩))
      have hjEq : jf = φ ⟨iv, hiv⟩ := Fin.ext (zfNat_injective
        (he₄Inj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _) hEqApp))
      rw [hjEq]
      exact (pair_mem_rndOfFinBool_iff u _ _).mpr ⟨⟨iv, hiv⟩, rfl, rfl⟩
    have hM1 : rndMeas Tr = rndMeas Sr := (rndMeas_rndPullbackTree herInj he₄Inj hRanR4 hPrr).symm
    have hM2 : rndMeas Sr ≤ rndMeas (rndPullbackTree e e₄ (S₁ ∩ S₂)) := rndMeas_mono hSrSubInter
    have hM3 : rndMeas (rndPullbackTree e e₄ (S₁ ∩ S₂)) ≤ rndMeas (S₁ ∩ S₂) :=
      rndMeas_rndPullbackTree_le heInj he₄Inj hRanE4 hInterTree.1
    linarith
  · intro hPos
    let Q := rndPrune (S₁ ∩ S₂)
    have hQM : Q ∈ M := rndPrune_mem (TransitiveModel.inter_mem hS₁M hS₂M)
    have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hInterTree hPos
    have hQPos : 0 < rndMeas Q := by rw [rndMeas_rndPrune hInterTree]; exact hPos
    have hQP : ZFSet.pair e Q ∈ (randomPoset M κ hκM hωκ).P :=
      (mem_randomPoset_P hκM hωκ).mpr ⟨e, heFuns, Q,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨hQM, hQPr.1.1⟩,
        rfl, heInj, fun x hx => hRan1 (hCov₁ hx), hQPr, hQPos⟩
    have hQSub : Q ⊆ S₁ ∩ S₂ := ZFSet.sep_subset
    exact ⟨ZFSet.pair e Q, hQP,
      (randomPoset_le_iff hκM hωκ).mpr
        ⟨hQP, hp₁, hRan1, fun t ht => (ZFSet.mem_inter.mp (hQSub ht)).1⟩,
      (randomPoset_le_iff hκM hωκ).mpr
        ⟨hQP, hp₂, hRan2, fun t ht => (ZFSet.mem_inter.mp (hQSub ht)).2⟩⟩

end RandomForcingTrees

end TopologyByExample.Forcing
