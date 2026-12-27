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
public import TopologyByExample.Forcing.Random.ChainCondition
public import TopologyByExample.Forcing.Random.Definable
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Random.Poset
public import TopologyByExample.Forcing.Random.Pullback
public import TopologyByExample.Forcing.Random.Supports
public import TopologyByExample.Forcing.Random.TreeMeasure
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar

/-!
# Conditions on a common support

Countably many conditions can be pulled back to one support. A condition whose tree is covered by
finitely many trees is compatible with one of them.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `u ≤ (e, Q)` in `randomPoset M κ` and `Q` is covered by a finite union of pullbacks
`rndPullbackTree (e_i) e (T_i)` (`i : Fin k`) of conditions `p_i = (e_i, T_i) ∈ P` with `ran e_i ⊆
ran e`, then `u` is compatible with some `p_i`. -/
theorem rnd_finite_union_compat {κ : ZFSet.{u}} (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {e Q u : ZFSet.{u}} {k : ℕ} {ei Ti : Fin k → ZFSet.{u}}
    (heQ : ZFSet.pair e Q ∈ (randomPoset M κ hκM hωκ).P)
    (huLe : (randomPoset M κ hκM hωκ).Le u (ZFSet.pair e Q))
    (hpiP : ∀ i : Fin k, ZFSet.pair (ei i) (Ti i) ∈ (randomPoset M κ hκM hωκ).P)
    (hpiRan : ∀ i : Fin k, ran (ei i) ⊆ ran e)
    (hQCov : ∀ s ∈ Q, ∃ i : Fin k, s ∈ rndPullbackTree (ei i) e (Ti i)) :
    ∃ i : Fin k, (randomPoset M κ hκM hωκ).Compat u (ZFSet.pair (ei i) (Ti i)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have huP : u ∈ (randomPoset M κ hκM hωκ).P := (ZFSet.pair_mem_prod.mp
    ((randomPoset M κ hκM hωκ).le_subset huLe)).1
  obtain ⟨eu, heuF, Tu, _, rfl, heuInj, _, hTuPr, hTuPos⟩ := (mem_randomPoset_P hκM hωκ).mp huP
  obtain ⟨_, _, _, _, hEqE, heInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp heQ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEqE
  obtain ⟨_, _, hRanEU, hTuSub⟩ := (randomPoset_le_iff hκM hωκ).mp huLe
  have hpiProps : ∀ i : Fin k, IsInjection ZFSet.omega.{u} κ (ei i) ∧ rndIsPrunedTree (Ti i) := by
    intro i
    obtain ⟨_, _, _, _, hEq, hInj, _, hPr, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hpiP i)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨hInj, hPr⟩
  by_contra hNo; push Not at hNo
  let R : Fin k → ZFSet.{u} := fun i => rndPullbackTree (ei i) eu (Ti i)
  have hRZero : ∀ i : Fin k, rndMeas (Tu ∩ R i) = 0 := fun i => by
    have hNotPos : ¬ 0 < rndMeas (rndPullbackTree eu eu Tu ∩ R i) := fun hPos =>
      hNo i ((randomPoset_compat_iff hκM hωκ huP (hpiP i) heuF heuInj
        (fun _ h => h) (fun x hx => hRanEU (hpiRan i hx))).mpr hPos)
    rw [rndPullbackTree_self heuInj hTuPr] at hNotPos
    exact le_antisymm (not_lt.mp hNotPos) (rndMeas_nonneg _)
  let ε : ℝ := rndMeas Tu / ((k : ℝ) + 1)
  have hεPos : 0 < ε := by positivity
  have hSmall : ∀ i : Fin k, ∃ M : ℕ, rndDensity (Tu ∩ R i) M < ε := fun i =>
    exists_rndDensity_lt (by rw [hRZero i]; exact hεPos)
  let M : ℕ := Finset.univ.sup fun i => Classical.choose (hSmall i)
  have hInterTree : ∀ i : Fin k, rndIsTree (Tu ∩ R i) := fun i =>
    let hRPr := rndPullbackTree_isPrunedTree (hpiProps i).1 heuInj (hpiProps i).2
    ⟨fun s hs => hTuPr.1.1 (ZFSet.mem_inter.mp hs).1,
     fun s hs m hm hSub => ZFSet.mem_inter.mpr
       ⟨hTuPr.1.2 s (ZFSet.mem_inter.mp hs).1 m hm hSub,
        hRPr.1.2 s (ZFSet.mem_inter.mp hs).2 m hm hSub⟩⟩
  have hSumLt : ∑ i : Fin k, rndDensity (Tu ∩ R i) M < rndDensity Tu M := by
    have h1 : ∑ i : Fin k, rndDensity (Tu ∩ R i) M ≤ (k : ℝ) * ε := by
      calc ∑ i : Fin k, rndDensity (Tu ∩ R i) M
          ≤ ∑ _i : Fin k, ε := Finset.sum_le_sum fun i _ =>
            le_of_lt (lt_of_le_of_lt
              (rndDensity_antitone (hInterTree i) (Finset.le_sup (Finset.mem_univ i)))
              (Classical.choose_spec (hSmall i)))
        _ = (k : ℝ) * ε := by rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul]
    have h2 : (k : ℝ) * ε < rndMeas Tu := by
      have : rndMeas Tu - (k : ℝ) * ε = rndMeas Tu / ((k : ℝ) + 1) := by
        unfold ε; field_simp; ring
      linarith
    linarith [rndMeas_le_density Tu M]
  -- Pick `w ∈ rndLevelSet Tu M` outside `⋃_i rndLevelSet (R i) M`.
  have hExW : ∃ w ∈ rndLevelSet Tu M, ∀ i : Fin k, w ∉ rndLevelSet (R i) M := by
    by_contra hAll; push Not at hAll
    have hSub : rndLevelSet Tu M ⊆
        Finset.univ.biUnion fun i : Fin k => rndLevelSet (Tu ∩ R i) M := by
      intro w hw
      obtain ⟨i, hi⟩ := hAll w hw
      exact Finset.mem_biUnion.mpr ⟨i, Finset.mem_univ i,
        mem_rndLevelSet.mpr (ZFSet.mem_inter.mpr ⟨mem_rndLevelSet.mp hw, mem_rndLevelSet.mp hi⟩)⟩
    have hCard : (rndLevelSet Tu M).card ≤ ∑ i : Fin k, (rndLevelSet (Tu ∩ R i) M).card :=
      le_trans (Finset.card_le_card hSub) Finset.card_biUnion_le
    have hCast : ((rndLevelSet Tu M).card : ℝ) ≤
        ∑ i : Fin k, ((rndLevelSet (Tu ∩ R i) M).card : ℝ) := by
      have hC := (Nat.cast_le (α := ℝ)).mpr hCard
      push_cast at hC; exact hC
    have hDiv := div_le_div_of_nonneg_right hCast (show (0 : ℝ) ≤ (2 : ℝ) ^ M by positivity)
    rw [Finset.sum_div] at hDiv
    change rndDensity Tu M ≤ ∑ i : Fin k, rndDensity (Tu ∩ R i) M at hDiv
    linarith
  obtain ⟨w, hwTu, hwNotR⟩ := hExW
  have htTu : rndOfFinBool.{u} w ∈ Tu := mem_rndLevelSet.mp hwTu
  have hFail : ∀ i : Fin k, ∃ Li : ℕ, ∀ s ∈ Ti i, dom s = zfNat.{u} Li →
      ¬ (∀ j ∈ dom (rndOfFinBool.{u} w), ∀ a ∈ zfNat.{u} Li, ∀ x ∈ ran (ei i),
          ZFSet.pair j x ∈ eu → ZFSet.pair a x ∈ ei i →
          ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ rndOfFinBool.{u} w → ZFSet.pair a b ∈ s) := by
    intro i
    by_contra hAll; push Not at hAll
    refine hwNotR i (mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr ⟨hTuPr.1.1 htTu, fun lW hlW => ?_⟩))
    obtain ⟨lv, rfl⟩ := mem_omega_iff.mp hlW
    exact hAll lv
  let LOf : Fin k → ℕ := fun i => Classical.choose (hFail i)
  -- Pick `L : ℕ` so `e[L]` covers `ei i [LOf i]` for every `i : Fin k`.
  have hCovL : ∃ L : ℕ, ∀ i : Fin k, ∀ a : Fin (LOf i),
      ∃ idx : Fin L, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} idx.val) := by
    have hEach : ∀ i : Fin k, ∃ L : ℕ, ∀ a : Fin (LOf i),
        ∃ idx : Fin L, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} idx.val) := by
      intro i
      let idxOf (a : Fin (LOf i)) : ℕ := open Classical in
        if h : ∃ l : ℕ, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} l)
        then Classical.choose h + 1 else 0
      refine ⟨Finset.univ.sup idxOf, fun a => ?_⟩
      have hMem : apply (ei i) (zfNat.{u} a.val) ∈ ran e := hpiRan i (mem_ran.mpr
        ⟨zfNat a.val, pair_apply_mem (isFunction_of_isFunc (hpiProps i).1.1)
          ((dom_eq_of_isFunc (hpiProps i).1.1).symm ▸ zfNat_mem_omega a.val)⟩)
      obtain ⟨lW, hlW⟩ := mem_ran.mp hMem
      obtain ⟨lv, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (heInj.1.1 hlW)).1
      have hEq := (apply_eq_of_mem (isFunction_of_isFunc heInj.1) hlW).symm
      have hex : ∃ l : ℕ, apply (ei i) (zfNat.{u} a.val) = apply e (zfNat.{u} l) := ⟨lv, hEq⟩
      have hch : Classical.choose hex = lv := zfNat_injective
        (heInj.apply_inj (zfNat_mem_omega _) (zfNat_mem_omega _)
          ((Classical.choose_spec hex).symm.trans hEq))
      have hle : idxOf a ≤ Finset.univ.sup idxOf := Finset.le_sup (Finset.mem_univ a)
      have hidx : idxOf a = lv + 1 := by open Classical in simp only [idxOf, hex, ↓reduceDIte, hch]
      exact ⟨⟨lv, by omega⟩, hEq⟩
    let Lbig := Finset.univ.sup fun i : Fin k => Classical.choose (hEach i)
    refine ⟨Lbig, fun i a => ?_⟩
    obtain ⟨idx, hEq⟩ := Classical.choose_spec (hEach i) a
    have hle : Classical.choose (hEach i) ≤ Lbig :=
      Finset.le_sup (f := fun i : Fin k => Classical.choose (hEach i)) (Finset.mem_univ i)
    exact ⟨⟨idx.val, lt_of_lt_of_le idx.isLt hle⟩, hEq⟩
  obtain ⟨L, hLCov⟩ := hCovL
  -- Pull back `t = rndOfFinBool w ∈ Tu ⊆ rndPullbackTree e eu Q` to level `L` of `Q`.
  obtain ⟨r, hrQ, hDomR, hAgTR⟩ := (ZFSet.mem_sep.mp (hTuSub htTu)).2 (zfNat L) (zfNat_mem_omega L)
  obtain ⟨i, hrSi⟩ := hQCov r hrQ
  obtain ⟨s, hsTi, hDomS, hAgRS⟩ :=
    (ZFSet.mem_sep.mp hrSi).2 (zfNat (LOf i)) (zfNat_mem_omega (LOf i))
  refine Classical.choose_spec (hFail i) s hsTi hDomS fun j hj a ha x hx hjx hax b hb hjb => ?_
  obtain ⟨av, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (LOf i)) ha)
  have hav : av < LOf i := zfNat_mem_iff.mp ha
  obtain ⟨idx, hIdxEq⟩ := hLCov i ⟨av, hav⟩
  have hxEq : x = apply e (zfNat.{u} idx.val) :=
    (apply_eq_of_mem (isFunction_of_isFunc (hpiProps i).1.1) hax).symm.trans hIdxEq
  have hIdxMem : ZFSet.pair (zfNat.{u} idx.val) x ∈ e := by
    rw [hxEq]
    exact pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ zfNat_mem_omega idx.val)
  have hrb : ZFSet.pair (zfNat.{u} idx.val) b ∈ r :=
    hAgTR j hj (zfNat idx.val) (zfNat_mem_iff.mpr idx.isLt) x (mem_ran.mpr ⟨_, hIdxMem⟩)
      hjx hIdxMem b hb hjb
  exact hAgRS (zfNat idx.val) (hDomR ▸ zfNat_mem_iff.mpr idx.isLt) (zfNat av) ha x hx
    hIdxMem hax b hb hrb

