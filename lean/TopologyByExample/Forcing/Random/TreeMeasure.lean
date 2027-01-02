/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Data.Finset.Max
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Random.Levels
public import TopologyByExample.Forcing.Sequence.BinaryAll
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.TypeStar
import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The measure of a binary tree

The measure of a tree is the limit of the proportions of nodes on its levels. Removing the nodes
without arbitrarily long extensions does not change it.

This file was written by Gemini (Google's AI model) under the direction of David R. MacIver.
The comparison by injections is from the proof of property (K) by Gemini and Claude
(Anthropic's AI model) under the direction of David R. MacIver. Codex (OpenAI's AI model)
combined the results under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section RandomForcingTrees

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Prefix-closed binary tree predicate (`T ⊆ 2^{<ω}`, closed under prefixes). -/
def rndIsTree (T : ZFSet.{u}) : Prop :=
  T ⊆ rndBinSeqs.{u} ∧
  ∀ s ∈ T, ∀ m ∈ ZFSet.omega.{u}, m ⊆ dom s → restrict s m ∈ T

/-- Pruned binary tree predicate (`∅ ∈ T`, prefix-closed, every node has a child in `T`). -/
def rndIsPrunedTree (T : ZFSet.{u}) : Prop :=
  rndIsTree T ∧
  ∅ ∈ T ∧
  ∀ s ∈ T, ∃ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom s) b) s ∈ T

/-- Rational level-`n` density `|T ∩ 2^n| / 2^n : ℝ` of a subset `T ⊆ 2^{<ω}`. -/
def rndDensity (T : ZFSet.{u}) (n : ℕ) : ℝ :=
  ((rndLevelSet T n).card : ℝ) / ((2 : ℝ) ^ n)

/-- Real-valued Haar measure `μ(T) = ⨅ n, |T ∩ 2^n| / 2^n` of a binary tree `T`. -/
def rndMeas (T : ZFSet.{u}) : ℝ :=
  ⨅ n : ℕ, rndDensity T n

theorem rndDensity_nonneg (T : ZFSet.{u}) (n : ℕ) : 0 ≤ rndDensity T n :=
  div_nonneg (Nat.cast_nonneg _) (by positivity)

theorem rndDensity_le_one (T : ZFSet.{u}) (n : ℕ) : rndDensity T n ≤ 1 := by
  unfold rndDensity
  rw [div_le_one (by positivity)]
  have h : (rndLevelSet T n).card ≤ Fintype.card (Fin n → Bool) := Finset.card_le_univ _
  have h2 : Fintype.card (Fin n → Bool) = 2 ^ n := by simp only [Fintype.card_pi,
      Fintype.card_bool, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  exact_mod_cast h2 ▸ h

private theorem rndDensity_antitone_succ {T : ZFSet.{u}} (hT : rndIsTree T) (n : ℕ) :
    rndDensity T (n + 1) ≤ rndDensity T n := by
  unfold rndDensity
  have hPow : (2 : ℝ) ^ (n + 1) = (2 : ℝ) ^ n * 2 := pow_succ (2 : ℝ) n
  rw [hPow, div_le_div_iff₀ (by positivity) (by positivity)]
  suffices hNat : (rndLevelSet T (n + 1)).card ≤ 2 * (rndLevelSet T n).card by
    have : ((rndLevelSet T (n + 1)).card : ℝ) ≤ 2 * ((rndLevelSet T n).card : ℝ) := by
      exact_mod_cast hNat
    nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]
  let proj : (Fin (n + 1) → Bool) → (Fin n → Bool) × Bool :=
    fun v => (fun i => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, v ⟨n, Nat.lt_succ_self n⟩)
  have hProjInj : Function.Injective proj := fun v₁ v₂ hEq => by
    funext i
    rcases Nat.lt_succ_iff_lt_or_eq.mp i.isLt with hlt | heq
    · exact congrFun (Prod.mk.inj hEq).1 ⟨i.val, hlt⟩
    · have hi : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext heq
      rw [hi]; exact (Prod.mk.inj hEq).2
  have hSub : (rndLevelSet T (n + 1)).image proj ⊆
      rndLevelSet T n ×ˢ (Finset.univ : Finset Bool) := by
    intro p hp
    obtain ⟨v, hv, rfl⟩ := Finset.mem_image.mp hp
    rw [Finset.mem_product]
    refine ⟨mem_rndLevelSet.mpr ?_, Finset.mem_univ _⟩
    have hvT := mem_rndLevelSet.mp hv
    have hDom : dom (rndOfFinBool.{u} v) = zfNat.{u} (n + 1) :=
      dom_eq_of_isFunc (rndOfFinBool_isFunc v)
    have hRes := hT.2 _ hvT (zfNat n) (zfNat_mem_omega n)
      (hDom ▸ fun z hz => ZFSet.mem_insert_of_mem _ hz)
    rwa [rndOfFinBool_restrict (Nat.le_succ n) v] at hRes
  calc (rndLevelSet T (n + 1)).card
      = ((rndLevelSet T (n + 1)).image proj).card :=
        (Finset.card_image_of_injective _ hProjInj).symm
    _ ≤ (rndLevelSet T n ×ˢ (Finset.univ : Finset Bool)).card := Finset.card_le_card hSub
    _ = (rndLevelSet T n).card * 2 := by simp only [Fintype.univ_bool, Finset.card_product,
        Finset.mem_singleton, Bool.true_eq_false, not_false_eq_true, Finset.card_insert_of_notMem,
        Finset.card_singleton, Nat.reduceAdd]
    _ = 2 * (rndLevelSet T n).card := Nat.mul_comm _ _

