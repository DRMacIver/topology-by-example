/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.CantorSpace.Rothberger
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Codes of null sets

Every point of Cantor space lies in a null set with a code in the model. The set of codes belongs to
the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The pruned tree `avoidPrefixTree y k`: finite binary sequences `s` that, once they reach
length `k + 1`, disagree with `y` at some coordinate `i ≤ k`. -/
private def avoidPrefixTree (y k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s =>
    (∀ i ∈ insert k k, i ∈ dom s) → ∃ i ∈ insert k k, bitsDifferAt s y i) rndBinSeqs.{u}

private theorem avoidPrefixTree_mem {y k : ZFSet.{u}}
    (hyM : y ∈ M) (hkW : k ∈ ZFSet.omega.{u}) : avoidPrefixTree y k ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hk1M : insert k k ∈ M := TransitiveModel.trans hW (ZFSet.omega_succ hkW)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ i ∈ ρ 1, i ∈ dom (ρ 0)) →
        ∃ i ∈ ρ 1, (ZFSet.pair i (ρ 2) ∈ ρ 0 ∧ ZFSet.pair i (ρ 3) ∈ ρ 4) ∨
          (ZFSet.pair i (ρ 3) ∈ ρ 0 ∧ ZFSet.pair i (ρ 2) ∈ ρ 4)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).imp
      (PureDelta0.bex 1 (((PureDelta0.pair_mem 0 3 1).and (PureDelta0.pair_mem 0 4 5)).or
        ((PureDelta0.pair_mem 0 4 1).and (PureDelta0.pair_mem 0 3 5))))
  have hD1 := hRaw.toDefinable1 (M := M) [insert k k, zfNat.{u} 1, ∅, y]
    (by simp [hk1M, h1M, h0M, hyM])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [bitsDifferAt, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) rndBinSeqs_mem

private theorem avoidPrefixTree_isPrunedTree {y k : ZFSet.{u}}
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) :
    rndIsPrunedTree (avoidPrefixTree y k) := by
  classical
  have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  refine ⟨⟨ZFSet.sep_subset, fun s hs m hmW hSub => ?_⟩, ?_, fun s hs => ?_⟩
  · have hsB := (ZFSet.mem_sep.mp hs).1
    obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hsB
    have hdomS : dom s = n := dom_eq_of_isFunc hsF
    have hResB : restrict s m ∈ rndBinSeqs.{u} := by
      refine mem_finSeqs.mpr ⟨m, hmW, fun pr hpr => ?_, fun i hi => ?_⟩
      · obtain ⟨hprs, a, ha, b, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hsF.1 hprs)).2⟩
      · obtain ⟨b, hib, huniq⟩ := hsF.2 i (hdomS ▸ hSub hi)
        exact ⟨b, mem_restrict.mpr ⟨hib, i, hi, b, rfl⟩,
          fun b' hb' => huniq b' (mem_restrict.mp hb').1⟩
    have hDomRes : dom (restrict s m) = m := by
      apply ZFSet.ext; intro a; rw [mem_dom]; constructor
      · rintro ⟨b, hab⟩; obtain ⟨_, i, hi, _, hp⟩ := mem_restrict.mp hab
        exact (ZFSet.pair_inj.mp hp).1 ▸ hi
      · intro ha; obtain ⟨b, hab, _⟩ := hsF.2 a (hdomS ▸ hSub ha)
        exact ⟨b, mem_restrict.mpr ⟨hab, a, ha, b, rfl⟩⟩
    refine ZFSet.mem_sep.mpr ⟨hResB, fun hAll => ?_⟩
    obtain ⟨i, hi, hDiff⟩ := (ZFSet.mem_sep.mp hs).2 fun j hj => hSub (hDomRes ▸ hAll j hj)
    have him : i ∈ m := hDomRes ▸ hAll i hi
    refine ⟨i, hi, ?_⟩
    rcases hDiff with ⟨h1, h0⟩ | ⟨h0, h1⟩
    · exact Or.inl ⟨mem_restrict.mpr ⟨h1, i, him, zfNat 1, rfl⟩, h0⟩
    · exact Or.inr ⟨mem_restrict.mpr ⟨h0, i, him, ∅, rfl⟩, h1⟩
  · refine ZFSet.mem_sep.mpr ⟨h0B, fun hAll => ?_⟩
    obtain ⟨_, h⟩ := mem_dom.mp (hAll k (ZFSet.mem_insert k k))
    exact (ZFSet.notMem_empty _ h).elim
  · have hsB := (ZFSet.mem_sep.mp hs).1
    obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hsB
    have hdomS : dom s = n := dom_eq_of_isFunc hsF
    obtain ⟨yb, hnyb, _⟩ := hyF.2 n hnW
    have hyb2 := (ZFSet.pair_mem_prod.mp (hyF.1 hnyb)).2
    let b : ZFSet.{u} := if yb = ∅ then zfNat.{u} 1 else ∅
    have hb2 : b ∈ zfNat.{u} 2 := by
      dsimp only [b]; split_ifs
      · exact zfNat_mem_iff.mpr (by omega)
      · exact zero_mem_two
    have hDiffN : bitsDifferAt (insert (ZFSet.pair (dom s) b) s) y n := by
      rcases eq_zero_or_one_of_mem_two hyb2 with hy0 | hy1
      · have hb1 : b = zfNat.{u} 1 := by simp only [b, hy0, ↓reduceIte]
        rw [hb1]; exact Or.inl ⟨hdomS ▸ ZFSet.mem_insert _ _, hy0 ▸ hnyb⟩
      · have hne : zfNat.{u} 1 ≠ ∅ := zfNat_zero_ne_zfNat_one.symm
        have hb0 : b = ∅ := by simp only [b, hy1, hne, ↓reduceIte]
        rw [hb0]; exact Or.inr ⟨hdomS ▸ ZFSet.mem_insert _ _, hy1 ▸ hnyb⟩
    refine ⟨b, hb2, ZFSet.mem_sep.mpr ⟨extend_mem_rndBinSeqs hsB hb2, fun hAll => ?_⟩⟩
    have hDomIns : dom (insert (ZFSet.pair (dom s) b) s) = insert n n := by
      apply ZFSet.ext; intro a; rw [mem_dom]; constructor
      · rintro ⟨c, hc⟩
        rcases ZFSet.mem_insert_iff.mp hc with hp | hcs
        · rw [(ZFSet.pair_inj.mp hp).1, hdomS]; exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_iff.mpr (Or.inr (hdomS ▸ mem_dom.mpr ⟨c, hcs⟩))
      · intro ha
        rcases ZFSet.mem_insert_iff.mp ha with rfl | han
        · exact ⟨b, hdomS ▸ ZFSet.mem_insert _ _⟩
        · obtain ⟨c, hac⟩ := mem_dom.mp (hdomS.symm ▸ han)
          exact ⟨c, ZFSet.mem_insert_iff.mpr (Or.inr hac)⟩
    by_cases hOld : ∀ i ∈ insert k k, i ∈ dom s
    · obtain ⟨i, hi, hDiff⟩ := (ZFSet.mem_sep.mp hs).2 hOld
      refine ⟨i, hi, ?_⟩
      rcases hDiff with ⟨h1, h0⟩ | ⟨h0, h1⟩
      · exact Or.inl ⟨ZFSet.mem_insert_iff.mpr (Or.inr h1), h0⟩
      · exact Or.inr ⟨ZFSet.mem_insert_iff.mpr (Or.inr h0), h1⟩
    · push Not at hOld
      obtain ⟨i, hi, hiNotS⟩ := hOld
      have hiEq : i = n := (ZFSet.mem_insert_iff.mp (hDomIns ▸ hAll i hi)).resolve_right
        (fun h => hiNotS (hdomS.symm ▸ h))
      exact ⟨n, hiEq ▸ hi, hDiffN⟩

