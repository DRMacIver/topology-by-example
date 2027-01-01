/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.CantorSpace.Rothberger
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Codes of null sets

Every point of Cantor space lies in a null set with a code in the model. The set of codes belongs to
the model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
Codex (OpenAI's AI model) simplified the definability and selection proofs
under the direction of Vinicius de Oliveira Rodrigues.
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
  have hk := TransitiveModel.trans (M := M) TransitiveModel.omega_mem hkW
  unfold avoidPrefixTree bitsDifferAt
  exact TransitiveModel.sep_mem_of_definable (by zfdef) rndBinSeqs_mem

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
  rw [cantorLevelSet_eq_rndLevelSet]
  let L := rndLevelSet (avoidPrefixTree y (zfNat.{u} k)) n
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
      have hBin := rndOfFinBool_mem_binSeqs.{u} f
      have hNotIn : rndOfFinBool.{u} f ∉ avoidPrefixTree y (zfNat.{u} k) :=
        fun hIn ↦ hfNotL (mem_rndLevelSet.mpr hIn)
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
      refine mem_rndLevelSet.mpr (ZFSet.mem_sep.mpr ⟨rndOfFinBool_mem_binSeqs f, fun h ↦ ?_⟩)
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
  obtain ⟨hyM, hyF⟩ := mem_cantorRealsIn.mp hy
  have hd : Definable2 M fun k T ↦ T = avoidPrefixTree y k := by
    unfold avoidPrefixTree bitsDifferAt
    zfdef
  obtain ⟨c, hcM, hcF, h⟩ := exists_selector_of_definable hW hPowB hd fun k hk ↦
    ⟨_, (TransitiveModel.mem_powersetIn hB).mpr ⟨avoidPrefixTree_mem hyM hk, ZFSet.sep_subset⟩, rfl⟩
  have hcApp (k : ℕ) : apply c (zfNat k) = avoidPrefixTree y (zfNat k) :=
    h _ (zfNat_mem_omega k)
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
  rw [cantorLevelSet_eq_rndLevelSet]
  let eA : Fin (k * 2 ^ n) ≃ Fin k × (Fin n → Bool) :=
    (finCongr (by simp [Fintype.card_pi, Fintype.card_bool])).trans
      (Fintype.equivFin (Fin k × (Fin n → Bool))).symm
  let eB : Fin ((k + 1) * (rndLevelSet T n).card) ≃
      Fin (k + 1) × { f : Fin n → Bool // f ∈ rndLevelSet T n } :=
    (finCongr (by simp)).trans
      (Fintype.equivFin (Fin (k + 1) × { f : Fin n → Bool // f ∈ rndLevelSet T n })).symm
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
      have hfL : f ∈ rndLevelSet T n := mem_rndLevelSet.mpr htT
      exact ⟨eB.symm (⟨bv, zfNat_mem_iff.mp hb⟩, ⟨f, hfL⟩), by simp⟩,
     fun ⟨j, hj⟩ => hj ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (eB j).1.isLt,
       ZFSet.mem_inter.mpr ⟨mem_rndLevelSet.mp (eB j).2.property,
         rndOfFinBool_mem_rndLevel _⟩⟩⟩)

/-- The density bounds in the definition of a null code are expressible by injections
between finite sets of nodes in the model. -/
theorem definable_isNullCodeIn : Definable1 M (IsNullCodeIn M) := by
  have hB := rndBinSeqs_mem (M := M)
  have hd : Definable1 M fun c ↦
      c ∈ TransitiveModel.funsIn M ZFSet.omega (TransitiveModel.powersetIn M rndBinSeqs) ∧
      ∀ k ∈ ZFSet.omega, rndIsPrunedTree (apply c k) ∧ ∀ n ∈ ZFSet.omega,
        HasInjectionIn M (ZFSet.prod k (rndLevel n))
          (ZFSet.prod (insert k k) (apply c k ∩ rndLevel n)) := by
    unfold rndLevel
    zfdef [definable_rndIsPrunedTree (M := M), definable_hasInjectionIn (V := M)]
  refine hd.of_iff fun ρ hρ ↦ ?_
  unfold IsNullCodeIn
  simp only [forall_mem_omega]
  refine and_congr_right fun _ ↦ forall_congr' fun k ↦
    and_congr_right fun _ ↦ forall_congr' fun n ↦ ?_
  exact hasRatioInj_iff (apply_mem (hρ 0) (TransitiveModel.zfNat_mem k)) k n

/-- The set `nullCodesIn M` of all `G_δ` null codes belonging to `M`. -/
def nullCodesIn (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun c => IsNullCodeIn M c)
    (TransitiveModel.funsIn M ZFSet.omega.{u} (TransitiveModel.powersetIn M rndBinSeqs.{u}))

theorem nullCodesIn_mem : nullCodesIn M ∈ M :=
  TransitiveModel.sep_mem_of_definable definable_isNullCodeIn
    (TransitiveModel.funsIn_mem TransitiveModel.omega_mem (TransitiveModel.powersetIn_mem
      rndBinSeqs_mem))

end

end TopologyByExample.Forcing