theorem rndDensity_antitone {T : ZFSet.{u}} (hT : rndIsTree T) {m n : ℕ} (hmn : m ≤ n) :
    rndDensity T n ≤ rndDensity T m := by
  induction n with
  | zero => rw [Nat.le_zero.mp hmn]
  | succ k ih =>
    rcases Nat.eq_or_lt_of_le hmn with rfl | hlt
    · exact le_rfl
    · exact le_trans (rndDensity_antitone_succ hT k) (ih (Nat.lt_succ_iff.mp hlt))

theorem rndMeas_nonneg (T : ZFSet.{u}) : 0 ≤ rndMeas T :=
  Real.iInf_nonneg (rndDensity_nonneg T)

theorem rndMeas_le_density (T : ZFSet.{u}) (n : ℕ) : rndMeas T ≤ rndDensity T n :=
  ciInf_le ⟨0, fun _ ⟨m, hm⟩ => hm ▸ rndDensity_nonneg T m⟩ n

theorem le_rndMeas_iff {T : ZFSet.{u}} {r : ℝ} :
    r ≤ rndMeas T ↔ ∀ n : ℕ, r ≤ rndDensity T n :=
  le_ciInf_iff ⟨0, fun _ ⟨m, hm⟩ => hm ▸ rndDensity_nonneg T m⟩