private theorem avoidPrefixTree_density {y : ZFSet.{u}}
    (hyF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) y) (k n : ℕ) :
    k * 2 ^ n ≤ (k + 1) * (cantorLevelSet (avoidPrefixTree y (zfNat.{u} k)) n).card := by
  classical
  let L := cantorLevelSet (avoidPrefixTree y (zfNat.{u} k)) n
  let yBool (a : Fin n) : Bool := decide (ZFSet.pair (zfNat.{u} a.val) (zfNat.{u} 1) ∈ y)
  have hyBoolSpec : ∀ a : Fin n,
      ZFSet.pair (zfNat.{u} a.val) (if yBool a then zfNat.{u} 1 else ∅) ∈ y := by
    intro a
    obtain ⟨b, hab, _⟩ := hyF.2 (zfNat a.val) (zfNat_mem_omega a.val)
    have hb2 := (ZFSet.pair_mem_prod.mp (hyF.1 hab)).2
    rcases eq_zero_or_one_of_mem_two hb2 with rfl | rfl
    · have hNot1 : ZFSet.pair (zfNat.{u} a.val) (zfNat.{u} 1) ∉ y := fun h1 =>
        zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hyF).2 _ _ _ hab h1)
      simp only [yBool, hNot1, decide_false, Bool.false_eq_true, ↓reduceIte]
      exact hab
    · simp only [yBool, hab, decide_true, ↓reduceIte]
  have hSplit : (Finset.univ \ L).card + L.card = 2 ^ n := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ]
    have hLe : L.card ≤ Fintype.card (Fin n → Bool) :=
      (Finset.card_le_card (Finset.subset_univ L)).trans (by simp)
    have hCard : Fintype.card (Fin n → Bool) = 2 ^ n := by simp
    omega
  by_cases hkn : k + 1 ≤ n
  · let Bad : Finset (Fin n → Bool) :=
      Finset.univ.filter fun f => ∀ i : Fin (k + 1),
        f ⟨i.val, lt_of_lt_of_le i.isLt hkn⟩ = yBool ⟨i.val, lt_of_lt_of_le i.isLt hkn⟩
    have hSub : Finset.univ \ L ⊆ Bad := by
      intro f hf
      have hfNotL : f ∉ L := (Finset.mem_sdiff.mp hf).2
      have hBin : rndOfFinBool.{u} f ∈ rndBinSeqs.{u} :=
        mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc f⟩
      have hEqSep : rndOfFinBool.{u} f = ZFSet.sep (fun pr => ∃ i : Fin n,
          pr = ZFSet.pair (zfNat.{u} i.val) (if f i then zfNat.{u} 1 else ∅))
          (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := by
        apply ZFSet.ext; intro pr; rw [ZFSet.mem_sep]; constructor
        · intro hpr
          obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc f).1 hpr)
          obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff f _ _).mp hpr
          refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩, i, rfl⟩
          cases f i <;> [exact zero_mem_two; exact zfNat_mem_iff.mpr (by omega)]
        · rintro ⟨_, i, rfl⟩
          exact (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨i, rfl, rfl⟩
      have hNotIn : rndOfFinBool.{u} f ∉ avoidPrefixTree y (zfNat.{u} k) := fun hIn =>
        hfNotL (Finset.mem_filter.mpr ⟨Finset.mem_univ f, hEqSep ▸ hIn⟩)
      have hNotCond : ¬ ((∀ i ∈ insert (zfNat.{u} k) (zfNat k), i ∈ dom (rndOfFinBool.{u} f)) →
          ∃ i ∈ insert (zfNat.{u} k) (zfNat k), bitsDifferAt (rndOfFinBool.{u} f) y i) :=
        fun h => hNotIn (ZFSet.mem_sep.mpr ⟨hBin, h⟩)
      push Not at hNotCond
      obtain ⟨_, hNoDiff⟩ := hNotCond
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ f, fun i => ?_⟩
      let af : Fin n := ⟨i.val, lt_of_lt_of_le i.isLt hkn⟩
      have hNotD := hNoDiff (zfNat i.val) (zfNat_mem_iff.mpr i.isLt)
      have hfPair : ZFSet.pair (zfNat.{u} af.val) (if f af then zfNat.{u} 1 else ∅) ∈
          rndOfFinBool.{u} f := (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨af, rfl, rfl⟩
      have hyPair := hyBoolSpec af
      cases hfa : f af <;> cases hya : yBool af
      · rfl
      · exfalso; apply hNotD; right; rw [hfa] at hfPair; rw [hya] at hyPair; exact ⟨hfPair, hyPair⟩
      · exfalso; apply hNotD; left; rw [hfa] at hfPair; rw [hya] at hyPair; exact ⟨hfPair, hyPair⟩
      · rfl
    let rest : Finset (Fin n) := Finset.univ.filter fun a : Fin n => k + 1 ≤ a.val
    have hRestCard : rest.card = n - (k + 1) := by
      let blk : Finset (Fin n) := Finset.univ.filter fun a : Fin n => a.val < k + 1
      have hRestEq : rest = Finset.univ \ blk := by
        ext a; simp only [rest, blk, Finset.mem_filter, Finset.mem_sdiff, Finset.mem_univ,
          true_and, not_lt]
      have hBlkCard : blk.card = k + 1 := by
        have hEq : blk = Finset.univ.image (fun i : Fin (k + 1) =>
            (⟨i.val, lt_of_lt_of_le i.isLt hkn⟩ : Fin n)) := by
          ext a; simp only [blk, Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
          exact ⟨fun ha => ⟨⟨a.val, ha⟩, Fin.ext rfl⟩, fun ⟨i, hi⟩ => hi ▸ i.isLt⟩
        rw [hEq, Finset.card_image_of_injective _ (show Function.Injective (fun i : Fin (k + 1) =>
          (⟨i.val, lt_of_lt_of_le i.isLt hkn⟩ : Fin n)) from
          fun i₁ i₂ h => Fin.ext (by
            have hv := congrArg Fin.val h
            exact hv))]
        simp
      rw [hRestEq, Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
        Fintype.card_fin, hBlkCard]
    let proj : (Fin n → Bool) → (rest → Bool) := fun f a => f a.val
    have hProjInj : Set.InjOn proj (Bad : Set (Fin n → Bool)) := by
      intro f₁ hf₁ f₂ hf₂ heq; funext a
      by_cases ha : a.val < k + 1
      · exact ((Finset.mem_filter.mp hf₁).2 ⟨a.val, ha⟩).trans
          ((Finset.mem_filter.mp hf₂).2 ⟨a.val, ha⟩).symm
      · exact congrFun heq ⟨a, Finset.mem_filter.mpr ⟨Finset.mem_univ a, Nat.le_of_not_lt ha⟩⟩
    have hBadCard : Bad.card ≤ 2 ^ (n - (k + 1)) := by
      calc Bad.card = (Bad.image proj).card := (Finset.card_image_of_injOn hProjInj).symm
        _ ≤ (Finset.univ : Finset (rest → Bool)).card := Finset.card_le_card (Finset.subset_univ _)
        _ = 2 ^ rest.card := by simp
        _ = 2 ^ (n - (k + 1)) := by rw [hRestCard]
    have hBound : (k + 1) * (Finset.univ \ L).card ≤ 2 ^ n := by
      calc (k + 1) * (Finset.univ \ L).card
          ≤ 2 ^ (k + 1) * 2 ^ (n - (k + 1)) :=
            Nat.mul_le_mul (succ_le_two_pow_succ k) ((Finset.card_le_card hSub).trans hBadCard)
        _ = 2 ^ ((k + 1) + (n - (k + 1))) := (pow_add 2 _ _).symm
        _ = 2 ^ n := by congr 1; omega
    nlinarith
  · have hAllIn : (Finset.univ \ L).card = 0 := by
      rw [Finset.card_eq_zero, Finset.sdiff_eq_empty_iff_subset]
      intro f _
      have hBin : rndOfFinBool.{u} f ∈ rndBinSeqs.{u} :=
        mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc f⟩
      have hEqSep : rndOfFinBool.{u} f = ZFSet.sep (fun pr => ∃ i : Fin n,
          pr = ZFSet.pair (zfNat.{u} i.val) (if f i then zfNat.{u} 1 else ∅))
          (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := by
        apply ZFSet.ext; intro pr; rw [ZFSet.mem_sep]; constructor
        · intro hpr
          obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc f).1 hpr)
          obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff f _ _).mp hpr
          refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩, i, rfl⟩
          cases f i <;> [exact zero_mem_two; exact zfNat_mem_iff.mpr (by omega)]
        · rintro ⟨_, i, rfl⟩
          exact (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨i, rfl, rfl⟩
      refine Finset.mem_filter.mpr
        ⟨Finset.mem_univ f, hEqSep ▸ ZFSet.mem_sep.mpr ⟨hBin, fun h => ?_⟩⟩
      have hkDom : zfNat.{u} k ∈ dom (rndOfFinBool.{u} f) := h (zfNat k) (ZFSet.mem_insert _ _)
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc f)] at hkDom
      have := zfNat_mem_iff.mp hkDom; omega
    nlinarith