/-- Build the pullback map `pullMap : P_all → 𝒫^M(rndBinSeqs)` sending `t = (et, Tt) ∈ P_all`
to `rndPullbackTree et e Tt` inside `M`. -/
private theorem rnd_build_pullMap {κ P_all e : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hPAllM : P_all ∈ M)
    (hPAllSub : P_all ⊆ (randomPoset M κ hκM hωκ).P) (heM : e ∈ M) :
    ∃ pullMap ∈ TransitiveModel.funsIn M P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}),
      ∀ et Tt, ZFSet.pair et Tt ∈ P_all →
        apply pullMap (ZFSet.pair et Tt) = rndPullbackTree et e Tt := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hPowBM : TransitiveModel.powersetIn M rndBinSeqs.{u} ∈ M := TransitiveModel.powersetIn_mem hB
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  let pullMap := ZFSet.sep (fun pr => ∃ t ∈ P_all,
    ∃ S ∈ TransitiveModel.powersetIn M rndBinSeqs.{u},
    pr = ZFSet.pair t S ∧ ∃ et ∈ ESet, ∃ Tt ∈ TSet, t = ZFSet.pair et Tt ∧
    (∀ s ∈ S, ∀ n ∈ ZFSet.omega.{u}, ∃ r ∈ Tt, dom r = n ∧
      ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ e → ZFSet.pair i x ∈ et →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) ∧
    (∀ s ∈ rndBinSeqs.{u}, (∀ n ∈ ZFSet.omega.{u}, ∃ r ∈ Tt, dom r = n ∧
      ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ e → ZFSet.pair i x ∈ et →
        ∀ b ∈ zfNat.{u} 2, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) → s ∈ S))
    (ZFSet.prod P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}))
  have hPullMapM : pullMap ∈ M := by
    have hPB : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ∀ n ∈ σ 3, ∃ r ∈ σ 1, dom r = n ∧
          ∀ j ∈ dom (σ 0), ∀ i ∈ n, ∀ x ∈ ran (σ 2),
            ZFSet.pair j x ∈ σ 4 → ZFSet.pair i x ∈ σ 2 →
            ∀ b ∈ σ 5, ZFSet.pair j b ∈ σ 0 → ZFSet.pair i b ∈ r) :=
      PureDelta0.ball 3 (PureDelta0.bex 2
        ((rnd_pureDelta0_domEq 0 1).and
          (PureDelta0.ball_dom 2 (PureDelta0.ball 2 (PureDelta0.ball_ran 6
            ((PureDelta0.pair_mem 2 0 9).imp ((PureDelta0.pair_mem 1 0 7).imp
              (PureDelta0.ball 10
                ((PureDelta0.pair_mem 3 0 6).imp (PureDelta0.pair_mem 2 0 4))))))))))
    let shPB : ℕ → ℕ := fun i =>
      match i with | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 10 | 4 => 11 | _ => 12
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair t S ∧
          ∃ et ∈ ρ 3, ∃ Tt ∈ ρ 4, t = ZFSet.pair et Tt ∧
          (∀ s ∈ S, ∀ n ∈ ρ 5, ∃ r ∈ Tt, dom r = n ∧
            ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ ρ 6 → ZFSet.pair i x ∈ et →
              ∀ b ∈ ρ 7, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) ∧
          (∀ s ∈ ρ 8, (∀ n ∈ ρ 5, ∃ r ∈ Tt, dom r = n ∧
            ∀ j ∈ dom s, ∀ i ∈ n, ∀ x ∈ ran et, ZFSet.pair j x ∈ ρ 6 → ZFSet.pair i x ∈ et →
              ∀ b ∈ ρ 7, ZFSet.pair j b ∈ s → ZFSet.pair i b ∈ r) → s ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.ball 2 (hPB.reindex shPB)).and
            (PureDelta0.ball 12 ((hPB.reindex shPB).imp (PureDelta0.mem 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [P_all, TransitiveModel.powersetIn M rndBinSeqs.{u}, ESet, TSet, ZFSet.omega.{u},
        e, zfNat.{u} 2, rndBinSeqs.{u}]
      (by simp [hPAllM, hPowBM, hESetM, hTSetM, hW, heM, h2M, hB])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hPAllM hPowBM)
  have hPullMapFunc : ZFSet.IsFunc P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}) pullMap := by
    refine ⟨ZFSet.sep_subset, fun t htA => ?_⟩
    obtain ⟨et, hetF, Tt, hTtP, rfl, _, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hPAllSub htA)
    have hetM : et ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp hetF).1
    have hTtM : Tt ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hTtP).1
    let St := rndPullbackTree et e Tt
    have hStPow : St ∈ TransitiveModel.powersetIn M rndBinSeqs.{u} :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨rndPullbackTree_mem hetM heM hTtM, ZFSet.sep_subset⟩
    refine ⟨St, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htA, hStPow⟩,
      _, htA, St, hStPow, rfl, et, hetF, Tt, hTtP, rfl,
      fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB hSpec => ZFSet.mem_sep.mpr ⟨hsB, hSpec⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, _, _, S'', hS''P, hp, et', _, Tt', _, htEq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htEq
    have hS''Sub := ((TransitiveModel.mem_powersetIn hB).mp hS''P).2
    exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hS''Sub hs, h1 s hs⟩,
      fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
  refine ⟨pullMap, (TransitiveModel.mem_funsIn hPAllM hPowBM).mpr ⟨hPullMapM, hPullMapFunc⟩,
    fun et Tt htA => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hPullMapFunc)
    ((dom_eq_of_isFunc hPullMapFunc).symm ▸ htA)
  obtain ⟨_, t', _, S, hSP, hp, et', _, Tt', _, htEq, h1, h2⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq1.trans htEq)
  have hSSub := ((TransitiveModel.mem_powersetIn hB).mp hSP).2
  rw [hEq2]
  exact ZFSet.ext fun s => ⟨fun hs => ZFSet.mem_sep.mpr ⟨hSSub hs, h1 s hs⟩,
    fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩

