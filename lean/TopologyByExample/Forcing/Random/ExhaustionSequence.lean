/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Random.CantorReals
public import TopologyByExample.Forcing.Random.Complement
public import TopologyByExample.Forcing.Random.Cylinders
public import TopologyByExample.Forcing.Random.FiniteExhaustion
public import TopologyByExample.Forcing.Random.MeasureAlgebra
public import TopologyByExample.Forcing.Random.Predense
public import TopologyByExample.Forcing.Random.SouslinTrees
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp

/-!
# Sequences of finite antichains

Let a name for a sequence of sets of binary sequences have its support in a fixed set, and fix an
index `k`. The model contains a sequence of finite antichains on this support such that the `n`-th
one decides the name at `k` and all binary sequences of length `n`, and its trees cover measure at
least `1 - 1 / (8 * m₀ * 2^n)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section NullCodeAvoidance

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Predicate inside `M` characterizing a valid level-`n` finite antichain `F` on `e_I` deciding
`apply Φ (k, s)` for all `s ∈ rndLevel n` whose union tree satisfies the complement-density bound
for `1 - 1 / (8 * m₀ * 2^n)`. -/
private def rndExhaustGoodF (M : Set ZFSet.{u}) [TransitiveModel M]
    (κ : ZFSet.{u}) (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (e_I Φ : ZFSet.{u}) (k m₀ : ℕ) (n F : ZFSet.{u}) : Prop :=
  let poset := randomPoset M κ hκM hωκ
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let FacB := ZFSet.prod (zfNat.{u} (8 * m₀)) rndBinSeqs.{u}
  let EnumSet := TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} poset.P)
  (∀ p₁ ∈ F, ∀ p₂ ∈ F, p₁ ≠ p₂ → ¬ poset.Compat p₁ p₂) ∧
  (∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ EnumSet,
    (∀ p ∈ F, ∃ i ∈ j, ZFSet.pair i p ∈ b) ∧
    (∀ i ∈ j, ∀ p₁ ∈ F, ∀ p₂ ∈ F, ZFSet.pair i p₁ ∈ b → ZFSet.pair i p₂ ∈ b → p₁ = p₂)) ∧
  (∀ p ∈ F, ∃ R ∈ TSet, p = ZFSet.pair e_I R ∧
    ∀ s ∈ rndBinSeqs.{u}, dom s = n →
      (∃ A ∈ ran Φ, ∃ ks ∈ Dom, ks = ZFSet.pair (zfNat.{u} k) s ∧ ZFSet.pair ks A ∈ Φ ∧
        ∃ u ∈ A, poset.Le p u) ∨
      (∀ A ∈ ran Φ, ∀ ks ∈ Dom, ks = ZFSet.pair (zfNat.{u} k) s → ZFSet.pair ks A ∈ Φ →
        ∀ u ∈ A, ¬ poset.Compat p u)) ∧
  ∃ U ∈ TSet, (∀ s ∈ U, ∃ p ∈ F, ∃ R ∈ TSet, p = ZFSet.pair e_I R ∧ s ∈ R) ∧
    (∀ p ∈ F, ∀ R ∈ TSet, p = ZFSet.pair e_I R → ∀ s ∈ R, s ∈ U) ∧
    ∃ Fac ∈ TransitiveModel.powersetIn M FacB,
      (∀ z ∈ Fac, ∃ a ∈ zfNat.{u} (8 * m₀), ∃ s ∈ rndBinSeqs.{u},
        z = ZFSet.pair a s ∧ dom s = n) ∧
      (∀ a ∈ zfNat.{u} (8 * m₀), ∀ s ∈ rndBinSeqs.{u}, dom s = n → ZFSet.pair a s ∈ Fac) ∧
      ∀ L ∈ ZFSet.omega.{u}, rndComplInj M FacB Fac L U

/-- Existence of a finite antichain `F ∈ 𝒫^M(poset.P)` satisfying `rndExhaustGoodF` at level `n :
ℕ`. -/
private theorem rnd_exhaust_goodF_exists {κ e_I Φ : ZFSet.{u}} {k m₀ : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hm₀Pos : 0 < m₀)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Φ x,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) (n : ℕ) :
    let poset := randomPoset M κ hκM hωκ
    ∃ F ∈ TransitiveModel.powersetIn M poset.P,
      rndExhaustGoodF M κ hκM hωκ e_I Φ k m₀ (zfNat.{u} n) F := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
  have h8mM : zfNat.{u} (8 * m₀) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (8 * m₀))
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let FacB := ZFSet.prod (zfNat.{u} (8 * m₀)) rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hFacBM : FacB ∈ M := TransitiveModel.prod_mem h8mM hB
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Sn := ZFSet.sep (fun p => ∃ R ∈ TSet, p = ZFSet.pair e_I R ∧
    ∀ s ∈ rndBinSeqs.{u}, dom s = zfNat.{u} n →
      (∃ A ∈ ran Φ, ∃ ks ∈ Dom, ks = ZFSet.pair (zfNat.{u} k) s ∧ ZFSet.pair ks A ∈ Φ ∧
        ∃ u ∈ A, poset.Le p u) ∨
      (∀ A ∈ ran Φ, ∀ ks ∈ Dom, ks = ZFSet.pair (zfNat.{u} k) s → ZFSet.pair ks A ∈ Φ →
        ∀ u ∈ A, ¬ poset.Compat p u)) poset.P
  have hSnM : Sn ∈ M := by
    let hasLe := PureDelta0.bex_ran 7 (PureDelta0.bex 9 ((PureDelta0.isPair 11 2 0).and
      ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.bex 1 (PureDelta0.pair_mem 5 0 13)))))
    let allInc := PureDelta0.ball_ran 7 (PureDelta0.ball 9 ((PureDelta0.isPair 11 2 0).imp
      ((PureDelta0.pair_mem 0 1 9).imp (PureDelta0.ball 1 (PureDelta0.bex 14
        ((PureDelta0.pair_mem 0 6 14).and (PureDelta0.pair_mem 0 1 14))).not))))
    have hRaw := PureDelta0.bex 1 ((PureDelta0.isPair 3 0 1).and (PureDelta0.ball 4
      ((rnd_pureDelta0_domEq 0 6).imp (hasLe.or allInc))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TSet, e_I, rndBinSeqs.{u}, zfNat.{u} n, Φ, Dom, zfNat.{u} k, poset.le, poset.P]
      (by simp [hTSetM, he_IM, hB, TransitiveModel.trans hW (zfNat_mem_omega n), hΦM, hDomM,
        hkM, poset.le_mem, poset.P_mem])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [poset, ForcingPoset.Le, ForcingPoset.Compat, envCons_zero, envCons_succ,
        envOfList, List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
  have hSnDense : ∀ R₀ ∈ M, rndIsPrunedTree R₀ → 0 < rndMeas R₀ →
      ∃ R ∈ M, rndIsPrunedTree R ∧ R ⊆ R₀ ∧ 0 < rndMeas R ∧ ZFSet.pair e_I R ∈ Sn := by
    intro R₀ hR₀M hR₀Pr hR₀Pos
    let eV := (Fintype.equivFin (Fin n → Bool)).symm
    obtain ⟨R, hRM, hRPr, hRSub, hRPos, hRDec⟩ := rnd_shrink_decide_fin hκM hωκ hDomM he_IF
      he_IInj hCovI hΦFuns hΦSupp
      (fun i => ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} (eV i)))
      (fun i => ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k,
        (mem_rndLevel (zfNat_mem_omega n)).mp (rndOfFinBool_mem_rndLevel (eV i)) |>
          fun hF => mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, hF⟩⟩)
      R₀ hR₀M hR₀Pr hR₀Pos
    have hRPow : R ∈ TSet := (TransitiveModel.mem_powersetIn hB).mpr ⟨hRM, hRPr.1.1⟩
    have hpP : ZFSet.pair e_I R ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e_I, he_IF, R, hRPow, rfl, he_IInj, hCovI, hRPr, hRPos⟩
    refine ⟨R, hRM, hRPr, hRSub, hRPos,
      ZFSet.mem_sep.mpr ⟨hpP, R, hRPow, rfl, fun s hsB hDom => ?_⟩⟩
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp
      (ZFSet.mem_sep.mpr ⟨hsB, hDom⟩))
    have hks : ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩
    have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
    have hDec := hRDec (eV.symm v)
    simp only [Equiv.apply_symm_apply] at hDec
    rcases hDec with ⟨u, huΦ, huLe⟩ | hInc
    · exact Or.inl ⟨apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ, huLe⟩
    · refine Or.inr fun A _ ks _ hksEq hksA u huA => ?_
      have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
      exact hInc u (hAEq ▸ huA)
  have hδPos : (0 : ℝ) < 1 / ((8 * m₀ : ℝ) * (2 : ℝ) ^ n) := by positivity
  obtain ⟨j, R, hRM, hRPr, hRSn, hRDisj, hUGt⟩ := rnd_exhaustion_on_eI hκM hωκ he_IF he_IInj
    hCovI hSnM ZFSet.sep_subset
    (fun p hp => let ⟨R, _, hEq, _⟩ := (ZFSet.mem_sep.mp hp).2; ⟨R, hEq⟩) hSnDense hδPos
  have hBuildF : ∀ m : ℕ, m ≤ j → ∃ Fm ∈ M, ∃ bm ∈ M,
      (∀ p, p ∈ Fm ↔ ∃ i : Fin j, i.val < m ∧ p = ZFSet.pair e_I (R i)) ∧
      (∀ pr, pr ∈ bm ↔ ∃ i : Fin j, i.val < m ∧
        pr = ZFSet.pair (zfNat.{u} i.val) (ZFSet.pair e_I (R i))) := by
    intro m hm; induction m with
    | zero =>
      exact ⟨∅, TransitiveModel.empty_mem M, ∅, TransitiveModel.empty_mem M,
        fun _ => by simp only [ZFSet.notMem_empty, false_iff, not_exists]; intro i h; omega,
        fun _ => by simp only [ZFSet.notMem_empty, false_iff, not_exists]; intro i h; omega⟩
    | succ m ih =>
      obtain ⟨Fm, hFmM, bm, hbmM, hFm, hbm⟩ := ih (by omega)
      let im : Fin j := ⟨m, hm⟩
      have hpM : ZFSet.pair e_I (R im) ∈ M := TransitiveModel.pair_mem he_IM (hRM im)
      refine ⟨insert (ZFSet.pair e_I (R im)) Fm, TransitiveModel.insert_mem hpM hFmM,
        insert (ZFSet.pair (zfNat.{u} m) (ZFSet.pair e_I (R im))) bm,
        TransitiveModel.insert_mem (TransitiveModel.pair_mem
          (TransitiveModel.trans hW (zfNat_mem_omega m)) hpM) hbmM,
        fun p => ?_, fun pr => ?_⟩
      · rw [ZFSet.mem_insert_iff, hFm]; constructor
        · rintro (rfl | ⟨i, hi, rfl⟩)
          · exact ⟨im, Nat.lt_succ_self m, rfl⟩
          · exact ⟨i, Nat.lt_succ_of_lt hi, rfl⟩
        · rintro ⟨i, hi, rfl⟩; rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
          · exact Or.inr ⟨i, h, rfl⟩
          · left; congr 1; exact congrArg R (Fin.ext h)
      · rw [ZFSet.mem_insert_iff, hbm]; constructor
        · rintro (rfl | ⟨i, hi, rfl⟩)
          · exact ⟨im, Nat.lt_succ_self m, rfl⟩
          · exact ⟨i, Nat.lt_succ_of_lt hi, rfl⟩
        · rintro ⟨i, hi, rfl⟩; rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | h
          · exact Or.inr ⟨i, h, rfl⟩
          · left; rw [h]; congr 2; exact congrArg R (Fin.ext h)
  obtain ⟨F, hFM, b, hbM, hFMem, hbMem⟩ := hBuildF j le_rfl
  have hFSub : F ⊆ poset.P := fun p hp => by
    obtain ⟨i, _, rfl⟩ := (hFMem p).mp hp; exact ZFSet.sep_subset (hRSn i)
  have hbSub : b ⊆ ZFSet.prod ZFSet.omega.{u} poset.P := fun pr hpr => by
    obtain ⟨i, _, rfl⟩ := (hbMem pr).mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i.val, ZFSet.sep_subset (hRSn i)⟩
  let U := rndFinUnion R
  have hUM : U ∈ M := rndFinUnion_mem hRM
  have hUSub : U ⊆ rndBinSeqs.{u} := (rndFinUnion_isTree fun i => (hRPr i).1).1
  let Fac := ZFSet.prod (zfNat.{u} (8 * m₀)) (rndLevel (zfNat.{u} n))
  have hFacM : Fac ∈ M := TransitiveModel.prod_mem h8mM (rndLevel_mem (zfNat_mem_omega n))
  refine ⟨F, (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hFM, hFSub⟩,
    fun p₁ hp₁ p₂ hp₂ hne hComp => ?_,
    ⟨zfNat j, zfNat_mem_omega j, b,
      (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hW poset.P_mem)).mpr ⟨hbM, hbSub⟩,
      fun p hp => let ⟨i, _, hEq⟩ := (hFMem p).mp hp
        ⟨zfNat i.val, zfNat_mem_iff.mpr i.isLt, (hbMem _).mpr ⟨i, i.isLt, hEq ▸ rfl⟩⟩,
      fun i _ p₁ _ p₂ _ h1 h2 => by
        obtain ⟨i₁, _, hE1⟩ := (hbMem _).mp h1
        obtain ⟨i₂, _, hE2⟩ := (hbMem _).mp h2
        obtain ⟨hi1, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨hi2, rfl⟩ := ZFSet.pair_inj.mp hE2
        have hEqI : i₁ = i₂ := Fin.ext (zfNat_injective (hi1.symm.trans hi2))
        rw [hEqI]⟩,
    fun p hp => let ⟨i, _, hEq⟩ := (hFMem p).mp hp; hEq ▸ (ZFSet.mem_sep.mp (hRSn i)).2,
    U, (TransitiveModel.mem_powersetIn hB).mpr ⟨hUM, hUSub⟩,
    fun s hs => let ⟨i, hi⟩ := mem_rndFinUnion.mp hs
      ⟨ZFSet.pair e_I (R i), (hFMem _).mpr ⟨i, i.isLt, rfl⟩, R i,
        (TransitiveModel.mem_powersetIn hB).mpr ⟨hRM i, (hRPr i).1.1⟩, rfl, hi⟩,
    fun p hp R' _ hpEq s hs => by
      obtain ⟨i, _, hEq⟩ := (hFMem p).mp hp
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hpEq)
      exact mem_rndFinUnion.mpr ⟨i, hs⟩,
    Fac, (TransitiveModel.mem_powersetIn hFacBM).mpr ⟨hFacM, fun z hz =>
      let ⟨a, ha, s, hs, hE⟩ := ZFSet.mem_prod.mp hz
      hE ▸ ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.sep_subset hs⟩⟩,
    fun z hz => let ⟨a, ha, s, hs, hE⟩ := ZFSet.mem_prod.mp hz
      ⟨a, ha, s, (ZFSet.mem_sep.mp hs).1, hE, (ZFSet.mem_sep.mp hs).2⟩,
    fun a ha s hsB hDom => ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hsB, hDom⟩⟩,
    fun LW hLW => ?_⟩
  · obtain ⟨i₁, _, rfl⟩ := (hFMem p₁).mp hp₁
    obtain ⟨i₂, _, rfl⟩ := (hFMem p₂).mp hp₂
    have hiNe : i₁ ≠ i₂ := fun h => hne (by rw [h])
    have hPos := (randomPoset_compat_iff hκM hωκ (ZFSet.sep_subset (hRSn i₁))
      (ZFSet.sep_subset (hRSn i₂)) he_IF he_IInj (fun _ h => h) (fun _ h => h)).mp hComp
    rw [rndPullbackTree_self he_IInj (hRPr i₁), rndPullbackTree_self he_IInj (hRPr i₂)] at hPos
    linarith [hRDisj i₁ i₂ hiNe]
  · obtain ⟨L, rfl⟩ := mem_omega_iff.mp hLW
    rw [rndComplInj_exhaust_iff (by omega : 0 < 8 * m₀) hUM]
    have hCast : ((8 * m₀ : ℕ) : ℝ) = (8 * m₀ : ℝ) := by push_cast; rfl
    rw [hCast]
    exact le_trans (le_of_lt hUGt) (rndMeas_le_density U L)

/-- `rndExhaustGoodF` is `Definable2 M`. -/
private theorem rnd_exhaust_goodF_def {κ e_I Φ : ZFSet.{u}} {k m₀ : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (he_IM : e_I ∈ M) (hΦM : Φ ∈ M) :
    Definable2 M (rndExhaustGoodF M κ hκM hωκ e_I Φ k m₀) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hkM : zfNat.{u} k ∈ M := TransitiveModel.trans hW (zfNat_mem_omega k)
  have h8mM : zfNat.{u} (8 * m₀) ∈ M := TransitiveModel.trans hW (zfNat_mem_omega (8 * m₀))
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let TSet := TransitiveModel.powersetIn M rndBinSeqs.{u}
  let FacB := ZFSet.prod (zfNat.{u} (8 * m₀)) rndBinSeqs.{u}
  let ZSet := ZFSet.prod FacB rndBinSeqs.{u}
  let FSet := TransitiveModel.powersetIn M (ZFSet.prod ZSet rndBinSeqs.{u})
  let EnumSet := TransitiveModel.powersetIn M (ZFSet.prod ZFSet.omega.{u} poset.P)
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hTSetM : TSet ∈ M := TransitiveModel.powersetIn_mem hB
  have hFacBM : FacB ∈ M := TransitiveModel.prod_mem h8mM hB
  have hZSetM : ZSet ∈ M := TransitiveModel.prod_mem hFacBM hB
  have hFSetM : FSet ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hZSetM hB)
  have hEnumSetM : EnumSet ∈ M :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hW poset.P_mem)
  let cAnti := PureDelta0.ball 1 (PureDelta0.ball 2 ((PureDelta0.eq 1 0).not.imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.pair_mem 0 1 6))).not))
  let cFin := PureDelta0.bex 4 (PureDelta0.bex 6
    ((PureDelta0.ball 3 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2))).and
     (PureDelta0.ball 1 (PureDelta0.ball 4 (PureDelta0.ball 5
       ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0))))))))
  let hasLe := PureDelta0.bex_ran 12 (PureDelta0.bex 14 ((PureDelta0.isPair 16 2 0).and
    ((PureDelta0.pair_mem 0 1 14).and (PureDelta0.bex 1 (PureDelta0.pair_mem 5 0 9)))))
  let allInc := PureDelta0.ball_ran 12 (PureDelta0.ball 14 ((PureDelta0.isPair 16 2 0).imp
    ((PureDelta0.pair_mem 0 1 14).imp (PureDelta0.ball 1 (PureDelta0.bex 8
      ((PureDelta0.pair_mem 0 6 10).and (PureDelta0.pair_mem 0 1 10))).not))))
  let cDec := PureDelta0.ball 1 (PureDelta0.bex 7 ((PureDelta0.isPair 9 0 1).and
    (PureDelta0.ball 10 ((rnd_pureDelta0_domEq 0 3).imp (hasLe.or allInc)))))
  let shC : ℕ → ℕ := fun i => match i with
    | 0 => 17 | 1 => 18 | 2 => 11 | 3 => 1 | 4 => 0 | _ => 2
  let cU := PureDelta0.bex 6
    ((PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.bex 9 ((PureDelta0.isPair 11 0 1).and
      (PureDelta0.mem 2 0))))).and
     ((PureDelta0.ball 2 (PureDelta0.ball 8 ((PureDelta0.isPair 10 0 1).imp
        (PureDelta0.ball 0 (PureDelta0.mem 0 3))))).and
      (PureDelta0.bex 13
        ((PureDelta0.ball 0 (PureDelta0.bex 16 (PureDelta0.bex 12 ((PureDelta0.isPair 1 0 2).and
          (rnd_pureDelta0_domEq 0 5))))).and
         ((PureDelta0.ball 15 (PureDelta0.ball 11 ((rnd_pureDelta0_domEq 0 4).imp
            (PureDelta0.pair_mem 1 0 2)))).and
          (PureDelta0.ball 6 (rnd_pureDelta0_complInj.reindex shC)))))))
  have hRaw := cAnti.and (cFin.and (cDec.and cU))
  have hD2 := hRaw.toDefinable2 (M := M)
    [poset.P, poset.le, ZFSet.omega.{u}, EnumSet, TSet, e_I, rndBinSeqs.{u}, Φ, Dom, zfNat.{u} k,
      TransitiveModel.powersetIn M FacB, zfNat.{u} (8 * m₀), FSet, ZSet]
    (by simp [poset.P_mem, poset.le_mem, hW, hEnumSetM, hTSetM, he_IM, hB, hΦM, hDomM, hkM,
      TransitiveModel.powersetIn_mem hFacBM, h8mM, hFSetM, hZSetM])
  exact hD2.of_iff fun _ _ => by
    simp only [rndExhaustGoodF, rndComplInj, poset, EnumSet, TSet, Dom, FacB, ZSet, FSet,
      ForcingPoset.Le, ForcingPoset.Compat, Function.comp_apply, shC,
      envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]

/-- Deduplicate a finite sequence `Rraw : Fin m → ZFSet`. -/
private theorem rnd_dedup_fin_seq {m : ℕ} (Rraw : Fin m → ZFSet.{u}) :
    ∃ (j' : ℕ) (R' : Fin j' → ZFSet.{u}),
      (∀ i, ∃ a : Fin m, R' i = Rraw a) ∧
      (∀ a b, a ≠ b → R' a ≠ R' b) ∧
      (∀ a : Fin m, ∃ i : Fin j', R' i = Rraw a) := by
  have hStep : ∀ k : ℕ, k ≤ m → ∃ (j' : ℕ) (R' : Fin j' → ZFSet.{u}),
      (∀ i, ∃ a : Fin m, R' i = Rraw a ∧ a.val < k) ∧
      (∀ a b, a ≠ b → R' a ≠ R' b) ∧
      (∀ a : Fin m, a.val < k → ∃ i : Fin j', R' i = Rraw a) := by
    intro k hk; induction k with
    | zero =>
      exact ⟨0, Fin.elim0, fun i => Fin.elim0 i, fun a => Fin.elim0 a, fun _ h => by omega⟩
    | succ k ih =>
      obtain ⟨j', R', hSub, hInj, hCov⟩ := ih (by omega)
      let ak : Fin m := ⟨k, hk⟩
      by_cases hIn : ∃ i : Fin j', R' i = Rraw ak
      · refine ⟨j', R', fun i => let ⟨a, ha, hlt⟩ := hSub i; ⟨a, ha, Nat.lt_succ_of_lt hlt⟩, hInj,
          fun a ha => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp ha with h | h
        · exact hCov a h
        · have : a = ak := Fin.ext h; rw [this]; exact hIn
      · let R'' : Fin (j' + 1) → ZFSet.{u} := fun i =>
          if h : i.val < j' then R' ⟨i.val, h⟩ else Rraw ak
        refine ⟨j' + 1, R'', fun i => ?_, fun a b hab => ?_, fun a ha => ?_⟩
        · dsimp only [R'']; split_ifs with h
          · obtain ⟨a, ha, hlt⟩ := hSub ⟨i.val, h⟩; exact ⟨a, ha, Nat.lt_succ_of_lt hlt⟩
          · exact ⟨ak, rfl, Nat.lt_succ_self k⟩
        · dsimp only [R'']
          by_cases ha : a.val < j' <;> by_cases hb : b.val < j' <;> simp only [ha, hb, ↓reduceDIte]
          · exact hInj _ _ fun h => hab (Fin.ext (Fin.mk.inj h))
          · exact fun h => hIn ⟨⟨a.val, ha⟩, h⟩
          · exact fun h => hIn ⟨⟨b.val, hb⟩, h.symm⟩
          · exfalso; exact hab (Fin.ext (by omega))
        · rcases Nat.lt_succ_iff_lt_or_eq.mp ha with h | h
          · obtain ⟨i, hi⟩ := hCov a h
            exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, by simp only [R'', i.isLt, ↓reduceDIte, hi]⟩
          · have : a = ak := Fin.ext h
            exact ⟨⟨j', Nat.lt_succ_self j'⟩, by simp only [R'', lt_irrefl, ↓reduceDIte, this]⟩
  obtain ⟨j', R', hSub, hInj, hCov⟩ := hStep m le_rfl
  exact ⟨j', R', fun i => let ⟨a, ha, _⟩ := hSub i; ⟨a, ha⟩, hInj, fun a => hCov a a.isLt⟩

/-- There is a sequence `FFun : ω → 𝒫^M(poset.P)` in `M` such that `F_n` is a finite antichain of
conditions `(e_I, R)`, each of which decides `apply Φ (k, s)` for all `s ∈ rndLevel n`, and the
union of their trees has measure `≥ 1 - 1 / (8 * m₀ * 2^n)`. -/
theorem rnd_build_exhaustion_fun {κ e_I Φ : ZFSet.{u}} {k m₀ : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hm₀Pos : 0 < m₀)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hΦSupp : ∀ x ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ∀ u ∈ apply Φ x,
      ∃ e_u T_u, u = ZFSet.pair e_u T_u ∧ ran e_u ⊆ ran e_I) :
    let poset := randomPoset M κ hκM hωκ
    ∃ FFun ∈ M, ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M poset.P) FFun ∧
      ∀ n : ℕ,
        let Fn := apply FFun (zfNat.{u} n)
        Fn ⊆ poset.P ∧ poset.IsAntichain Fn ∧
        (∃ (j : ℕ) (R : Fin j → ZFSet.{u}),
          (∀ i, R i ∈ M ∧ rndIsPrunedTree (R i)) ∧
          (∀ a b, a ≠ b → R a ≠ R b) ∧
          (∀ p, p ∈ Fn ↔ ∃ i : Fin j, p = ZFSet.pair e_I (R i)) ∧
          (∀ i, ∀ s ∈ rndLevel (zfNat.{u} n),
            (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s), poset.Le (ZFSet.pair e_I (R i)) u) ∨
            (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
              ¬ poset.Compat (ZFSet.pair e_I (R i)) u)) ∧
          1 - (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ n) ≤ rndMeas (rndFinUnion R)) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  let PowP := TransitiveModel.powersetIn M poset.P
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  have hPowPM : PowP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
  obtain ⟨he_IM, _⟩ := (TransitiveModel.mem_funsIn hW hκM).mp he_IF
  obtain ⟨hΦM, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let GoodF := rndExhaustGoodF M κ hκM hωκ e_I Φ k m₀
  have hGoodEx : ∀ n : ℕ, ∃ F ∈ PowP, GoodF (zfNat.{u} n) F := fun n =>
    rnd_exhaust_goodF_exists hκM hωκ hm₀Pos he_IF he_IInj hCovI hΦFuns hΦSupp n
  have hGoodDef : Definable2 M GoodF := rnd_exhaust_goodF_def hκM hωκ he_IM hΦM
  obtain ⟨γ, hγM, hγOrd, eP, hePM, hePFunc, hePSurj⟩ := TransitiveModel.choice hPowPM
  -- Pick the `eP`-least `F ∈ PowP` satisfying `GoodF n F` for each `n ∈ ω`.
  let FFun := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ F ∈ PowP, pr = ZFSet.pair n F ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ F ∈ eP ∧ GoodF n F ∧
      ∀ ξ' ∈ ξ, ∀ F' ∈ PowP, ZFSet.pair ξ' F' ∈ eP → ¬ GoodF n F')
    (ZFSet.prod ZFSet.omega.{u} PowP)
  have hFFunM : FFun ∈ M := by
    have hT := TransitiveModel.trans (M := M); have hNe := TransitiveModel.nonempty (M := M)
    have hInner : DefinablePred M (fun ρ => ∃ ξ ∈ γ, ZFSet.pair ξ (ρ 0) ∈ eP ∧
        GoodF (ρ 1) (ρ 0) ∧ ∀ ξ' ∈ ξ, ∀ F' ∈ PowP, ZFSet.pair ξ' F' ∈ eP → ¬ GoodF (ρ 1) F') :=
      DefinablePred.bex_const hT hγM
        ((Delta0Pred.pair_mem_const hT hNe hePM 0 1).toDefinable.and
          ((hGoodDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
           (DefinablePred.ball hT 0 (DefinablePred.ball_const hT hPowPM
             ((Delta0Pred.pair_mem_const hT hNe hePM 1 0).toDefinable.imp
               (hGoodDef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not)))))
    have hDef1 : Definable1 M (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ F ∈ PowP, pr = ZFSet.pair n F ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ F ∈ eP ∧ GoodF n F ∧
        ∀ ξ' ∈ ξ, ∀ F' ∈ PowP, ZFSet.pair ξ' F' ∈ eP → ¬ GoodF n F') :=
      (DefinablePred.bex_const hT hW (DefinablePred.bex_const hT hPowPM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and hInner))).of_iff fun _ _ => Iff.rfl
    exact TransitiveModel.sep_mem_of_definable hDef1 (TransitiveModel.prod_mem hW hPowPM)
  have hFFunFunc : ZFSet.IsFunc ZFSet.omega.{u} PowP FFun := by
    refine ⟨ZFSet.sep_subset, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    let SRk : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, ZFSet.rank ξ = rk ∧ ∃ F ∈ PowP, ZFSet.pair ξ F ∈ eP ∧ GoodF (zfNat n) F }
    have hNE : SRk.Nonempty := by
      obtain ⟨F, hFP, hG⟩ := hGoodEx n
      obtain ⟨ξ, hξγ, hξF⟩ := hePSurj F hFP
      exact ⟨ZFSet.rank ξ, ξ, hξγ, rfl, F, hFP, hξF, hG⟩
    obtain ⟨ξ, hξγ, hξrk, F, hFP, hξF, hG⟩ := WellFounded.min_mem Ordinal.lt_wf SRk hNE
    have hMin : ∀ ξ' ∈ ξ, ∀ F' ∈ PowP, ZFSet.pair ξ' F' ∈ eP → ¬ GoodF (zfNat n) F' :=
      fun ξ' hξ' F' hF'P hξ'F' hG' =>
        WellFounded.not_lt_min Ordinal.lt_wf SRk
          ⟨ξ', hγOrd.isTransitive ξ hξγ hξ', rfl, F', hF'P, hξ'F', hG'⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, hFP⟩,
      zfNat n, zfNat_mem_omega n, F, hFP, rfl, ξ, hξγ, hξF, hG, hMin⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, hF'P, hp, ξ', hξ'γ, hξ'F', hG', hMin'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξγ) with hlt | heq | hgt
    · exact (hMin ξ' hlt F' hF'P hξ'F' hG').elim
    · exact (isFunction_of_isFunc hePFunc).2 ξ F' F (heq ▸ hξ'F') hξF
    · exact (hMin' ξ hgt F hFP hξF hG).elim
  -- Unpack `GoodF (zfNat n) (apply FFun (zfNat n))` for each `n : ℕ`.
  refine ⟨FFun, hFFunM, hFFunFunc, fun n => ?_⟩
  have hPair := pair_apply_mem (isFunction_of_isFunc hFFunFunc)
    ((dom_eq_of_isFunc hFFunFunc).symm ▸ zfNat_mem_omega n)
  obtain ⟨_, _, _, Fn, hFnPow, hEq, _, _, _, ⟨hAnti, ⟨jW, hjW, b, hbE, hbSurj, hbFn⟩, hDec,
    U, hUPow, hU1, hU2, Fac, hFacP, hFac1, hFac2, hUCompl⟩, _⟩ := ZFSet.mem_sep.mp hPair
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  let Fn := apply FFun (zfNat.{u} n)
  change Fn ∈ PowP at hFnPow
  have hFnSub : Fn ⊆ poset.P := ((TransitiveModel.mem_powersetIn poset.P_mem).mp hFnPow).2
  obtain ⟨jv, rfl⟩ := mem_omega_iff.mp hjW
  -- Enumerate the finite set `Fn` without duplicates as `R : Fin j' → ZFSet`.
  let active := open Classical in
    (Finset.univ : Finset (Fin jv)).filter fun i => ∃ p ∈ Fn, ZFSet.pair (zfNat.{u} i.val) p ∈ b
  have hActEx : ∀ i : Fin jv, i ∈ active → ∃ R ∈ M, rndIsPrunedTree R ∧
      ZFSet.pair (zfNat.{u} i.val) (ZFSet.pair e_I R) ∈ b ∧ ZFSet.pair e_I R ∈ Fn := fun i hi => by
    obtain ⟨p, hpFn, hip⟩ := by open Classical in exact (Finset.mem_filter.mp hi).2
    obtain ⟨R, hRPow, rfl, _⟩ := hDec p hpFn
    obtain ⟨_, _, _, _, hEq', _, _, hRPr, _⟩ := (mem_randomPoset_P hκM hωκ).mp (hFnSub hpFn)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
    exact ⟨R, ((TransitiveModel.mem_powersetIn hB).mp hRPow).1, hRPr, hip, hpFn⟩
  let eAct := (Fintype.equivFinOfCardEq (Fintype.card_coe active)).symm
  let Rraw (i : Fin active.card) : ZFSet.{u} :=
    Classical.choose (hActEx (eAct i).val (eAct i).property)
  have hRrawSpec : ∀ i : Fin active.card, Rraw i ∈ M ∧ rndIsPrunedTree (Rraw i) ∧
      ZFSet.pair (zfNat.{u} (eAct i).val.val) (ZFSet.pair e_I (Rraw i)) ∈ b ∧
      ZFSet.pair e_I (Rraw i) ∈ Fn :=
        fun i => Classical.choose_spec (hActEx (eAct i).val (eAct i).property)
  obtain ⟨j', R', hR'Sub, hR'Inj, hR'Cov⟩ := rnd_dedup_fin_seq Rraw
  have hFnIff : ∀ p, p ∈ Fn ↔ ∃ i : Fin j', p = ZFSet.pair e_I (R' i) := by
    intro p; constructor
    · intro hp
      obtain ⟨iW, hiW, hip⟩ := hbSurj p hp
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega jv) hiW)
      have hiv : iv < jv := zfNat_mem_iff.mp hiW
      have hiAct : (⟨iv, hiv⟩ : Fin jv) ∈ active := by
        open Classical in exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, p, hp, hip⟩
      let idx := eAct.symm ⟨⟨iv, hiv⟩, hiAct⟩
      obtain ⟨i, hiEq⟩ := hR'Cov idx
      have hSpec := hRrawSpec idx
      simp only [idx, Equiv.apply_symm_apply] at hSpec
      exact ⟨i, (hbFn (zfNat iv) hiW p hp _ hSpec.2.2.2 hip hSpec.2.2.1).trans (by rw [hiEq])⟩
    · rintro ⟨i, rfl⟩
      obtain ⟨a, ha⟩ := hR'Sub i; exact ha ▸ (hRrawSpec a).2.2.2
  have hUEq : U = rndFinUnion R' := by
    ext s; constructor
    · intro hsU
      obtain ⟨p, hpFn, R, _, hpEq, hsR⟩ := hU1 s hsU
      obtain ⟨i, hiEq⟩ := (hFnIff p).mp hpFn
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hiEq.symm.trans hpEq)
      exact mem_rndFinUnion.mpr ⟨i, hsR⟩
    · intro hsU
      obtain ⟨i, hi⟩ := mem_rndFinUnion.mp hsU
      obtain ⟨a, ha⟩ := hR'Sub i
      exact hU2 _ ((hFnIff _).mpr ⟨i, rfl⟩) (R' i)
        ((TransitiveModel.mem_powersetIn hB).mpr ⟨ha ▸ (hRrawSpec a).1, ha ▸ (hRrawSpec a).2.1.1.1⟩)
        rfl s hi
  have hFacEq : Fac = ZFSet.prod (zfNat.{u} (8 * m₀)) (rndLevel (zfNat.{u} n)) := by
    ext z; rw [ZFSet.mem_prod]; constructor
    · intro hz
      obtain ⟨a, ha, s, hsB, rfl, hDom⟩ := hFac1 z hz
      exact ⟨a, ha, s, ZFSet.mem_sep.mpr ⟨hsB, hDom⟩, rfl⟩
    · rintro ⟨a, ha, s, hsL, rfl⟩
      exact hFac2 a ha s (ZFSet.mem_sep.mp hsL).1 (ZFSet.mem_sep.mp hsL).2
  refine ⟨hFnSub, ⟨hFnSub, hAnti⟩, j', R',
    fun i => let ⟨a, ha⟩ := hR'Sub i; ⟨ha ▸ (hRrawSpec a).1, ha ▸ (hRrawSpec a).2.1⟩,
    hR'Inj, hFnIff, fun i s hsL => ?_, le_rndMeas_iff.mpr fun L => ?_⟩
  · obtain ⟨hsB, hDom⟩ := ZFSet.mem_sep.mp hsL
    have hpFn : ZFSet.pair e_I (R' i) ∈ Fn := (hFnIff _).mpr ⟨i, rfl⟩
    obtain ⟨R'', _, hEq, hAll⟩ := hDec _ hpFn
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hks : ZFSet.pair (zfNat.{u} k) s ∈ Dom := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩
    have hPairΦ :=
      pair_apply_mem (isFunction_of_isFunc hΦFunc) ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
    rcases hAll s hsB hDom with ⟨A, _, ks, _, hksEq, hksA, u, huA, huLe⟩ | hInc
    · have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) s) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
      exact Or.inl ⟨u, hAEq ▸ huA, huLe⟩
    · exact Or.inr fun u huΦ => hInc (apply Φ _) (mem_ran.mpr ⟨_, hPairΦ⟩) _ hks rfl hPairΦ u huΦ
  · have hUM : U ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hUPow).1
    have hL := hUCompl (zfNat L) (zfNat_mem_omega L)
    rw [hFacEq, hUEq] at hL
    have hR := (rndComplInj_exhaust_iff (by omega : 0 < 8 * m₀) (hUEq ▸ hUM)).mp hL
    have hCast : ((8 * m₀ : ℕ) : ℝ) = (8 * m₀ : ℝ) := by push_cast; rfl
    rwa [hCast] at hR

end NullCodeAvoidance

end TopologyByExample.Forcing