theorem exists_avoidPrefixCode {y : ZFSet.{u}} (hy : y ∈ cantorRealsIn M) :
    ∃ c ∈ M, IsNullCodeIn M c ∧ InNullCode y c := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  have h1M : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  obtain ⟨hyM, hyF⟩ := mem_cantorRealsIn.mp hy
  let c := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ T ∈ PowB,
      pr = ZFSet.pair k T ∧ T = avoidPrefixTree y k) (ZFSet.prod ZFSet.omega.{u} PowB)
  have hcM : c ∈ M := by
    -- Env: `0=pr, 1=ω, 2=PowB, 3=1, 4=∅, 5=y, 6=B`
    -- After bex 1 (k), bex 3 (T), bex 3 (k1):
    -- `0=k1, 1=T, 2=k, 3=pr, 4=ω, 5=PowB, 6=1, 7=∅, 8=y, 9=B`
    -- Core on `s` (after ball 1/9):
    -- `0=s, 1=k1, 2=T, 3=k, 4=pr, 5=ω, 6=PowB, 7=1, 8=∅, 9=y, 10=B`
    have hCore : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ i ∈ ρ 1, i ∈ dom (ρ 0)) →
          ∃ i ∈ ρ 1, (ZFSet.pair i (ρ 7) ∈ ρ 0 ∧ ZFSet.pair i (ρ 8) ∈ ρ 9) ∨
            (ZFSet.pair i (ρ 8) ∈ ρ 0 ∧ ZFSet.pair i (ρ 7) ∈ ρ 9)) :=
      (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).imp
        (PureDelta0.bex 1 (((PureDelta0.pair_mem 0 8 1).and (PureDelta0.pair_mem 0 9 10)).or
          ((PureDelta0.pair_mem 0 9 1).and (PureDelta0.pair_mem 0 8 10))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ k ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair k T ∧
          ∃ k1 ∈ ρ 1, k1 = insert k k ∧
            (∀ s ∈ T, (∀ i ∈ k1, i ∈ dom s) →
              ∃ i ∈ k1, (ZFSet.pair i (ρ 3) ∈ s ∧ ZFSet.pair i (ρ 4) ∈ ρ 5) ∨
                (ZFSet.pair i (ρ 4) ∈ s ∧ ZFSet.pair i (ρ 3) ∈ ρ 5)) ∧
            (∀ s ∈ ρ 6, ((∀ i ∈ k1, i ∈ dom s) →
              ∃ i ∈ k1, (ZFSet.pair i (ρ 3) ∈ s ∧ ZFSet.pair i (ρ 4) ∈ ρ 5) ∨
                (ZFSet.pair i (ρ 4) ∈ s ∧ ZFSet.pair i (ρ 3) ∈ ρ 5)) → s ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 ((PureDelta0.isSucc 2 0).and
          ((PureDelta0.ball 1 hCore).and
           (PureDelta0.ball 9 (hCore.imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, PowB, zfNat.{u} 1, ∅, y, rndBinSeqs.{u}]
      (by simp [hW, hPowB, h1M, h0M, hyM, hB])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hW hPowB)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun k => and_congr_right fun hkW =>
      exists_congr fun T => and_congr_right fun hTP => and_congr_right fun _ => ?_
    have hTSub := ((TransitiveModel.mem_powersetIn hB).mp hTP).2
    constructor
    · rintro ⟨k1, _, rfl, h1, h2⟩
      exact ZFSet.ext fun s =>
        ⟨fun hs => ZFSet.mem_sep.mpr ⟨hTSub hs, h1 s hs⟩,
         fun hs => h2 s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2⟩
    · rintro rfl
      exact ⟨insert k k, ZFSet.omega_succ hkW, rfl,
        fun s hs => (ZFSet.mem_sep.mp hs).2, fun s hsB h => ZFSet.mem_sep.mpr ⟨hsB, h⟩⟩
  have hcF : ZFSet.IsFunc ZFSet.omega.{u} PowB c := by
    refine ⟨ZFSet.sep_subset, fun k hkW => ?_⟩
    have hTP : avoidPrefixTree y k ∈ PowB :=
      (TransitiveModel.mem_powersetIn hB).mpr ⟨avoidPrefixTree_mem hyM hkW, ZFSet.sep_subset⟩
    refine ⟨avoidPrefixTree y k, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hkW, hTP⟩,
      k, hkW, _, hTP, rfl, rfl⟩, fun T' hT' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, hTEq⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hTEq
  have hcApp : ∀ k : ℕ, apply c (zfNat.{u} k) = avoidPrefixTree y (zfNat.{u} k) := fun k => by
    have hTP : avoidPrefixTree y (zfNat.{u} k) ∈ PowB :=
      (TransitiveModel.mem_powersetIn hB).mpr
        ⟨avoidPrefixTree_mem hyM (zfNat_mem_omega k), ZFSet.sep_subset⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hcF) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hTP⟩, zfNat k, zfNat_mem_omega k, _, hTP,
        rfl, rfl⟩)
  refine ⟨c, hcM, ⟨(TransitiveModel.mem_funsIn hW hPowB).mpr ⟨hcM, hcF⟩, fun k => by
    rw [hcApp k]
    exact ⟨avoidPrefixTree_isPrunedTree hyF,
      fun n => avoidPrefixTree_density hyF k n⟩⟩, fun k hyIn => ?_⟩
  rw [hcApp k] at hyIn
  have hResIn := hyIn _ (restrict_mem_rndBinSeqs_of_cantor hyF (k + 1))
    (fun _ h => (mem_restrict.mp h).1)
  have hDomRes : ∀ i ∈ zfNat.{u} (k + 1), i ∈ dom (restrict y (zfNat.{u} (k + 1))) := fun i hi => by
    obtain ⟨b, hib, _⟩ := hyF.2 i (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hi)
    exact mem_dom.mpr ⟨b, mem_restrict.mpr ⟨hib, i, hi, b, rfl⟩⟩
  obtain ⟨i, _, hDiff⟩ := (ZFSet.mem_sep.mp hResIn).2 hDomRes
  rcases hDiff with ⟨h1r, h0y⟩ | ⟨h0r, h1y⟩
  · exact zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hyF).2 i ∅ (zfNat 1) h0y (mem_restrict.mp
    h1r).1)
  · exact zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc hyF).2 i ∅ (zfNat 1) (mem_restrict.mp
    h0r).1 h1y)