/-- Merge the supports of a condition `p₀ = (e₀, T₀)` and all conditions appearing in the range
of an antichain map `F : (ω × ω) → antichainsIn M (randomPoset M κ)` into a single countable
enumeration `e : ω ↪ κ` in `M`, together with an injection `g : P_all ↪ ω` and the pullback map
`pullMap : P_all → 𝒫^M(rndBinSeqs)`. -/
theorem rnd_merge_F_supports {κ F e₀ T₀ : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (hFFuns : F ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ))) :
    let poset := randomPoset M κ hκM hωκ
    let P_all := ZFSet.sUnion (ran F)
    ∃ e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ,
      IsInjection ZFSet.omega.{u} κ e ∧ ran e₀ ⊆ ran e ∧
      P_all ∈ M ∧ P_all ⊆ poset.P ∧
      (∃ g ∈ M, IsInjection P_all ZFSet.omega.{u} g) ∧
      (∀ t ∈ P_all, ∃ et Tt, t = ZFSet.pair et Tt ∧ ran et ⊆ ran e) ∧
      ∃ pullMap ∈ TransitiveModel.funsIn M P_all (TransitiveModel.powersetIn M rndBinSeqs.{u}),
        ∀ et Tt, ZFSet.pair et Tt ∈ P_all →
          apply pullMap (ZFSet.pair et Tt) = rndPullbackTree et e Tt := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let poset := randomPoset M κ hκM hωκ
  obtain ⟨_, he₀F, _, _, h0Eq, he₀Inj, hCov₀, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hW hW)
    (antichainsIn_mem poset)).mp hFFuns
  let P_all := ZFSet.sUnion (ran F)
  have hRanFM : ran F ∈ M := ran_mem hFM
  have hPAllM : P_all ∈ M := TransitiveModel.sUnion_mem hRanFM
  have hPAllSub : P_all ⊆ poset.P := fun t ht => by
    obtain ⟨A, hAF, htA⟩ := ZFSet.mem_sUnion.mp ht
    obtain ⟨x, hxA⟩ := mem_ran.mp hAF
    exact ((mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2).2.1 htA
  have hRanFCnt : IsCountableIn M (ran F) := by
    have hWWCnt : IsCountableIn M (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
      hasInjectionIn_omega_prod_omega
    refine isCountableIn_of_hasSurjectionIn hRanFM (TransitiveModel.prod_mem hW hW)
      ⟨F, hFM, ⟨fun pr hpr => by
        obtain ⟨x, hx, A, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hpr⟩⟩,
       hFFunc.2⟩, fun A hAF => ?_⟩ hWWCnt
    obtain ⟨x, hxA⟩ := mem_ran.mp hAF
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).1, hxA⟩
  have hPAllCnt : IsCountableIn M P_all := by
    refine isCountableIn_sUnion_of_isCountableIn hRanFM hRanFCnt fun A hAF => ?_
    obtain ⟨x, hxA⟩ := mem_ran.mp hAF
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hxA)).2
    exact randomPoset_hasCCC hκM hωκ A hAM hAnti
  let ESet := TransitiveModel.funsIn M ZFSet.omega.{u} κ
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hESetM : ESet ∈ M := TransitiveModel.funsIn_mem hW hκM
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  let U := ZFSet.sep (fun x => (∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ e₀) ∨
    ∃ t ∈ P_all, ∃ et ∈ ESet, ∃ Tt ∈ TSet, t = ZFSet.pair et Tt ∧
      ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair i x ∈ et) κ
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ i ∈ ρ 1, ZFSet.pair i (ρ 0) ∈ ρ 2) ∨
        ∃ t ∈ ρ 3, ∃ et ∈ ρ 4, ∃ Tt ∈ ρ 5, t = ZFSet.pair et Tt ∧
          ∃ i ∈ ρ 1, ZFSet.pair i (ρ 0) ∈ et) :=
      (PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).or
        (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.bex 4 (PureDelta0.pair_mem 0 4 2))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, e₀, P_all, ESet, TSet]
      (by simp [hW, he₀M, hPAllM, hESetM, hTSetM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hκM
  have hUCnt : IsCountableIn M U := by
    let P_ext := insert (ZFSet.pair e₀ T₀) P_all
    have hp₀M : ZFSet.pair e₀ T₀ ∈ M := TransitiveModel.trans poset.P_mem hp₀
    have hPExtM : P_ext ∈ M := TransitiveModel.insert_mem hp₀M hPAllM
    have hPExtCnt : IsCountableIn M P_ext := isCountableIn_insert hp₀M hPAllM hPAllCnt
    let DomProd := ZFSet.prod P_ext ZFSet.omega.{u}
    have hDomProdM : DomProd ∈ M := TransitiveModel.prod_mem hPExtM hW
    have hDomProdCnt : IsCountableIn M DomProd :=
      hasInjectionIn_trans hDomProdM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hPExtM hW hW hW hPExtCnt (hasInjectionIn_refl hW))
        hasInjectionIn_omega_prod_omega
    let sur := ZFSet.sep (fun pr => ∃ t ∈ P_ext, ∃ i ∈ ZFSet.omega.{u}, ∃ x ∈ U,
      pr = ZFSet.pair (ZFSet.pair t i) x ∧
      ∃ et ∈ ESet, ∃ Tt ∈ TSet, t = ZFSet.pair et Tt ∧ ZFSet.pair i x ∈ et)
      (ZFSet.prod DomProd U)
    have hSurM : sur ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ t ∈ ρ 1, ∃ i ∈ ρ 2, ∃ x ∈ ρ 3, ∃ q ∈ ρ 6,
            q = ZFSet.pair t i ∧ ρ 0 = ZFSet.pair q x ∧
            ∃ et ∈ ρ 4, ∃ Tt ∈ ρ 5, t = ZFSet.pair et Tt ∧ ZFSet.pair i x ∈ et) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 9
          ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 0 1 4).and
            (PureDelta0.bex 8 (PureDelta0.bex 10
              ((PureDelta0.isPair 1 0 5).and (PureDelta0.pair_mem 4 3 1)))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [P_ext, ZFSet.omega.{u}, U, ESet, TSet, DomProd]
        (by simp [hPExtM, hW, hUM, hESetM, hTSetM, hDomProdM])
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
        (TransitiveModel.prod_mem hDomProdM hUM)
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨t, ht, i, hi, x, hx, q, _, rfl, hpr, hRest⟩
        exact ⟨t, ht, i, hi, x, hx, hpr, hRest⟩
      · rintro ⟨t, ht, i, hi, x, hx, hpr, hRest⟩
        exact ⟨t, ht, i, hi, x, hx, ZFSet.pair t i, ZFSet.pair_mem_prod.mpr ⟨ht, hi⟩,
          rfl, hpr, hRest⟩
    refine isCountableIn_of_hasSurjectionIn hUM hDomProdM
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun q hq => ?_⟩, fun x hxU => ?_⟩ hDomProdCnt
    · obtain ⟨t, htE, i, hiW, rfl⟩ := ZFSet.mem_prod.mp hq
      have htP : t ∈ poset.P := by
        rcases ZFSet.mem_insert_iff.mp htE with rfl | htA
        · exact hp₀
        · exact hPAllSub htA
      obtain ⟨et, hetF, Tt, hTtP, rfl, hetInj, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp htP
      obtain ⟨x, hix, hxu⟩ := hetInj.1.2 i hiW
      have hxκ := (ZFSet.pair_mem_prod.mp (hetInj.1.1 hix)).2
      have hxU : x ∈ U := ZFSet.mem_sep.mpr ⟨hxκ, by
        rcases ZFSet.mem_insert_iff.mp htE with hEq | htA
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          exact Or.inl ⟨i, hiW, hix⟩
        · exact Or.inr ⟨_, htA, et, hetF, Tt, hTtP, rfl, i, hiW, hix⟩⟩
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hxU⟩,
        _, htE, i, hiW, x, hxU, rfl, et, hetF, Tt, hTtP, rfl, hix⟩, fun x' hx' => ?_⟩
      obtain ⟨_, t', _, i', _, x'', _, hp, et', _, Tt', _, htEq, hi'x'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨hqEq, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htEq
      exact hxu x' hi'x'
    · obtain ⟨_, (⟨i, hiW, hix⟩ | ⟨t, htA, et, hetF, Tt, hTtP, rfl, i, hiW, hix⟩)⟩ :=
        ZFSet.mem_sep.mp hxU
      · obtain ⟨_, he₀F', _, hT₀P, h0Eq', _, _, _, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq'
        exact ⟨ZFSet.pair (ZFSet.pair e₀ T₀) i,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hiW⟩,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hiW⟩, hxU⟩,
            _, ZFSet.mem_insert _ _, i, hiW, x, hxU, rfl, e₀, he₀F', T₀, hT₀P, rfl, hix⟩⟩
      · exact ⟨ZFSet.pair (ZFSet.pair et Tt) i,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ htA, hiW⟩,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ htA, hiW⟩, hxU⟩,
            _, ZFSet.mem_insert_of_mem _ htA, i, hiW, x, hxU, rfl, et, hetF, Tt, hTtP, rfl, hix⟩⟩
  have hRan0SubU : ran e₀ ⊆ U := fun x hx => by
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).2,
      Or.inl ⟨i, (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hix)).1, hix⟩⟩
  obtain ⟨e, heFuns, heInj, hRanE⟩ := rnd_exists_enum_of_isCountableIn hκM hUM
    (fun x hx => hRan0SubU (hCov₀ hx)) ZFSet.sep_subset hUCnt
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heFuns).1
  have hEachRan : ∀ t ∈ P_all, ∃ et Tt, t = ZFSet.pair et Tt ∧ ran et ⊆ ran e := by
    intro t htA
    obtain ⟨et, hetF, Tt, hTtP, rfl, hetInj, _, _, _⟩ :=
      (mem_randomPoset_P hκM hωκ).mp (hPAllSub htA)
    refine ⟨et, Tt, rfl, fun x hx => ?_⟩
    obtain ⟨i, hix⟩ := mem_ran.mp hx
    rw [hRanE]
    exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hetInj.1.1 hix)).2,
      Or.inr ⟨_, htA, et, hetF, Tt, hTtP, rfl, i, (ZFSet.pair_mem_prod.mp (hetInj.1.1 hix)).1, hix⟩⟩
  obtain ⟨pullMap, hPullMapFuns, hPullMapEq⟩ := rnd_build_pullMap hκM hωκ hPAllM hPAllSub heM
  exact ⟨e, heFuns, heInj, hRanE ▸ hRan0SubU, hPAllM, hPAllSub, hPAllCnt, hEachRan,
    pullMap, hPullMapFuns, hPullMapEq⟩

end RandomForcingTrees

end TopologyByExample.Forcing