/-- A tree `T` has measure at least `1 / (k + 1)` if and only if the `n`-th level of the full binary
tree embeds in `k + 1` copies of the `n`-th level of `T`, for all `n`. -/
theorem le_rndMeas_iff_hasInjectionIn {T : ZFSet.{u}} (hT : T ∈ M) (k : ℕ) :
    (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T ↔ ∀ n ∈ ZFSet.omega.{u}, HasInjectionIn M (rndLevel n)
      (ZFSet.prod (insert (zfNat k) (zfNat k)) (T ∩ rndLevel n)) := by
  rw [le_rndMeas_iff, forall_mem_omega]
  refine forall_congr' fun n ↦ ?_
  rw [show insert (zfNat.{u} k) (zfNat k) = zfNat (k + 1) from rfl, rnd_level_inj_iff hT k n,
    rndDensity, div_le_div_iff₀ (by positivity) (by positivity), ← Nat.cast_le (α := ℝ)]
  push_cast
  constructor <;> intro h <;> linarith

theorem exists_rndDensity_lt {T : ZFSet.{u}} {r : ℝ} (hr : rndMeas T < r) :
    ∃ n : ℕ, rndDensity T n < r := by
  by_contra hAll; push Not at hAll
  exact not_lt_of_ge (le_rndMeas_iff.mpr hAll) hr

theorem rndMeas_mono {A B : ZFSet.{u}} (hSub : A ⊆ B) : rndMeas A ≤ rndMeas B :=
  le_rndMeas_iff.mpr fun n => le_trans (rndMeas_le_density A n) (by
    unfold rndDensity rndLevelSet
    gcongr)

theorem rndMeas_pos_iff (T : ZFSet.{u}) :
    0 < rndMeas T ↔ ∃ k : ℕ, ∀ n : ℕ, 2 ^ n ≤ (k + 1) * (rndLevelSet T n).card := by
  constructor
  · intro hPos
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / rndMeas T)
    refine ⟨k, fun n => ?_⟩
    have h1 : (1 : ℝ) / ((k : ℝ) + 1) ≤ rndDensity T n := by
      have h2 : (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas T := by
        rw [div_le_iff₀ (by positivity)]
        have h3 : (1 : ℝ) < (k : ℝ) * rndMeas T := (div_lt_iff₀ hPos).mp hk
        nlinarith
      exact le_trans h2 (rndMeas_le_density T n)
    unfold rndDensity at h1
    rw [div_le_div_iff₀ (by positivity) (by positivity)] at h1
    have h2 : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
      push_cast; linarith
    exact_mod_cast h2
  · rintro ⟨k, hk⟩
    have hPos : (0 : ℝ) < (1 : ℝ) / ((k : ℝ) + 1) := by positivity
    refine lt_of_lt_of_le hPos (le_rndMeas_iff.mpr fun n => ?_)
    unfold rndDensity
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    have h2 : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
      exact_mod_cast hk n
    push_cast at h2; linarith

/-- Pruning a prefix-closed binary tree `A`: keeps nodes with arbitrarily long extensions in `A`. -/
def rndPrune (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∀ N ∈ ZFSet.omega.{u}, ∃ t ∈ A, N ⊆ dom t ∧ s ⊆ t) A

theorem rndPrune_mem {A : ZFSet.{u}} (hAM : A ∈ M) : rndPrune A ∈ M := by
  unfold rndPrune
  exact TransitiveModel.sep_mem_of_definable (by zfdef) hAM

private theorem rndPrune_isTree {A : ZFSet.{u}} (hA : rndIsTree A) : rndIsTree (rndPrune A) := by
  refine ⟨fun s hs => hA.1 (ZFSet.sep_subset hs), fun s hs m hmW hms => ?_⟩
  obtain ⟨hsA, hsExt⟩ := ZFSet.mem_sep.mp hs
  refine ZFSet.mem_sep.mpr ⟨hA.2 s hsA m hmW hms, fun N hNW => ?_⟩
  obtain ⟨t, htA, hNt, hst⟩ := hsExt N hNW
  exact ⟨t, htA, hNt, fun z hz => hst (mem_restrict.mp hz).1⟩

private theorem rndPrune_pruned {A : ZFSet.{u}} (hA : rndIsTree A) :
    ∀ s ∈ rndPrune A, ∃ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom s) b) s ∈ rndPrune A := by
  intro s hs
  obtain ⟨hsA, hsExt⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp (hA.1 hsA)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hDomS : dom s = zfNat.{u} n := dom_eq_of_isFunc hsF
  rw [hDomS]
  by_contra hNo; push Not at hNo
  -- Neither `s^0` nor `s^1` has arbitrarily long extensions in `A`, so `s` stops at finite height.
  have hStop : ∀ b : Fin 2, ∃ M_b : ℕ, ∀ t ∈ A, zfNat.{u} M_b ⊆ dom t →
      ¬ (insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} b.val)) s ⊆ t) := by
    intro b
    have hb2 : zfNat.{u} b.val ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr b.isLt
    have hNot := hNo (zfNat b.val) hb2
    by_contra hAll; push Not at hAll
    apply hNot
    have hExtInA : insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} b.val)) s ∈ A := by
      obtain ⟨t, htA, hNt, hSub⟩ := hAll (n + 1)
      have htRes := hA.2 t htA (zfNat (n + 1)) (zfNat_mem_omega (n + 1)) hNt
      have hEq : restrict t (zfNat.{u} (n + 1)) =
          insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} b.val)) s := by
        obtain ⟨mt, _, htF⟩ := mem_finSeqs.mp (hA.1 htA)
        ext pr; rw [mem_restrict, ZFSet.mem_insert_iff]; constructor
        · rintro ⟨hprt, x, hx, y, rfl⟩
          rcases ZFSet.mem_insert_iff.mp hx with rfl | hxn
          · left; congr 1
            exact (isFunction_of_isFunc htF).2 _ y _ hprt (hSub (ZFSet.mem_insert _ _))
          · right
            obtain ⟨y', hxy', _⟩ := hsF.2 x hxn
            rw [(isFunction_of_isFunc htF).2 x y y' hprt (hSub (ZFSet.mem_insert_of_mem _ hxy'))]
            exact hxy'
        · rintro (rfl | hprs)
          · exact ⟨hSub (ZFSet.mem_insert _ _), zfNat n, ZFSet.mem_insert _ _, zfNat b.val, rfl⟩
          · obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
            exact ⟨hSub (ZFSet.mem_insert_of_mem _ hprs), x, ZFSet.mem_insert_of_mem _ hx, y, rfl⟩
      exact hEq ▸ htRes
    refine ZFSet.mem_sep.mpr ⟨hExtInA, fun N hNW => ?_⟩
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hNW
    exact hAll nv
  obtain ⟨M0, hM0⟩ := hStop ⟨0, by omega⟩
  obtain ⟨M1, hM1⟩ := hStop ⟨1, by omega⟩
  let M_max := max (max M0 M1) (n + 1)
  obtain ⟨t, htA, hMt, hst⟩ := hsExt (zfNat M_max) (zfNat_mem_omega M_max)
  obtain ⟨mt, hmtW, htF⟩ := mem_finSeqs.mp (hA.1 htA)
  have hDomT : dom t = mt := dom_eq_of_isFunc htF
  have hnDomT : zfNat.{u} n ∈ mt :=
    hDomT ▸ hMt (zfNat_mem_iff.mpr (by omega : n < M_max))
  obtain ⟨b, hnb, _⟩ := htF.2 (zfNat n) hnDomT
  obtain ⟨bv, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (ZFSet.pair_mem_prod.mp (htF.1 hnb)).2)
  have hbv : bv < 2 := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (htF.1 hnb)).2
  have hSubT : insert (ZFSet.pair (zfNat.{u} n) (zfNat.{u} bv)) s ⊆ t := fun z hz =>
    (ZFSet.mem_insert_iff.mp hz).elim (fun h => h ▸ hnb) (fun h => hst h)
  rcases (by omega : bv = 0 ∨ bv = 1) with rfl | rfl
  · exact hM0 t htA (fun z hz => hMt (by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega M0) hz)
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega))) hSubT
  · exact hM1 t htA (fun z hz => hMt (by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega M1) hz)
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega))) hSubT