/-- In `M` the product of `k` and level `n` of `2^{<ω}` injects into the product of `k + 1` and
level `n` of `T` iff `k * 2 ^ n ≤ (k + 1) * |cantorLevelSet T n|`. -/
private theorem hasRatioInj_iff {T : ZFSet.{u}} (hTM : T ∈ M) (k n : ℕ) :
    HasInjectionIn M (ZFSet.prod (zfNat.{u} k) (rndLevel (zfNat.{u} n)))
      (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) ↔
    k * 2 ^ n ≤ (k + 1) * (cantorLevelSet T n).card := by
  classical
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hkM := TransitiveModel.trans hW (zfNat_mem_omega k)
  have hk1M := TransitiveModel.trans hW (zfNat_mem_omega (k + 1))
  have hLnM := rndLevel_mem (M := M) (zfNat_mem_omega n)
  have hTLnM := TransitiveModel.inter_mem hTM hLnM
  have hEqSep : ∀ f : Fin n → Bool, rndOfFinBool.{u} f = ZFSet.sep (fun pr => ∃ i : Fin n,
      pr = ZFSet.pair (zfNat.{u} i.val) (if f i then zfNat.{u} 1 else ∅))
      (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := fun f => by
    apply ZFSet.ext; intro pr; rw [ZFSet.mem_sep]; constructor
    · intro hpr
      obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc f).1 hpr)
      obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff f _ _).mp hpr
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩, i, rfl⟩
      cases f i <;> [exact zero_mem_two; exact zfNat_mem_iff.mpr (by omega)]
    · rintro ⟨_, i, rfl⟩
      exact (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨i, rfl, rfl⟩
  let eA : Fin (k * 2 ^ n) ≃ Fin k × (Fin n → Bool) :=
    (finCongr (by simp [Fintype.card_pi, Fintype.card_bool])).trans
      (Fintype.equivFin (Fin k × (Fin n → Bool))).symm
  let eB : Fin ((k + 1) * (cantorLevelSet T n).card) ≃
      Fin (k + 1) × { f : Fin n → Bool // f ∈ cantorLevelSet T n } :=
    (finCongr (by simp)).trans
      (Fintype.equivFin (Fin (k + 1) × { f : Fin n → Bool // f ∈ cantorLevelSet T n })).symm
  refine rnd_hasInjectionIn_of_fin_card (TransitiveModel.prod_mem hkM hLnM)
    (TransitiveModel.prod_mem hk1M hTLnM)
    (fun i => ZFSet.pair (zfNat.{u} (eA i).1.val) (rndOfFinBool.{u} (eA i).2))
    (fun i₁ i₂ h => eA.injective (Prod.ext (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp h).1))
      (rndOfFinBool_injective (ZFSet.pair_inj.mp h).2)))
    (fun x => ⟨fun hx => by
      obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨av, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha)
      obtain ⟨f, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp hs)
      exact ⟨eA.symm (⟨av, zfNat_mem_iff.mp ha⟩, f), by simp⟩,
     fun ⟨i, hi⟩ => hi ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eA i).1.isLt,
       (mem_rndLevel (zfNat_mem_omega n)).mpr (rndOfFinBool_isFunc _)⟩⟩)
    (fun j => ZFSet.pair (zfNat.{u} (eB j).1.val) (rndOfFinBool.{u} (eB j).2.val))
    (fun j₁ j₂ h => eB.injective (Prod.ext (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp h).1))
      (Subtype.ext (rndOfFinBool_injective (ZFSet.pair_inj.mp h).2))))
    (fun y => ⟨fun hy => by
      obtain ⟨b, hb, t, ht, rfl⟩ := ZFSet.mem_prod.mp hy
      obtain ⟨bv, rfl⟩ :=
        mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hb)
      obtain ⟨htT, htL⟩ := ZFSet.mem_inter.mp ht
      obtain ⟨f, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp htL)
      have hfL : f ∈ cantorLevelSet T n :=
        Finset.mem_filter.mpr ⟨Finset.mem_univ f, (hEqSep f) ▸ htT⟩
      exact ⟨eB.symm (⟨bv, zfNat_mem_iff.mp hb⟩, ⟨f, hfL⟩), by simp⟩,
     fun ⟨j, hj⟩ => hj ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eB j).1.isLt,
       ZFSet.mem_inter.mpr ⟨(hEqSep _).symm ▸ (Finset.mem_filter.mp (eB j).2.property).2,
         (mem_rndLevel (zfNat_mem_omega n)).mpr (rndOfFinBool_isFunc _)⟩⟩⟩)

