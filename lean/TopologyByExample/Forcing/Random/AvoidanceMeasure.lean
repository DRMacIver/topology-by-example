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
public import TopologyByExample.Forcing.Random.NullAvoidance
public import TopologyByExample.Forcing.Random.Predense
public import TopologyByExample.Forcing.Random.SouslinTrees
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.FieldSimp

/-!
# The measure left by a null set

Estimates for the proof that a random real avoids a null set whose code does not depend on its
block. If no extension of a condition `(e₀, T₀)` refutes the code, then the finite intersections of
the approximating trees have at least half the measure of `T₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver. Codex (OpenAI's AI model) extended the two forcing profiles under
the same direction.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section NullCodeAvoidance

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Geometric-sum bound `∑ m : Fin N, 1 / ((8 * m₀) * 2^m) ≤ 1 / (4 * m₀)`. -/
private theorem rnd_exhaust_err_sum_le (m₀ N : ℕ) (hm₀ : 0 < m₀) :
    ∑ m : Fin N, (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m.val) ≤ 1 / (4 * (m₀ : ℝ)) := by
  have hFactor : ∀ m : Fin N, (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m.val) =
      (1 / (8 * (m₀ : ℝ))) * (1 / (2 : ℝ) ^ m.val) := fun m => by ring
  simp_rw [hFactor, ← Finset.mul_sum]
  have hGeom : ∑ m : Fin N, (1 : ℝ) / (2 : ℝ) ^ m.val ≤ 2 := by
    cases N with
    | zero => rw [Fin.sum_univ_zero]; norm_num
    | succ N =>
      have hInd : ∀ k : ℕ, ∑ m : Fin (k + 1), (1 : ℝ) / (2 : ℝ) ^ m.val =
          2 - 1 / (2 : ℝ) ^ k := by
        intro k; induction k with
        | zero => simp; norm_num
        | succ k ihk =>
          rw [Fin.sum_univ_castSucc]
          simp only [Fin.val_castSucc, Fin.val_last]
          rw [ihk, pow_succ]
          have hPos : (2 : ℝ) ^ k ≠ 0 := by positivity
          field_simp; ring
      rw [hInd N]
      have : (0 : ℝ) ≤ 1 / (2 : ℝ) ^ N := by positivity
      linarith
  have hPos : (0 : ℝ) ≤ 1 / (8 * (m₀ : ℝ)) := by positivity
  calc (1 / (8 * (m₀ : ℝ))) * ∑ m : Fin N, (1 : ℝ) / (2 : ℝ) ^ m.val
      ≤ (1 / (8 * (m₀ : ℝ))) * 2 := mul_le_mul_of_nonneg_left hGeom hPos
    _ = 1 / (4 * (m₀ : ℝ)) := by ring

/-- If a condition `qa ≤ (e_I, R_n)` avoids `rndNullAvoidB2` and `R_n` decides all level-`n`
sequences for `apply Φ (k, ·)`, then the accepted pattern set `Ptop` has size at least `k * 2^n /
(k + 1)`. -/
private theorem rnd_avoid_nullCode_ptop_card {κ e_I Φ qa Rn : ZFSet.{u}} {k n : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hqaLeRn : (randomPoset M κ hκM hωκ).Le qa (ZFSet.pair e_I Rn))
    (hNotB2 : ¬ rndNullAvoidB2 M κ hκM hωκ Φ qa)
    (hRDec : ∀ s ∈ rndLevel (zfNat.{u} n),
      (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I Rn) u) ∨
      (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        ¬ (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e_I Rn) u)) :
    let poset := randomPoset M κ hκM hωκ
    let Ptop : Finset (Fin n → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I Rn) u
    k * 2 ^ n ≤ (k + 1) * Ptop.card := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let Ptop : Finset (Fin n → Bool) := open Classical in
    Finset.univ.filter fun v =>
      ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
        poset.Le (ZFSet.pair e_I Rn) u
  let S_top := rndCylTree.{u} (fun i : Fin n => i.val) Ptop ∩ rndLevel (zfNat.{u} n)
  have hSTopM : S_top ∈ M :=
    TransitiveModel.inter_mem (rndCylTree_mem _ _) (rndLevel_mem (zfNat_mem_omega n))
  have hSTopLev : rndLevelSet S_top n = Ptop := by
    ext v; rw [mem_rndLevelSet]; simp only [S_top, ZFSet.mem_inter, rndOfFinBool_mem_rndLevel,
      and_true]; unfold rndCylTree; rw [ZFSet.mem_sep]
    have hvB : rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
      ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v)
    have hAllD : ∀ r : Fin n, zfNat.{u} r.val ∈ dom (rndOfFinBool.{u} v) := fun r =>
      (dom_eq_of_isFunc (rndOfFinBool_isFunc v)).symm ▸ zfNat_mem_iff.mpr r.isLt
    simp only [hvB, hAllD, true_and, implies_true, true_implies]
    constructor
    · rintro ⟨w, hwP, hwV⟩
      have hEq : v = w := funext fun r => by
        obtain ⟨j', hj', hb⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp (hwV r)
        have hEqj : j' = r := Fin.ext (zfNat_injective hj').symm
        subst hEqj
        cases h1 : v j' <;> cases h2 : w j'
        · rfl
        · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hb
          exact (zfNat_zero_ne_zfNat_one hb.symm).elim
        · simp only [h1, h2, Bool.false_eq_true, ↓reduceIte] at hb
          exact (zfNat_zero_ne_zfNat_one hb).elim
        · rfl
      exact hEq ▸ hwP
    · intro hvP; refine ⟨v, hvP, fun r => (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨r, rfl, ?_⟩⟩
      cases v r <;> rfl
  have hComplOk : rndComplInj M ZFSet.omega.{u} (insert (zfNat.{u} k) (zfNat.{u} k))
      (zfNat.{u} n) S_top := by
    by_contra hNotOk
    refine hNotB2 ⟨zfNat k, zfNat_mem_omega k, Or.inr ⟨zfNat n, zfNat_mem_omega n, S_top,
      (TransitiveModel.mem_powersetIn hB).mpr ⟨hSTopM, fun _ h =>
        ZFSet.sep_subset (ZFSet.mem_inter.mp h).2⟩, fun s hsB hDom => ?_, hNotOk⟩⟩
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool
      ((mem_rndLevel (zfNat_mem_omega n)).mp (ZFSet.mem_sep.mpr ⟨hsB, hDom⟩))
    have hks : ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v) ∈ Dom :=
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hsB⟩
    have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
      ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
    by_cases hvP : v ∈ Ptop
    · left
      have hsIn : rndOfFinBool.{u} v ∈ S_top := mem_rndLevelSet.mp (hSTopLev.symm ▸ hvP)
      obtain ⟨u, huΦ, huLe⟩ := by classical exact (Finset.mem_filter.mp hvP).2
      exact ⟨hsIn, apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ,
        poset.le_trans hqaLeRn huLe⟩
    · right
      have hsOut : rndOfFinBool.{u} v ∉ S_top :=
        fun h => hvP (hSTopLev ▸ mem_rndLevelSet.mpr h)
      refine ⟨hsOut, fun A _ ks _ hksEq hksA u huA hComp => ?_⟩
      have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hksEq ▸ hksA)).symm
      rcases hRDec (rndOfFinBool.{u} v) (rndOfFinBool_mem_rndLevel v) with ⟨u', hu'Φ, hu'Le⟩ | hInc
      · exact hvP (by classical exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, u', hu'Φ, hu'Le⟩)
      · obtain ⟨w, hwP, hwqa, hwu⟩ := hComp
        exact hInc u (hAEq ▸ huA) ⟨w, hwP, poset.le_trans hwqa hqaLeRn, hwu⟩
  have hNat := (rndComplInj_null_iff TransitiveModel.omega_mem
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1))) hSTopM).mp hComplOk
  rwa [hSTopLev] at hNat

/-- The empty tree has measure zero. -/
private theorem rndMeas_empty : rndMeas (∅ : ZFSet.{u}) = 0 := by
  have he0 : rndDensity (∅ : ZFSet.{u}) 0 = 0 := by
    unfold rndDensity rndLevelSet
    simp only [ZFSet.notMem_empty, Finset.filter_false, Finset.card_empty,
      Nat.cast_zero, zero_div]
  linarith [rndMeas_le_density ∅ 0, rndMeas_nonneg (∅ : ZFSet.{u})]

/-- Arithmetic bound `|(Finset.univ \ Ptop)| / 2^n ≤ 1 / (k + 1)` from `k * 2^n ≤ (k + 1) *
Ptop.card`. -/
private theorem rnd_avoid_nullCode_pbad_frac {k n : ℕ} {Ptop : Finset (Fin n → Bool)}
    (hCard : k * 2 ^ n ≤ (k + 1) * Ptop.card) :
    (((Finset.univ \ Ptop).card : ℝ) / (2 : ℝ) ^ n) ≤ 1 / ((k : ℝ) + 1) := by
  have hCardLe : Ptop.card ≤ 2 ^ n := by
    calc Ptop.card ≤ (Finset.univ : Finset (Fin n → Bool)).card :=
          Finset.card_le_card (Finset.subset_univ _)
      _ = 2 ^ n := by
          simp only [Finset.card_univ, Fintype.card_pi, Fintype.card_bool,
            Finset.prod_const, Fintype.card_fin]
  have hPbadCard : (Finset.univ \ Ptop).card = 2 ^ n - Ptop.card := by
    rw [Finset.card_sdiff_of_subset (Finset.subset_univ _), Finset.card_univ,
      Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Finset.card_univ,
      Fintype.card_fin]
  have hNat : (k + 1) * (Finset.univ \ Ptop).card ≤ 2 ^ n := by
    rw [hPbadCard]
    have hSplit : (k + 1) * (2 ^ n - Ptop.card) + (k + 1) * Ptop.card = k * 2 ^ n + 2 ^ n := by
      rw [← Nat.mul_add, Nat.sub_add_cancel hCardLe, Nat.add_mul, one_mul]
    omega
  have hR : (((k + 1) * (Finset.univ \ Ptop).card : ℕ) : ℝ) ≤ ((2 ^ n : ℕ) : ℝ) := by
    exact_mod_cast hNat
  push_cast at hR
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  linarith

/-- Covering inequality `rndMeas (S₀ ∩ PullW) ≤ rndMeas (S₀ ∩ PullW ∩ Cyl Ptop) + rndMeas (PullW ∩
Cyl (univ \ Ptop))`. -/
private theorem rnd_avoid_nullCode_split_cyl {S₀ PullW : ZFSet.{u}} {n : ℕ}
    (hS₀Tree : rndIsTree S₀) (hPullTree : rndIsTree PullW)
    (idxN : Fin n → ℕ) (Ptop : Finset (Fin n → Bool)) :
    rndMeas (S₀ ∩ PullW) ≤
      rndMeas (S₀ ∩ PullW ∩ rndCylTree idxN Ptop) +
      rndMeas (PullW ∩ rndCylTree idxN (Finset.univ \ Ptop)) := by
  let L₀ := Finset.univ.sup (fun r : Fin n => idxN r + 1)
  have hSTree := rndIsTree_inter hS₀Tree hPullTree
  have hEvCov : ∀ L ≥ L₀, rndLevelSet (S₀ ∩ PullW) L ⊆
      rndLevelSet ((S₀ ∩ PullW ∩ rndCylTree idxN Ptop) ∪
        (PullW ∩ rndCylTree idxN (Finset.univ \ Ptop))) L := by
    intro L hL v hv
    obtain ⟨hvS, hvP⟩ := ZFSet.mem_inter.mp (mem_rndLevelSet.mp hv)
    have hLtN : ∀ r : Fin n, idxN r < L := fun r => by
      have : idxN r + 1 ≤ L₀ :=
        Finset.le_sup (f := fun r : Fin n => idxN r + 1) (Finset.mem_univ r)
      omega
    let wv : Fin n → Bool := fun r => v ⟨idxN r, hLtN r⟩
    refine mem_rndLevelSet.mpr (ZFSet.mem_union.mpr ?_)
    by_cases hwv : wv ∈ Ptop
    · left
      refine ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hvS, hvP⟩, ZFSet.mem_sep.mpr
        ⟨ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v), fun _ => ⟨wv, hwv, fun r => ?_⟩⟩⟩
      refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨idxN r, hLtN r⟩, rfl, ?_⟩
      cases h : wv r <;> simp only [wv, h, Bool.false_eq_true, ↓reduceIte]
      · rfl
    · right
      refine ZFSet.mem_inter.mpr ⟨hvP, ZFSet.mem_sep.mpr
        ⟨ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v), fun _ =>
          ⟨wv, Finset.mem_sdiff.mpr ⟨Finset.mem_univ _, hwv⟩, fun r => ?_⟩⟩⟩
      refine (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨idxN r, hLtN r⟩, rfl, ?_⟩
      cases h : wv r <;> simp only [wv, h, Bool.false_eq_true, ↓reduceIte]
      · rfl
  have hCovLe := rndMeas_le_of_eventually_level_sub
    (rndIsTree_union (rndIsTree_inter hSTree (rndCylTree_isTree idxN Ptop))
      (rndIsTree_inter hPullTree (rndCylTree_isTree idxN (Finset.univ \ Ptop)))) hEvCov
  have hAddLe := rndMeas_union_le_add
    (rndIsTree_inter hSTree (rndCylTree_isTree idxN Ptop))
    (rndIsTree_inter hPullTree (rndCylTree_isTree idxN (Finset.univ \ Ptop)))
  linarith

/-- Single-cell measure bound `rndMeas (S₀ ∩ PullW) ≤ rndMeas (S₀ ∩ PullW ∩ FinG) + rndMeas W / (k
+ 1)` in `rnd_avoid_nullCode_level_meas`. -/
private theorem rnd_avoid_nullCode_term_le {κ e₀ T₀ e_I e Φ W PullW : ZFSet.{u}} {k n : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (heF : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e)
    (hRan0 : ran e₀ ⊆ ran e) (hRanI : ran e_I ⊆ ran e)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hNoB2 : ∀ q ∈ (randomPoset M κ hκM hωκ).P,
      (randomPoset M κ hκM hωκ).Le q (ZFSet.pair e₀ T₀) → ¬ rndNullAvoidB2 M κ hκM hωκ Φ q)
    (idx : (m : ℕ) → Fin m → ℕ)
    (hIdxInj : ∀ m, Function.Injective (idx m))
    (hIdxDisj : ∀ m (r : Fin m), apply e (zfNat.{u} (idx m r)) ∉ ran e_I)
    (hIdxCompat : ∀ m m' (hmm : m ≤ m') (r : Fin m),
      idx m r = idx m' ⟨r.val, lt_of_lt_of_le r.isLt hmm⟩)
    (j : ℕ → ℕ) (R : (m : ℕ) → Fin (j m) → ZFSet.{u})
    (hRM : ∀ m i, R m i ∈ M) (hRPr : ∀ m i, rndIsPrunedTree (R m i))
    (hRPos : ∀ m i, 0 < rndMeas (R m i))
    (hRDec : ∀ m i, ∀ s ∈ rndLevel (zfNat.{u} m),
      (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I (R m i)) u) ∨
      (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        ¬ (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e_I (R m i)) u))
    (σ : (m : Fin (n + 1)) → Fin (j m.val))
    (hWM : W ∈ M) (hWTree : rndIsTree W)
    (hWSubR : ∀ m : Fin (n + 1), W ⊆ R m.val (σ m))
    (hPullDef : PullW = if 0 < rndMeas W then rndPullbackTree e_I e (rndPrune W) else ∅) :
    let poset := randomPoset M κ hκM hωκ
    let S₀ := rndPullbackTree e₀ e T₀
    let Pat (m : ℕ) (i : Fin (j m)) : Finset (Fin m → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (R m i)) u
    let G (m : ℕ) : ZFSet.{u} :=
      rndFinUnion fun i : Fin (j m) => rndPullbackTree e_I e (R m i) ∩ rndCylTree (idx m) (Pat m i)
    rndMeas (S₀ ∩ PullW) ≤
      rndMeas (S₀ ∩ PullW ∩ rndFinInter S₀ G (n + 1)) + rndMeas W * ((1 : ℝ) / ((k : ℝ) + 1)) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨_, he₀F, _, hT₀P, h0Eq, he₀Inj, hCov₀, hPr₀, _⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  have he_IM : e_I ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heF).1
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let S₀ := rndPullbackTree e₀ e T₀
  have hS₀M : S₀ ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hS₀Pr : rndIsPrunedTree S₀ := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  let Pat (m : ℕ) (i : Fin (j m)) : Finset (Fin m → Bool) := open Classical in
    Finset.univ.filter fun v =>
      ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
        poset.Le (ZFSet.pair e_I (R m i)) u
  let G (m : ℕ) : ZFSet.{u} :=
    rndFinUnion fun i : Fin (j m) => rndPullbackTree e_I e (R m i) ∩ rndCylTree (idx m) (Pat m i)
  have hGTree : ∀ m, rndIsTree (G m) := fun m => rndFinUnion_isTree fun i =>
    rndIsTree_inter (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr m i)).1
      (rndCylTree_isTree (idx m) (Pat m i))
  let FinG := rndFinInter S₀ G (n + 1)
  have hFinGTree : rndIsTree FinG := rndFinInter_isTree hS₀Pr.1 hGTree (n + 1)
  have hPullTree : rndIsTree PullW := by
    rw [hPullDef]; split_ifs with h
    · exact (rndPullbackTree_isPrunedTree he_IInj heInj (rndPrune_isPrunedTree_of_pos hWTree h)).1
    · exact ⟨fun _ hx => (ZFSet.notMem_empty _ hx).elim, fun _ hx => (ZFSet.notMem_empty _ hx).elim⟩
  have hPullMeas : rndMeas PullW = rndMeas W := by
    rw [hPullDef]; split_ifs with h
    · rw [rndMeas_rndPullbackTree he_IInj heInj hRanI (rndPrune_isPrunedTree_of_pos hWTree h),
        rndMeas_rndPrune hWTree]
    · have h0 : rndMeas W = 0 := le_antisymm (not_lt.mp h) (rndMeas_nonneg _)
      rw [h0, rndMeas_empty]
  by_cases hPos : 0 < rndMeas (S₀ ∩ PullW)
  · have hWPos : 0 < rndMeas W := by
      have h1 := lt_of_lt_of_le hPos (rndMeas_mono fun s hs => (ZFSet.mem_inter.mp hs).2)
      rwa [hPullMeas] at h1
    have hPullEq : PullW = rndPullbackTree e_I e (rndPrune W) := by
      simp only [hPullDef, hWPos, ↓reduceIte]
    have hWpPr : rndIsPrunedTree (rndPrune W) := rndPrune_isPrunedTree_of_pos hWTree hWPos
    have hWpM : rndPrune W ∈ M := rndPrune_mem hWM
    let Qa := rndPrune (S₀ ∩ PullW)
    have hSTree := rndIsTree_inter hS₀Pr.1 hPullTree
    have hQaM : Qa ∈ M := rndPrune_mem (TransitiveModel.inter_mem hS₀M
      (hPullEq ▸ rndPullbackTree_mem he_IM heM hWpM))
    have hQaPr : rndIsPrunedTree Qa := rndPrune_isPrunedTree_of_pos hSTree hPos
    have hQaPos : 0 < rndMeas Qa := (rndMeas_rndPrune hSTree).symm ▸ hPos
    have hqaP : ZFSet.pair e Qa ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e, heF, Qa, (TransitiveModel.mem_powersetIn hB).mpr ⟨hQaM, hQaPr.1.1⟩, rfl,
       heInj, fun x hx => hRan0 (hCov₀ hx), hQaPr, hQaPos⟩
    have hqaLe0 : poset.Le (ZFSet.pair e Qa) (ZFSet.pair e₀ T₀) :=
      (randomPoset_le_iff hκM hωκ).mpr ⟨hqaP, hp₀, hRan0, fun s hs =>
        (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1⟩
    have hqaLeR : ∀ m : Fin (n + 1),
        poset.Le (ZFSet.pair e Qa) (ZFSet.pair e_I (R m.val (σ m))) := fun m => by
      have hpR : ZFSet.pair e_I (R m.val (σ m)) ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
        ⟨e_I, he_IF, R m.val (σ m), (TransitiveModel.mem_powersetIn hB).mpr
          ⟨hRM _ _, (hRPr _ _).1.1⟩, rfl, he_IInj, hCovI, hRPr _ _, hRPos _ _⟩
      refine (randomPoset_le_iff hκM hωκ).mpr ⟨hqaP, hpR, hRanI, fun s hs => ?_⟩
      exact rndPullbackTree_mono (fun t ht => hWSubR m (ZFSet.sep_subset ht))
        (hPullEq ▸ (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2)
    have hNotB2 := hNoB2 (ZFSet.pair e Qa) hqaP hqaLe0
    let Ptop := Pat n (σ ⟨n, Nat.lt_succ_self n⟩)
    have hResIn : ∀ (m : Fin (n + 1)) (v : Fin n → Bool), v ∈ Ptop →
        (fun r : Fin m.val => v ⟨r.val, lt_of_lt_of_le r.isLt (Nat.le_of_lt_succ m.isLt)⟩) ∈
          Pat m.val (σ m) := by
      intro m v hvP
      have hmn : m.val ≤ n := Nat.le_of_lt_succ m.isLt
      let s := rndOfFinBool.{u} v
      let t := rndOfFinBool.{u} (fun r : Fin m.val => v ⟨r.val, lt_of_lt_of_le r.isLt hmn⟩)
      have htSub : t ⊆ s := by
        dsimp only [t, s]; rw [← rndOfFinBool_restrict hmn v]
        exact fun _ h => (mem_restrict.mp h).1
      obtain ⟨u, huΦ, huLe⟩ : ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
          poset.Le (ZFSet.pair e_I (R n (σ ⟨n, Nat.lt_succ_self n⟩))) u := by
        classical exact (Finset.mem_filter.mp hvP).2
      have htL : t ∈ rndLevel (zfNat.{u} m.val) := rndOfFinBool_mem_rndLevel _
      rcases hRDec m.val (σ m) t htL with ⟨u', hu'Φ, hu'Le⟩ | hInc
      · classical exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, u', hu'Φ, hu'Le⟩
      · exfalso; refine hNotB2 ⟨zfNat k, zfNat_mem_omega k, Or.inl ⟨s,
          ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v), t, ZFSet.sep_subset htL, htSub,
          ?_, fun A _ kt _ hktEq hktA u' hu'A hComp => ?_⟩⟩
        · have hks : ZFSet.pair (zfNat.{u} k) s ∈ Dom :=
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k,
              ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v)⟩
          have hPairΦ := pair_apply_mem (isFunction_of_isFunc hΦFunc)
            ((dom_eq_of_isFunc hΦFunc).symm ▸ hks)
          exact ⟨apply Φ _, mem_ran.mpr ⟨_, hPairΦ⟩, _, hks, rfl, hPairΦ, u, huΦ,
            poset.le_trans (hqaLeR ⟨n, Nat.lt_succ_self n⟩) huLe⟩
        · have hAEq : A = apply Φ (ZFSet.pair (zfNat.{u} k) t) :=
            (apply_eq_of_mem (isFunction_of_isFunc hΦFunc) (hktEq ▸ hktA)).symm
          obtain ⟨w, hwP, hwqa, hwu'⟩ := hComp
          exact hInc u' (hAEq ▸ hu'A) ⟨w, hwP, poset.le_trans hwqa (hqaLeR m), hwu'⟩
    have hPtopCard : k * 2 ^ n ≤ (k + 1) * Ptop.card :=
      rnd_avoid_nullCode_ptop_card hκM hωκ hΦFuns (hqaLeR ⟨n, Nat.lt_succ_self n⟩) hNotB2
        (hRDec n (σ ⟨n, Nat.lt_succ_self n⟩))
    let L₀ := Finset.univ.sup (fun r : Fin n => idx n r + 1)
    have hEvSub : ∀ L ≥ L₀,
        rndLevelSet (S₀ ∩ PullW ∩ rndCylTree (idx n) Ptop) L ⊆
          rndLevelSet (S₀ ∩ PullW ∩ FinG) L := by
      intro L hL v hv
      obtain ⟨hv1, hvC⟩ := ZFSet.mem_inter.mp (mem_rndLevelSet.mp hv)
      obtain ⟨hvS, hvP⟩ := ZFSet.mem_inter.mp hv1
      refine mem_rndLevelSet.mpr (ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hvS, hvP⟩,
        mem_rndFinInter.mpr ⟨hvS, fun m hm => ?_⟩⟩)
      have hLtN : ∀ r : Fin n, idx n r < L := fun r => by
        have : idx n r + 1 ≤ L₀ :=
          Finset.le_sup (f := fun r : Fin n => idx n r + 1) (Finset.mem_univ r)
        omega
      have hAllDn : ∀ r : Fin n, zfNat.{u} (idx n r) ∈ dom (rndOfFinBool.{u} v) := fun r =>
        (dom_eq_of_isFunc (rndOfFinBool_isFunc v)).symm ▸ zfNat_mem_iff.mpr (hLtN r)
      obtain ⟨w, hwPtop, hwMatch⟩ := (ZFSet.mem_sep.mp hvC).2 hAllDn
      have hmn : m ≤ n := Nat.le_of_lt_succ hm
      refine mem_rndFinUnion.mpr ⟨σ ⟨m, hm⟩, ZFSet.mem_inter.mpr ⟨?_, ?_⟩⟩
      · exact rndPullbackTree_mono (fun t ht => hWSubR ⟨m, hm⟩ (ZFSet.sep_subset ht))
          (hPullEq ▸ hvP)
      · refine ZFSet.mem_sep.mpr ⟨ZFSet.sep_subset (rndOfFinBool_mem_rndLevel v), fun _ => ?_⟩
        refine ⟨fun r : Fin m => w ⟨r.val, lt_of_lt_of_le r.isLt hmn⟩,
          hResIn ⟨m, hm⟩ w hwPtop, fun r => ?_⟩
        rw [hIdxCompat m n hmn r]
        exact hwMatch ⟨r.val, lt_of_lt_of_le r.isLt hmn⟩
    have hGoodLe : rndMeas (S₀ ∩ PullW ∩ rndCylTree (idx n) Ptop) ≤ rndMeas (S₀ ∩ PullW ∩ FinG) :=
      rndMeas_le_of_eventually_level_sub (rndIsTree_inter hSTree hFinGTree) hEvSub
    have hSplitLe := rnd_avoid_nullCode_split_cyl hS₀Pr.1 hPullTree (idx n) Ptop
    have hBadMeas : rndMeas (PullW ∩ rndCylTree (idx n) (Finset.univ \ Ptop)) =
        rndMeas W * (((Finset.univ \ Ptop).card : ℝ) / (2 : ℝ) ^ n) := by
      rw [hPullEq, rndMeas_pullback_inter_cyl he_IInj heInj hRanI hWpPr (idx n) (hIdxInj n)
        (hIdxDisj n) (Finset.univ \ Ptop), rndMeas_rndPrune hWTree]
    have hBadLe : rndMeas (PullW ∩ rndCylTree (idx n) (Finset.univ \ Ptop)) ≤
        rndMeas W * (1 / ((k : ℝ) + 1)) := by
      rw [hBadMeas]
      exact mul_le_mul_of_nonneg_left (rnd_avoid_nullCode_pbad_frac hPtopCard) (rndMeas_nonneg _)
    linarith
  · have h0 : rndMeas (S₀ ∩ PullW) = 0 := le_antisymm (not_lt.mp hPos) (rndMeas_nonneg _)
    dsimp only
    rw [show rndMeas (rndPullbackTree e₀ e T₀ ∩ PullW) = 0 from h0]
    have h1 : 0 ≤ rndMeas (rndPullbackTree e₀ e T₀ ∩ PullW ∩ rndFinInter S₀ G (n + 1)) :=
      rndMeas_nonneg _
    have h2 : 0 ≤ rndMeas W * ((1 : ℝ) / ((k : ℝ) + 1)) :=
      mul_nonneg (rndMeas_nonneg _) (by positivity)
    linarith

/-- Finite-intersection lower bound `1 - 1 / (4 * m₀) ≤ rndMeas (⋂_{m < N} U_m)`. -/
private theorem rnd_avoid_nullCode_uall_meas {m₀ : ℕ} (hm₀Pos : 0 < m₀)
    (j : ℕ → ℕ) (R : (m : ℕ) → Fin (j m) → ZFSet.{u})
    (hRPr : ∀ m i, rndIsPrunedTree (R m i))
    (hUMeas : ∀ m : ℕ, 1 - (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m) ≤ rndMeas (rndFinUnion (R m)))
    (N : ℕ) :
    1 - 1 / (4 * (m₀ : ℝ)) ≤
      rndMeas (rndFinInter rndBinSeqs.{u} (fun m => rndFinUnion (R m)) N) := by
  have hInd : ∀ t : ℕ,
      1 - ∑ m : Fin t, (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m.val) ≤
        rndMeas (rndFinInter rndBinSeqs.{u} (fun m => rndFinUnion (R m)) t) := by
    intro t; induction t with
    | zero => dsimp only [rndFinInter]; rw [Fin.sum_univ_zero, rndMeas_rndBinSeqs]; linarith
    | succ t ih =>
      dsimp only [rndFinInter]; rw [Fin.sum_univ_castSucc]
      simp only [Fin.val_castSucc, Fin.val_last]
      have hTree1 := rndFinInter_isTree rndBinSeqs_isPrunedTree.1 fun m =>
        rndFinUnion_isTree fun i => (hRPr m i).1
      have hGe := rndMeas_inter_ge (hTree1 t) (rndFinUnion_isTree fun i => (hRPr t i).1)
      have hUt := hUMeas t
      linarith
  linarith [hInd N, rnd_exhaust_err_sum_le m₀ N hm₀Pos]

/-- If two trees `A, B ∈ M` have `rndMeas (A ∩ B) = 0`, then their pruned pullbacks from `e_I` to
`e` also have measure-zero intersection. -/
private theorem rnd_pullback_prune_disj {κ e_I e A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (heF : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e) (hRanI : ran e_I ⊆ ran e)
    (hAM : A ∈ M) (hATree : rndIsTree A) (hBM : B ∈ M) (hBTree : rndIsTree B)
    (hDisj : rndMeas (A ∩ B) = 0) :
    rndMeas
      ((if 0 < rndMeas A then rndPullbackTree e_I e (rndPrune A) else ∅) ∩
       (if 0 < rndMeas B then rndPullbackTree e_I e (rndPrune B) else ∅)) = 0 := by
  let poset := randomPoset M κ hκM hωκ
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  split_ifs with ha hb
  · apply le_antisymm _ (rndMeas_nonneg _)
    by_contra hPos; push Not at hPos
    have hpA : ZFSet.pair e_I (rndPrune A) ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e_I, he_IF, rndPrune A, (TransitiveModel.mem_powersetIn hB).mpr
        ⟨rndPrune_mem hAM, (rndPrune_isPrunedTree_of_pos hATree ha).1.1⟩, rfl,
        he_IInj, hCovI, rndPrune_isPrunedTree_of_pos hATree ha, (rndMeas_rndPrune hATree).symm ▸ ha⟩
    have hpB : ZFSet.pair e_I (rndPrune B) ∈ poset.P := (mem_randomPoset_P hκM hωκ).mpr
      ⟨e_I, he_IF, rndPrune B, (TransitiveModel.mem_powersetIn hB).mpr
        ⟨rndPrune_mem hBM, (rndPrune_isPrunedTree_of_pos hBTree hb).1.1⟩, rfl,
        he_IInj, hCovI, rndPrune_isPrunedTree_of_pos hBTree hb, (rndMeas_rndPrune hBTree).symm ▸ hb⟩
    have hComp := (randomPoset_compat_iff hκM hωκ hpA hpB heF heInj hRanI hRanI).mpr hPos
    have hPos0 := (randomPoset_compat_iff hκM hωκ hpA hpB he_IF he_IInj
      (fun _ h => h) (fun _ h => h)).mp hComp
    rw [rndPullbackTree_self he_IInj (rndPrune_isPrunedTree_of_pos hATree ha),
      rndPullbackTree_self he_IInj (rndPrune_isPrunedTree_of_pos hBTree hb)] at hPos0
    have hSub : rndPrune A ∩ rndPrune B ⊆ A ∩ B := fun s hs =>
      ZFSet.mem_inter.mpr ⟨ZFSet.sep_subset (ZFSet.mem_inter.mp hs).1,
        ZFSet.sep_subset (ZFSet.mem_inter.mp hs).2⟩
    linarith [rndMeas_mono hSub]
  · have hE : ∀ X, X ∩ (∅ : ZFSet.{u}) = ∅ := fun _ => ZFSet.ext fun _ => by simp
    rw [hE, rndMeas_empty]
  · have hE' : ∀ X, (∅ : ZFSet.{u}) ∩ X = ∅ := fun _ => ZFSet.ext fun _ => by simp
    rw [hE', rndMeas_empty]
  · have hE : ∀ X, X ∩ (∅ : ZFSet.{u}) = ∅ := fun _ => ZFSet.ext fun _ => by simp
    rw [hE, rndMeas_empty]

/-- If no extension of `p₀ = (e₀, T₀)` satisfies `rndNullAvoidB2`, then every finite intersection
`rndFinInter S₀ G N` has measure at least `rndMeas T₀ / 2`. -/
theorem rnd_avoid_nullCode_level_meas {κ e₀ T₀ e_I e Φ : ZFSet.{u}} {k m₀ : ℕ}
    (hκM : κ ∈ M) (hωκ : ZFSet.omega.{u} ⊆ κ) (hm₀Pos : 0 < m₀)
    (hp₀ : ZFSet.pair e₀ T₀ ∈ (randomPoset M κ hκM hωκ).P)
    (he_IF : e_I ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (he_IInj : IsInjection ZFSet.omega.{u} κ e_I) (hCovI : ZFSet.omega.{u} ⊆ ran e_I)
    (heF : e ∈ TransitiveModel.funsIn M ZFSet.omega.{u} κ)
    (heInj : IsInjection ZFSet.omega.{u} κ e)
    (hRan0 : ran e₀ ⊆ ran e) (hRanI : ran e_I ⊆ ran e)
    (hΦFuns : Φ ∈ TransitiveModel.funsIn M (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})
      (antichainsIn M (randomPoset M κ hκM hωκ)))
    (hNoB2 : ∀ q ∈ (randomPoset M κ hκM hωκ).P,
      (randomPoset M κ hκM hωκ).Le q (ZFSet.pair e₀ T₀) → ¬ rndNullAvoidB2 M κ hκM hωκ Φ q)
    (hkSmall : (1 : ℝ) / ((k : ℝ) + 1) < rndMeas T₀ / 4)
    (hmSmall : (1 : ℝ) / (4 * (m₀ : ℝ)) < rndMeas T₀ / 4)
    (idx : (m : ℕ) → Fin m → ℕ)
    (hIdxInj : ∀ m, Function.Injective (idx m))
    (hIdxDisj : ∀ m (r : Fin m), apply e (zfNat.{u} (idx m r)) ∉ ran e_I)
    (hIdxCompat : ∀ m n (hmn : m ≤ n) (r : Fin m), idx m r = idx n ⟨r.val,
      lt_of_lt_of_le r.isLt hmn⟩)
    (j : ℕ → ℕ) (R : (m : ℕ) → Fin (j m) → ZFSet.{u})
    (hRM : ∀ m i, R m i ∈ M) (hRPr : ∀ m i, rndIsPrunedTree (R m i))
    (hRPos : ∀ m i, 0 < rndMeas (R m i))
    (hRDisj : ∀ m a b, a ≠ b → rndMeas (R m a ∩ R m b) = 0)
    (hRDec : ∀ m i, ∀ s ∈ rndLevel (zfNat.{u} m),
      (∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        (randomPoset M κ hκM hωκ).Le (ZFSet.pair e_I (R m i)) u) ∨
      (∀ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) s),
        ¬ (randomPoset M κ hκM hωκ).Compat (ZFSet.pair e_I (R m i)) u))
    (hUMeas : ∀ m : ℕ, 1 - (1 : ℝ) / ((8 * m₀ : ℝ) * (2 : ℝ) ^ m) ≤ rndMeas (rndFinUnion (R m))) :
    let poset := randomPoset M κ hκM hωκ
    let S₀ := rndPullbackTree e₀ e T₀
    let Pat (m : ℕ) (i : Fin (j m)) : Finset (Fin m → Bool) := open Classical in
      Finset.univ.filter fun v =>
        ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
          poset.Le (ZFSet.pair e_I (R m i)) u
    let G (m : ℕ) : ZFSet.{u} :=
      rndFinUnion fun i : Fin (j m) => rndPullbackTree e_I e (R m i) ∩ rndCylTree (idx m) (Pat m i)
    ∀ N : ℕ, rndMeas T₀ / 2 ≤ rndMeas (rndFinInter S₀ G N) := by
  let poset := randomPoset M κ hκM hωκ
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  let Dom := ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨_, he₀F, _, hT₀P, h0Eq, he₀Inj, hCov₀, hPr₀, hPos₀⟩ := (mem_randomPoset_P hκM hωκ).mp hp₀
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0Eq
  have he₀M : e₀ ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he₀F).1
  have hT₀M : T₀ ∈ M := ((TransitiveModel.mem_powersetIn hB).mp hT₀P).1
  have he_IM : e_I ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp he_IF).1
  have heM : e ∈ M := ((TransitiveModel.mem_funsIn hW hκM).mp heF).1
  obtain ⟨_, hΦFunc⟩ := (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem poset)).mp hΦFuns
  let S₀ := rndPullbackTree e₀ e T₀
  have hS₀M : S₀ ∈ M := rndPullbackTree_mem he₀M heM hT₀M
  have hS₀Pr : rndIsPrunedTree S₀ := rndPullbackTree_isPrunedTree he₀Inj heInj hPr₀
  have hS₀Meas : rndMeas S₀ = rndMeas T₀ := rndMeas_rndPullbackTree he₀Inj heInj hRan0 hPr₀
  let Pat (m : ℕ) (i : Fin (j m)) : Finset (Fin m → Bool) := open Classical in
    Finset.univ.filter fun v =>
      ∃ u ∈ apply Φ (ZFSet.pair (zfNat.{u} k) (rndOfFinBool.{u} v)),
        poset.Le (ZFSet.pair e_I (R m i)) u
  let G (m : ℕ) : ZFSet.{u} :=
    rndFinUnion fun i : Fin (j m) => rndPullbackTree e_I e (R m i) ∩ rndCylTree (idx m) (Pat m i)
  have hGTree : ∀ m, rndIsTree (G m) := fun m => rndFinUnion_isTree fun i =>
    rndIsTree_inter (rndPullbackTree_isPrunedTree he_IInj heInj (hRPr m i)).1
      (rndCylTree_isTree (idx m) (Pat m i))
  dsimp only; intro N; cases N with
  | zero => dsimp only [rndFinInter]; rw [hS₀Meas]; linarith
  | succ n =>
    -- Form the product index `IdxProd = (m : Fin (n+1)) → Fin (j m)` and intersections `W σ`.
    let IdxProd := (m : Fin (n + 1)) → Fin (j m)
    let W (σ : IdxProd) : ZFSet.{u} :=
      rndFinInter rndBinSeqs.{u} (fun m =>
        if h : m < n + 1 then R m (σ ⟨m, h⟩) else rndBinSeqs.{u}) (n + 1)
    have hWM : ∀ σ : IdxProd, W σ ∈ M := fun σ => by
      have hStep : ∀ t : ℕ, rndFinInter rndBinSeqs.{u}
          (fun m => if h : m < n + 1 then R m (σ ⟨m, h⟩) else rndBinSeqs.{u}) t ∈ M := by
        intro t; induction t with
        | zero => exact hB
        | succ t ih =>
          dsimp only [rndFinInter]
          refine TransitiveModel.inter_mem ih ?_
          split_ifs
          · exact hRM _ _
          · exact hB
      exact hStep (n + 1)
    have hWTree : ∀ σ : IdxProd, rndIsTree (W σ) := fun σ =>
      rndFinInter_isTree rndBinSeqs_isPrunedTree.1 (fun m => by
        split_ifs
        · exact (hRPr _ _).1
        · exact rndBinSeqs_isPrunedTree.1) (n + 1)
    have hWSubR : ∀ (σ : IdxProd) (m : Fin (n + 1)), W σ ⊆ R m.val (σ m) := fun σ m s hs => by
      have hm := (mem_rndFinInter.mp hs).2 m.val m.isLt
      simpa only [m.isLt, ↓reduceDIte] using hm
    have hWDisj : ∀ σ₁ σ₂ : IdxProd, σ₁ ≠ σ₂ → rndMeas (W σ₁ ∩ W σ₂) = 0 := fun σ₁ σ₂ hne => by
      have hExM : ∃ m : Fin (n + 1), σ₁ m ≠ σ₂ m := by
        by_contra hAll; push Not at hAll; exact hne (funext hAll)
      obtain ⟨m, hmNe⟩ := hExM
      apply le_antisymm _ (rndMeas_nonneg _)
      have hSub : W σ₁ ∩ W σ₂ ⊆ R m.val (σ₁ m) ∩ R m.val (σ₂ m) := fun s hs =>
        ZFSet.mem_inter.mpr ⟨hWSubR σ₁ m (ZFSet.mem_inter.mp hs).1,
          hWSubR σ₂ m (ZFSet.mem_inter.mp hs).2⟩
      exact le_trans (rndMeas_mono hSub) (le_of_eq (hRDisj m.val _ _ hmNe))
    -- Union of all `W σ` equals `U_all = ⋂_{m ≤ n} U_m`, whose measure is `≥ 1 - 1 / (4 * m₀)`.
    let eProd := (Fintype.equivFin IdxProd).symm
    let jProd := Fintype.card IdxProd
    let Uall := rndFinInter rndBinSeqs.{u} (fun m => rndFinUnion (R m)) (n + 1)
    have hUallEq : Uall = rndFinUnion (fun a : Fin jProd => W (eProd a)) := by
      ext s; rw [mem_rndFinInter, mem_rndFinUnion]; constructor
      · rintro ⟨hsB, hAll⟩
        have hPick : ∀ m : Fin (n + 1), ∃ i : Fin (j m.val), s ∈ R m.val i :=
          fun m => mem_rndFinUnion.mp (hAll m.val m.isLt)
        let σ : IdxProd := fun m => Classical.choose (hPick m)
        refine ⟨eProd.symm σ, ?_⟩
        rw [Equiv.apply_symm_apply, mem_rndFinInter]
        refine ⟨hsB, fun m hm => ?_⟩
        simp only [hm, ↓reduceDIte]
        exact Classical.choose_spec (hPick ⟨m, hm⟩)
      · rintro ⟨a, ha⟩
        refine ⟨(mem_rndFinInter.mp ha).1, fun m hm =>
          mem_rndFinUnion.mpr ⟨eProd a ⟨m, hm⟩, hWSubR (eProd a) ⟨m, hm⟩ ha⟩⟩
    have hUallGe : 1 - 1 / (4 * (m₀ : ℝ)) ≤ rndMeas Uall :=
      rnd_avoid_nullCode_uall_meas hm₀Pos j R hRPr hUMeas (n + 1)
    -- Prune each positive-measure `W σ` to preserve measure under pullback.
    let Wp (a : Fin jProd) : ZFSet.{u} := rndPrune (W (eProd a))
    have hWpMeas : ∀ a, rndMeas (Wp a) = rndMeas (W (eProd a)) :=
      fun a => rndMeas_rndPrune (hWTree (eProd a))
    let PullW (a : Fin jProd) : ZFSet.{u} :=
      if 0 < rndMeas (W (eProd a)) then rndPullbackTree e_I e (Wp a) else ∅
    have hPullWTree : ∀ a, rndIsTree (PullW a) := fun a => by
      dsimp only [PullW]; split_ifs with hPos
      · exact (rndPullbackTree_isPrunedTree he_IInj heInj
          (rndPrune_isPrunedTree_of_pos (hWTree (eProd a)) hPos)).1
      · exact ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    have hPullWMeas : ∀ a, rndMeas (PullW a) = rndMeas (W (eProd a)) := fun a => by
      dsimp only [PullW]; split_ifs with hPos
      · rw [rndMeas_rndPullbackTree he_IInj heInj hRanI
          (rndPrune_isPrunedTree_of_pos (hWTree (eProd a)) hPos), hWpMeas a]
      · have h0 : rndMeas (W (eProd a)) = 0 := le_antisymm (not_lt.mp hPos) (rndMeas_nonneg _)
        rw [h0, rndMeas_empty]
    have hPullWDisj : ∀ a b : Fin jProd, a ≠ b → rndMeas (PullW a ∩ PullW b) = 0 :=
      fun a b hab => rnd_pullback_prune_disj hκM hωκ he_IF he_IInj hCovI heF heInj hRanI
        (hWM (eProd a)) (hWTree (eProd a)) (hWM (eProd b)) (hWTree (eProd b))
        (hWDisj (eProd a) (eProd b) fun h => hab (eProd.injective h))
    -- Now bound each term `rndMeas (S₀ ∩ PullW a)` against `rndFinInter S₀ G (n + 1)`.
    let FinG := rndFinInter S₀ G (n + 1)
    have hFinGTree : rndIsTree FinG := rndFinInter_isTree hS₀Pr.1 hGTree (n + 1)
    have hTermLe : ∀ a : Fin jProd,
        rndMeas (S₀ ∩ PullW a) ≤
          rndMeas (S₀ ∩ PullW a ∩ FinG) + rndMeas (W (eProd a)) * ((1 : ℝ) / ((k : ℝ) + 1)) :=
      fun a => rnd_avoid_nullCode_term_le hκM hωκ hp₀ he_IF he_IInj hCovI heF heInj hRan0 hRanI
        hΦFuns hNoB2 idx hIdxInj hIdxDisj hIdxCompat j R hRM hRPr hRPos hRDec (eProd a)
        (hWM (eProd a)) (hWTree (eProd a)) (hWSubR (eProd a)) rfl
    -- Sum `hTermLe` over all `a : Fin jProd`.
    let PU := rndFinUnion PullW
    have hPUMeas : rndMeas PU = rndMeas Uall := by
      rw [rndMeas_rndFinUnion_eq_sum hPullWTree hPullWDisj, hUallEq,
        rndMeas_rndFinUnion_eq_sum (fun a => hWTree (eProd a))
          (fun a b hab => hWDisj (eProd a) (eProd b) (fun h => hab (eProd.injective h)))]
      exact Finset.sum_congr rfl fun a _ => hPullWMeas a
    have hSumDisj : ∀ a b : Fin jProd, a ≠ b → rndMeas ((S₀ ∩ PullW a) ∩ (S₀ ∩ PullW b)) = 0 :=
      fun a b hab => le_antisymm
        (le_trans (rndMeas_mono fun s hs => ZFSet.mem_inter.mpr
          ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hs).1).2,
           (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hs).2).2⟩) (le_of_eq (hPullWDisj a b hab)))
        (rndMeas_nonneg _)
    have hSumDisjG : ∀ a b : Fin jProd, a ≠ b →
        rndMeas ((S₀ ∩ PullW a ∩ FinG) ∩ (S₀ ∩ PullW b ∩ FinG)) = 0 :=
      fun a b hab => le_antisymm
        (le_trans (rndMeas_mono fun s hs => ZFSet.mem_inter.mpr
          ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hs).1).1,
           (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hs).2).1⟩) (le_of_eq (hSumDisj a b hab)))
        (rndMeas_nonneg _)
    have hLHS : rndMeas (S₀ ∩ PU) = ∑ a : Fin jProd, rndMeas (S₀ ∩ PullW a) := by
      have hEq : S₀ ∩ PU = rndFinUnion (fun a : Fin jProd => S₀ ∩ PullW a) := by
        ext s; simp only [PU, ZFSet.mem_inter, mem_rndFinUnion]
        exact ⟨fun ⟨h1, a, h2⟩ => ⟨a, h1, h2⟩, fun ⟨a, h1, h2⟩ => ⟨h1, a, h2⟩⟩
      rw [hEq]
      exact rndMeas_rndFinUnion_eq_sum (fun a => rndIsTree_inter hS₀Pr.1 (hPullWTree a)) hSumDisj
    have hRHS1 : ∑ a : Fin jProd, rndMeas (S₀ ∩ PullW a ∩ FinG) ≤ rndMeas FinG := by
      rw [← rndMeas_rndFinUnion_eq_sum
        (fun a => rndIsTree_inter (rndIsTree_inter hS₀Pr.1 (hPullWTree a)) hFinGTree) hSumDisjG]
      exact rndMeas_mono fun s hs => by
        obtain ⟨a, ha⟩ := mem_rndFinUnion.mp hs; exact (ZFSet.mem_inter.mp ha).2
    have hRHS2 : ∑ a : Fin jProd, rndMeas (W (eProd a)) * ((1 : ℝ) / ((k : ℝ) + 1)) ≤
        1 / ((k : ℝ) + 1) := by
      rw [← Finset.sum_mul, ← rndMeas_rndFinUnion_eq_sum (fun a => hWTree (eProd a))
        (fun a b hab => hWDisj (eProd a) (eProd b) (fun h => hab (eProd.injective h))), ← hUallEq]
      have hLe1 : rndMeas Uall ≤ 1 := rndMeas_le_one Uall
      have hPos : (0 : ℝ) ≤ 1 / ((k : ℝ) + 1) := by positivity
      linarith [mul_le_mul_of_nonneg_right hLe1 hPos]
    have hSumLe : ∑ a : Fin jProd, rndMeas (S₀ ∩ PullW a) ≤
        ∑ a : Fin jProd,
          (rndMeas (S₀ ∩ PullW a ∩ FinG) + rndMeas (W (eProd a)) * ((1 : ℝ) / ((k : ℝ) + 1))) :=
      Finset.sum_le_sum fun a _ => hTermLe a
    rw [Finset.sum_add_distrib] at hSumLe
    have hS₀Inter := rndMeas_inter_ge hS₀Pr.1 (rndFinUnion_isTree hPullWTree)
    linarith

end NullCodeAvoidance

end TopologyByExample.Forcing