/-- Pruning preserves exact Haar measure: `rndMeas (rndPrune A) = rndMeas A`. -/
theorem rndMeas_rndPrune {A : ZFSet.{u}} (hA : rndIsTree A) :
    rndMeas (rndPrune A) = rndMeas A := by
  refine le_antisymm (rndMeas_mono ZFSet.sep_subset) (le_rndMeas_iff.mpr fun n => ?_)
  -- Every `v ∈ (A ∩ 2^n) \ (rndPrune A ∩ 2^n)` fails at some finite height `N_v`.
  let Bad : Finset (Fin n → Bool) := rndLevelSet A n \ rndLevelSet (rndPrune A) n
  have hBound : ∀ v ∈ Bad, ∃ N : ℕ, ∀ t ∈ A, zfNat.{u} N ⊆ dom t → ¬ (rndOfFinBool.{u} v ⊆ t) := by
    intro v hv
    obtain ⟨hvA, hvNot⟩ := Finset.mem_sdiff.mp hv
    have hvA' := mem_rndLevelSet.mp hvA
    have hvNot' : rndOfFinBool.{u} v ∉ rndPrune A := fun h => hvNot (mem_rndLevelSet.mpr h)
    simp only [rndPrune, ZFSet.mem_sep, not_and, not_forall, not_exists] at hvNot'
    obtain ⟨NW, hNW, hNo⟩ := hvNot' hvA'
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hNW
    exact ⟨N, fun t htA hNt hSub => hNo t htA hNt hSub⟩
  let N_of : (Fin n → Bool) → ℕ := fun v =>
    open Classical in if h : v ∈ Bad then Classical.choose (hBound v h) else 0
  let M_max := max n (Bad.sup N_of)
  have hDensLe : rndDensity A M_max ≤ rndDensity (rndPrune A) n := by
    unfold rndDensity
    have hPow : (2 : ℝ) ^ M_max = (2 : ℝ) ^ n * (2 : ℝ) ^ (M_max - n) := by
      rw [← pow_add, Nat.add_sub_of_le (le_max_left _ _)]
    rw [hPow, div_le_div_iff₀ (by positivity) (by positivity)]
    suffices hNat : (rndLevelSet A M_max).card ≤
        (rndLevelSet (rndPrune A) n).card * 2 ^ (M_max - n) by
      have : ((rndLevelSet A M_max).card : ℝ) ≤
          ((rndLevelSet (rndPrune A) n).card : ℝ) * ((2 : ℝ) ^ (M_max - n)) := by
        exact_mod_cast hNat
      nlinarith [show (0 : ℝ) < (2 : ℝ) ^ n by positivity]
    let split : (Fin M_max → Bool) → (Fin n → Bool) × (Fin (M_max - n) → Bool) :=
      fun w => (fun i => w ⟨i.val, lt_of_lt_of_le i.isLt (le_max_left _ _)⟩,
                fun j => w ⟨n + j.val, by omega⟩)
    have hSplitInj : Function.Injective split := fun w₁ w₂ hEq => by
      funext i
      by_cases hi : i.val < n
      · exact congrFun (Prod.mk.inj hEq).1 ⟨i.val, hi⟩
      · have h2 := congrFun (Prod.mk.inj hEq).2 ⟨i.val - n, by omega⟩
        have hIdx : (⟨n + (i.val - n), by omega⟩ : Fin M_max) = i :=
          Fin.ext (show n + (i.val - n) = i.val by omega)
        simpa only [hIdx] using h2
    have hSub : (rndLevelSet A M_max).image split ⊆
        rndLevelSet (rndPrune A) n ×ˢ (Finset.univ : Finset (Fin (M_max - n) → Bool)) := by
      intro p hp
      obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hp
      rw [Finset.mem_product]
      refine ⟨?_, Finset.mem_univ _⟩
      have hwA := mem_rndLevelSet.mp hw
      have hDomW : dom (rndOfFinBool.{u} w) = zfNat.{u} M_max :=
        dom_eq_of_isFunc (rndOfFinBool_isFunc w)
      let v : Fin n → Bool := fun i => w ⟨i.val, lt_of_lt_of_le i.isLt (le_max_left _ _)⟩
      have hvEq : restrict (rndOfFinBool.{u} w) (zfNat.{u} n) = rndOfFinBool.{u} v :=
        rndOfFinBool_restrict (le_max_left _ _) w
      have hvA : v ∈ rndLevelSet A n := mem_rndLevelSet.mpr (hvEq ▸ hA.2 _ hwA (zfNat n)
        (zfNat_mem_omega n) (hDomW ▸ fun z hz => by
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hz)
          exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) (le_max_left _ _))))
      by_contra hvNot
      have hvBad : v ∈ Bad := Finset.mem_sdiff.mpr ⟨hvA, hvNot⟩
      have hNvLe : N_of v ≤ M_max := le_trans (Finset.le_sup (f := N_of) hvBad) (le_max_right _ _)
      have hSpec := Classical.choose_spec (hBound v hvBad)
      have hNofEq : N_of v = Classical.choose (hBound v hvBad) := by
        open Classical in simp only [N_of, hvBad, ↓reduceDIte]
      rw [← hNofEq] at hSpec
      exact hSpec _ hwA (hDomW ▸ fun z hz => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _) hz)
        exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hz) hNvLe))
        (hvEq ▸ fun z hz => (mem_restrict.mp hz).1)
    calc (rndLevelSet A M_max).card
        = ((rndLevelSet A M_max).image split).card :=
          (Finset.card_image_of_injective _ hSplitInj).symm
      _ ≤ (rndLevelSet (rndPrune A) n ×ˢ
            (Finset.univ : Finset (Fin (M_max - n) → Bool))).card := Finset.card_le_card hSub
      _ = (rndLevelSet (rndPrune A) n).card * 2 ^ (M_max - n) := by simp only [Finset.card_product,
          Finset.card_univ, Fintype.card_pi, Fintype.card_bool, Finset.prod_const, Fintype.card_fin]
  exact le_trans (rndMeas_le_density A M_max) hDensLe

theorem rndPrune_isPrunedTree_of_pos {A : ZFSet.{u}} (hA : rndIsTree A)
    (hPos : 0 < rndMeas A) : rndIsPrunedTree (rndPrune A) := by
  refine ⟨rndPrune_isTree hA, ?_, rndPrune_pruned hA⟩
  have hPos' : 0 < rndMeas (rndPrune A) := (rndMeas_rndPrune hA).symm ▸ hPos
  have hD0 : 0 < rndDensity (rndPrune A) 0 := lt_of_lt_of_le hPos' (rndMeas_le_density _ 0)
  unfold rndDensity at hD0
  have hCardPos : 0 < (rndLevelSet (rndPrune A) 0).card := by
    have : (0 : ℝ) < ((rndLevelSet (rndPrune A) 0).card : ℝ) := by simpa only [Nat.cast_pos,
        Finset.card_pos, pow_zero, div_one] using hD0
    exact_mod_cast this
  obtain ⟨v, hv⟩ := Finset.card_pos.mp hCardPos
  exact mem_rndLevelSet.mp hv

end RandomForcingTrees

end TopologyByExample.Forcing