/-- `PureDelta0` predicate for `HasInjectionIn M (k × rndLevel n) ((k+1) × (T ∩ rndLevel n))`.
Env: `0=T, 1=k, 2=n, 3=ω, 4=B, 5=WSet, 6=FSet`. -/
private theorem pureDelta0_hasRatioInj :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ f ∈ ρ 6,
        (∀ pr ∈ f, ∃ p ∈ ρ 5, ∃ q ∈ ρ 5, pr = ZFSet.pair p q ∧
          (∃ a ∈ ρ 1, ∃ s ∈ ρ 4, p = ZFSet.pair a s ∧ dom s = ρ 2) ∧
          (∃ b ∈ ρ 3, ∃ t ∈ ρ 0, q = ZFSet.pair b t ∧ (b ∈ ρ 1 ∨ b = ρ 1) ∧ dom t = ρ 2)) ∧
        (∀ p ∈ ρ 5, (∃ a ∈ ρ 1, ∃ s ∈ ρ 4, p = ZFSet.pair a s ∧ dom s = ρ 2) →
          ∃ q ∈ ρ 5, ZFSet.pair p q ∈ f) ∧
        (∀ p ∈ ρ 5, ∀ q₁ ∈ ρ 5, ∀ q₂ ∈ ρ 5,
          ZFSet.pair p q₁ ∈ f → ZFSet.pair p q₂ ∈ f → q₁ = q₂) ∧
        (∀ p₁ ∈ ρ 5, ∀ p₂ ∈ ρ 5, ∀ q ∈ ρ 5,
          ZFSet.pair p₁ q ∈ f → ZFSet.pair p₂ q ∈ f → p₁ = p₂)) := by
  -- Inside `bex 6 (f)`: `0=f, 1=T, 2=k, 3=n, 4=ω, 5=B, 6=WSet, 7=FSet`
  -- `hInA pIdx`: `∃ a ∈ σ (k), ∃ s ∈ σ (B), σ pIdx = pair a s ∧ dom s = σ n`
  have hInA (p k n B : ℕ) : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ a ∈ σ k, ∃ s ∈ σ B, σ p = ZFSet.pair a s ∧ dom s = σ n) :=
    PureDelta0.bex k (PureDelta0.bex (B + 1)
      ((PureDelta0.isPair 1 0 (p + 2)).and (rnd_pureDelta0_domEq 0 (n + 2))))
  have hInB (q T k n ω : ℕ) : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∃ b ∈ σ ω, ∃ t ∈ σ T, σ q = ZFSet.pair b t ∧ (b ∈ σ k ∨ b = σ k) ∧ dom t = σ n) :=
    PureDelta0.bex ω (PureDelta0.bex (T + 1)
      ((PureDelta0.isPair 1 0 (q + 2)).and
        (((PureDelta0.mem 1 (k + 2)).or (PureDelta0.eq 1 (k + 2))).and
          (rnd_pureDelta0_domEq 0 (n + 2)))))
  have hC1 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ pr ∈ σ 0, ∃ p ∈ σ 6, ∃ q ∈ σ 6, pr = ZFSet.pair p q ∧
        (∃ a ∈ σ 2, ∃ s ∈ σ 5, p = ZFSet.pair a s ∧ dom s = σ 3) ∧
        (∃ b ∈ σ 4, ∃ t ∈ σ 1, q = ZFSet.pair b t ∧ (b ∈ σ 2 ∨ b = σ 2) ∧ dom t = σ 3)) :=
    PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 2).and
      ((hInA 1 5 6 8).and (hInB 0 4 5 6 7)))))
  have hC2 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ p ∈ σ 6, (∃ a ∈ σ 2, ∃ s ∈ σ 5, p = ZFSet.pair a s ∧ dom s = σ 3) →
        ∃ q ∈ σ 6, ZFSet.pair p q ∈ σ 0) :=
    PureDelta0.ball 6 ((hInA 0 3 4 6).imp (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 2)))
  have hC3 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ p ∈ σ 6, ∀ q₁ ∈ σ 6, ∀ q₂ ∈ σ 6,
        ZFSet.pair p q₁ ∈ σ 0 → ZFSet.pair p q₂ ∈ σ 0 → q₁ = q₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0)))))
  have hC4 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ p₁ ∈ σ 6, ∀ p₂ ∈ σ 6, ∀ q ∈ σ 6,
        ZFSet.pair p₁ q ∈ σ 0 → ZFSet.pair p₂ q ∈ σ 0 → p₁ = p₂) :=
    PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 8
      ((PureDelta0.pair_mem 2 0 3).imp ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))
  exact PureDelta0.bex 6 (hC1.and (hC2.and (hC3.and hC4)))

private theorem hasRatioInj_iff_delta0 {T : ZFSet.{u}} (hTSub : T ⊆ rndBinSeqs.{u})
    (k n : ℕ) :
    HasInjectionIn M (ZFSet.prod (zfNat.{u} k) (rndLevel (zfNat.{u} n)))
      (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) ↔
    ∃ f ∈ TransitiveModel.powersetIn M
        (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
          (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})),
      (∀ pr ∈ f, ∃ p ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∃ q ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, pr = ZFSet.pair p q ∧
        (∃ a ∈ zfNat.{u} k, ∃ s ∈ rndBinSeqs.{u}, p = ZFSet.pair a s ∧ dom s = zfNat.{u} n) ∧
        (∃ b ∈ ZFSet.omega.{u}, ∃ t ∈ T, q = ZFSet.pair b t ∧
          (b ∈ zfNat.{u} k ∨ b = zfNat.{u} k) ∧ dom t = zfNat.{u} n)) ∧
      (∀ p ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        (∃ a ∈ zfNat.{u} k, ∃ s ∈ rndBinSeqs.{u}, p = ZFSet.pair a s ∧ dom s = zfNat.{u} n) →
        ∃ q ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ZFSet.pair p q ∈ f) ∧
      (∀ p ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∀ q₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∀ q₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ZFSet.pair p q₁ ∈ f → ZFSet.pair p q₂ ∈ f → q₁ = q₂) ∧
      (∀ p₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∀ p₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ∀ q ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
        ZFSet.pair p₁ q ∈ f → ZFSet.pair p₂ q ∈ f → p₁ = p₂) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hProdM : ZFSet.prod WSet WSet ∈ M := TransitiveModel.prod_mem hWSetM hWSetM
  constructor
  · rintro ⟨f, hfM, hfInj⟩
    have hfSub : f ⊆ ZFSet.prod WSet WSet := fun pr hpr => by
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨b, hb, t, ht, rfl⟩ := ZFSet.mem_prod.mp hq
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha,
          (ZFSet.mem_sep.mp hs).1⟩,
         ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hb,
          hTSub (ZFSet.mem_inter.mp ht).1⟩⟩
    refine ⟨f, (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hfM, hfSub⟩, ?_, ?_, ?_, ?_⟩
    · intro pr hpr
      obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨b, hb, t, ht, rfl⟩ := ZFSet.mem_prod.mp hq
      have hW1 := (ZFSet.pair_mem_prod.mp (hfSub hpr)).1
      have hW2 := (ZFSet.pair_mem_prod.mp (hfSub hpr)).2
      exact ⟨_, hW1, _, hW2, rfl,
        ⟨a, ha, s, (ZFSet.mem_sep.mp hs).1, rfl, (ZFSet.mem_sep.mp hs).2⟩,
        ⟨b, isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hb, t,
          (ZFSet.mem_inter.mp ht).1, rfl, (ZFSet.mem_insert_iff.mp hb).symm,
          (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).2).2⟩⟩
    · intro p _ hEx
      obtain ⟨a, ha, s, hsB, rfl, hDom⟩ := hEx
      obtain ⟨q, hpq, _⟩ :=
        hfInj.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hsB, hDom⟩⟩)
      exact ⟨q, (ZFSet.pair_mem_prod.mp (hfSub hpq)).2, hpq⟩
    · intro p _ q₁ _ q₂ _ h1 h2
      exact (isFunction_of_isFunc hfInj.1).2 p q₁ q₂ h1 h2
    · intro p₁ _ p₂ _ q _ h1 h2
      have hP1 := ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)
      have hP2 := ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)
      exact hfInj.2 p₁ hP1.1 p₂ hP2.1 q hP1.2 h1 h2
  · rintro ⟨f, hfPow, hC1, hC2, hC3, hC4⟩
    obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn hProdM).mp hfPow
    refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun p hp => ?_⟩, fun p₁ _ p₂ _ q _ h1 h2 => ?_⟩
    · obtain ⟨p, _, q, _, hpq, ⟨a, ha, s, hsB, hpEq, hDomS⟩, ⟨b, _, t, htT, hqEq, hbk, hDomT⟩⟩ :=
        hC1 pr hpr
      subst hpq; subst hpEq; subst hqEq
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hbk.symm,
          ZFSet.mem_inter.mpr ⟨htT, ZFSet.mem_sep.mpr ⟨hTSub htT, hDomT⟩⟩⟩⟩
    · obtain ⟨a, ha, s, hsL, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hsL
      have hpW : ZFSet.pair a s ∈ WSet :=
        ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha, hsB⟩
      obtain ⟨q, hqW, hpq⟩ := hC2 _ hpW ⟨a, ha, s, hsB, rfl, hDomS⟩
      refine ⟨q, hpq, fun q' hq' => ?_⟩
      obtain ⟨_, _, q'', hq''W, hEq, _⟩ := hC1 _ hq'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact hC3 _ hpW q' hq''W q hqW hq' hpq
    · obtain ⟨p₁', hp₁'W, q', hq'W, hEq1, _⟩ := hC1 _ h1
      obtain ⟨p₂', hp₂'W, _, _, hEq2, _⟩ := hC1 _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq2
      exact hC4 p₁ hp₁'W p₂ hp₂'W q hq'W h1 h2

/-- The set `nullCodesIn M` of all `G_δ` null codes belonging to `M`. -/
def nullCodesIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun c => IsNullCodeIn M c)
    (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}))

theorem nullCodesIn_mem : nullCodesIn M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let PowB := TransitiveModel.powersetIn M rndBinSeqs.{u}
  have hPowB : PowB ∈ M := TransitiveModel.powersetIn_mem hB
  let WSet := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod WSet WSet)
  have hWSetM : WSet ∈ M := TransitiveModel.prod_mem hW hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hWSetM hWSetM)
  -- Env: `0=c, 1=ω, 2=PowB, 3=B, 4=WSet, 5=FSet`
  -- After ball 1 (k), ball 3 (T): `0=T, 1=k, 2=c, 3=ω, 4=PowB, 5=B, 6=WSet, 7=FSet`
  -- After ball 3 (n): `0=n, 1=T, 2=k, 3=c, 4=ω, 5=PowB, 6=B, 7=WSet, 8=FSet`
  let shPr : ℕ → ℕ := fun i => match i with | 0 => 0 | _ => 3
  let shRt : ℕ → ℕ := fun i =>
    match i with | 0 => 1 | 1 => 2 | 2 => 0 | 3 => 4 | 4 => 6 | 5 => 7 | _ => 8
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ k ∈ ρ 1, ∀ T ∈ ρ 2, ZFSet.pair k T ∈ ρ 0 →
        (∅ ∈ T ∧
          (∀ s ∈ T, ∀ m ∈ ρ 1, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
          (∀ s ∈ T, ∀ n ∈ ρ 1, dom s = n →
            ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
              n ∈ dom t ∧ s ⊆ t)) ∧
        ∀ n ∈ ρ 1,
          ∃ f ∈ ρ 5,
            (∀ pr ∈ f, ∃ p ∈ ρ 4, ∃ q ∈ ρ 4, pr = ZFSet.pair p q ∧
              (∃ a ∈ k, ∃ s ∈ ρ 3, p = ZFSet.pair a s ∧ dom s = n) ∧
              (∃ b ∈ ρ 1, ∃ t ∈ T, q = ZFSet.pair b t ∧ (b ∈ k ∨ b = k) ∧ dom t = n)) ∧
            (∀ p ∈ ρ 4, (∃ a ∈ k, ∃ s ∈ ρ 3, p = ZFSet.pair a s ∧ dom s = n) →
              ∃ q ∈ ρ 4, ZFSet.pair p q ∈ f) ∧
            (∀ p ∈ ρ 4, ∀ q₁ ∈ ρ 4, ∀ q₂ ∈ ρ 4,
              ZFSet.pair p q₁ ∈ f → ZFSet.pair p q₂ ∈ f → q₁ = q₂) ∧
            (∀ p₁ ∈ ρ 4, ∀ p₂ ∈ ρ 4, ∀ q ∈ ρ 4,
              ZFSet.pair p₁ q ∈ f → ZFSet.pair p₂ q ∈ f → p₁ = p₂)) :=
    PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 2).imp
      ((rnd_pureDelta0_isPrunedTree.reindex shPr).and
       (PureDelta0.ball 3 (pureDelta0_hasRatioInj.reindex shRt)))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, PowB, rndBinSeqs.{u}, WSet, FSet]
    (by simp [hW, hPowB, hB, hWSetM, hFSetM])
  have hSepM := TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.funsIn_mem hW hPowB)
  have hEq : nullCodesIn M = ZFSet.sep (fun c =>
      ∀ k ∈ ZFSet.omega.{u}, ∀ T ∈ PowB, ZFSet.pair k T ∈ c →
        (∅ ∈ T ∧
          (∀ s ∈ T, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) → ∃ r ∈ T, dom r = m ∧ r ⊆ s) ∧
          (∀ s ∈ T, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
            ∃ t ∈ T, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
              n ∈ dom t ∧ s ⊆ t)) ∧
        ∀ n ∈ ZFSet.omega.{u},
          ∃ f ∈ FSet,
            (∀ pr ∈ f, ∃ p ∈ WSet, ∃ q ∈ WSet, pr = ZFSet.pair p q ∧
              (∃ a ∈ k, ∃ s ∈ rndBinSeqs.{u}, p = ZFSet.pair a s ∧ dom s = n) ∧
              (∃ b ∈ ZFSet.omega.{u}, ∃ t ∈ T, q = ZFSet.pair b t ∧
                (b ∈ k ∨ b = k) ∧ dom t = n)) ∧
            (∀ p ∈ WSet, (∃ a ∈ k, ∃ s ∈ rndBinSeqs.{u}, p = ZFSet.pair a s ∧ dom s = n) →
              ∃ q ∈ WSet, ZFSet.pair p q ∈ f) ∧
            (∀ p ∈ WSet, ∀ q₁ ∈ WSet, ∀ q₂ ∈ WSet,
              ZFSet.pair p q₁ ∈ f → ZFSet.pair p q₂ ∈ f → q₁ = q₂) ∧
            (∀ p₁ ∈ WSet, ∀ p₂ ∈ WSet, ∀ q ∈ WSet,
              ZFSet.pair p₁ q ∈ f → ZFSet.pair p₂ q ∈ f → p₁ = p₂))
      (TransitiveModel.funsIn M ZFSet.omega.{u} PowB) := by
    ext c; rw [nullCodesIn, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hcFuns => ?_
    have hcFunc := ((TransitiveModel.mem_funsIn hW hPowB).mp hcFuns).2
    constructor
    · rintro ⟨_, hNull⟩ kW hkW T hTP hpair
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
      have hTeq : T = apply c (zfNat.{u} k) :=
        (apply_eq_of_mem (isFunction_of_isFunc hcFunc) hpair).symm
      subst hTeq
      obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTP
      exact ⟨(rnd_isPrunedTree_iff_delta0 hTSub).mp (hNull k).1, fun nW hnW => by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
        exact (hasRatioInj_iff_delta0 hTSub k n).mp
          ((hasRatioInj_iff hTM k n).mpr ((hNull k).2 n))⟩
    · intro h
      refine ⟨hcFuns, fun k => ?_⟩
      have hpair := pair_apply_mem (isFunction_of_isFunc hcFunc)
        ((dom_eq_of_isFunc hcFunc).symm ▸ zfNat_mem_omega k)
      have hTP := (ZFSet.pair_mem_prod.mp (hcFunc.1 hpair)).2
      obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTP
      obtain ⟨hPrD, hRatD⟩ := h (zfNat k) (zfNat_mem_omega k) _ hTP hpair
      exact ⟨(rnd_isPrunedTree_iff_delta0 hTSub).mpr hPrD, fun n =>
        (hasRatioInj_iff hTM k n).mp
          ((hasRatioInj_iff_delta0 hTSub k n).mpr (hRatD (zfNat n) (zfNat_mem_omega n)))⟩
  rw [hEq]
  exact hSepM

end

end TopologyByExample.Forcing
