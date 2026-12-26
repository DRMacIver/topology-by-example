/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Spec
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Examples.RandomModel
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.FSRandom.TreeSpec
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Stage Random Reals and Cylinder Measure in FS-Iterated Random Forcing

This module develops cylinder trees, finite-level measure additivity, the Lebesgue density-point
lemma (`fsRnd_exists_dense_cyl`), and the stage-`α` generic random reals `fsRndReal` for the
length-`ω₂` finite-support iteration of single-real random forcing constructed in
`TopologyByExample.Forcing.FSRandom.Spec`.

## Main definitions and results

* `fsRndCylTree`, `fsRndMeas_fsRndCylTree`, `fsRndMeas_inter_cyl_sum`,
  `fsRnd_exists_dense_cyl`, `fsRndMeas_inter_ge_sub`: basic cylinder trees and measure identities.
* `fsRndBitTree`, `fsRndConstName`, `exists_fsRndBitIdx`: ground-model name indices `bitIdx` for
  single-bit cylinder trees across all stages `α ∈ ω₂^M`.
* `fsRndReal`: the stage-`α` generic random real `r_α ∈ 2^ω ∩ M[G_{α+1}]`.
* `fsRndReal_mem_cantorRealsIn`, `fsRndReal_inTreeBody_of_mem_H`, `fsRndReal_avoids_nullCode`,
  `fsRndReal_not_mem_stage`, `fsRndReal_inj_aleph2`: every `r_α` is a fresh random real over
  `M[G_α]` avoiding every Borel null code in `M[G_α]`, and `α ↦ r_α` injects `ω₂^M` into
  `2^ω` in `M[G]`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

section FSRandomReal

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Cylinder Trees, Measure Additivity, and Density Points -/

/-- Basic cylinder tree in `2^{<ω}` determined by a finite binary sequence `s`. -/
def fsRndCylTree (s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => t ⊆ s ∨ s ⊆ t) rndBinSeqs.{u}

/-- `fsRndCylTree s` belongs to any transitive model containing `s`. -/
theorem fsRndCylTree_mem {s : ZFSet.{u}} (hsM : s ∈ M) : fsRndCylTree s ∈ M := by
  have hD1 := ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)).toDefinable1 (M := M) [s]
    (by simp [hsM])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) rndBinSeqs_mem

/-- Helper: every `t ∈ rndBinSeqs` with `t ⊆ s` or `s ⊆ t` extends in `fsRndCylTree s`. -/
private theorem fsRndCylTree_extend {s t : ZFSet.{u}} (hsB : s ∈ rndBinSeqs.{u})
    (htB : t ∈ rndBinSeqs.{u}) (hCmp : t ⊆ s ∨ s ⊆ t) :
    ∃ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom t) b) t ∈ fsRndCylTree s := by
  obtain ⟨mW, hmW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
  obtain ⟨nW, hnW, htF⟩ := mem_finSeqs.mp htB
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  have hDomS : dom s = zfNat.{u} m := dom_eq_of_isFunc hsF
  have hDomT : dom t = zfNat.{u} n := dom_eq_of_isFunc htF
  rcases hCmp with hts | hst
  · by_cases hnm : n < m
    · have hnS : zfNat.{u} n ∈ zfNat.{u} m := zfNat_mem_iff.mpr hnm
      obtain ⟨b, hnb, _⟩ := hsF.2 (zfNat n) hnS
      have hb2 : b ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hsF.1 hnb)).2
      refine ⟨b, hb2, ZFSet.mem_sep.mpr ⟨extend_mem_rndBinSeqs htB hb2, Or.inl fun z hz => ?_⟩⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzt
      · exact hDomT.symm ▸ hnb
      · exact hts hzt
    · have hmn : m ≤ n := Nat.le_of_not_lt hnm
      have hst' : s = t := ZFSet.ext fun z => ⟨fun hz => by
          obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
          have hxN : x ∈ zfNat.{u} n := by
            obtain ⟨i, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hx)
            exact zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hx) hmn)
          obtain ⟨b', hxb', _⟩ := htF.2 x hxN
          have hbEq := (isFunction_of_isFunc hsF).2 x b b' hz (hts hxb')
          exact hbEq ▸ hxb',
        fun hz => hts hz⟩
      have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zero_mem_two
      refine ⟨∅, h02, ZFSet.mem_sep.mpr ⟨extend_mem_rndBinSeqs htB h02, Or.inr ?_⟩⟩
      rw [hst']; exact fun _ hz => ZFSet.mem_insert_of_mem _ hz
  · have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zero_mem_two
    refine ⟨∅, h02, ZFSet.mem_sep.mpr ⟨extend_mem_rndBinSeqs htB h02, Or.inr ?_⟩⟩
    exact fun _ hz => ZFSet.mem_insert_of_mem _ (hst hz)

/-- Every basic cylinder `fsRndCylTree s` (`s ∈ rndBinSeqs`) is a pruned binary tree. -/
theorem fsRndCylTree_isPrunedTree {s : ZFSet.{u}} (hsB : s ∈ rndBinSeqs.{u}) :
    rndIsPrunedTree (fsRndCylTree s) := by
  refine ⟨⟨ZFSet.sep_subset, fun t ht kW hkW hkt => ?_⟩,
    ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.2.1, Or.inl (ZFSet.empty_subset s)⟩, fun t ht => ?_⟩
  · obtain ⟨htB, hCmp⟩ := ZFSet.mem_sep.mp ht
    have huB : restrict t kW ∈ rndBinSeqs.{u} :=
      rndBinSeqs_isPrunedTree.1.2 t htB kW hkW hkt
    have hut : restrict t kW ⊆ t := fun _ hz => (mem_restrict.mp hz).1
    rcases hCmp with hts | hst
    · exact ZFSet.mem_sep.mpr ⟨huB, Or.inl fun _ hz => hts (hut hz)⟩
    · obtain ⟨mW, hmW, hsF⟩ := mem_finSeqs.mp hsB
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
      obtain ⟨nW, hnW, htF⟩ := mem_finSeqs.mp htB
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
      obtain ⟨kW', _, huF⟩ := mem_finSeqs.mp huB
      have hDomU : dom (restrict t (zfNat.{u} k)) = zfNat.{u} k := by
        rw [dom_restrict]; exact ZFSet.ext fun x =>
          ⟨fun hx => (ZFSet.mem_inter.mp hx).2, fun hx => ZFSet.mem_inter.mpr ⟨hkt hx, hx⟩⟩
      have hkEq : kW' = zfNat.{u} k := (dom_eq_of_isFunc huF).symm.trans hDomU
      subst hkEq
      refine ZFSet.mem_sep.mpr ⟨huB, ?_⟩
      by_cases hkm : k ≤ m
      · left; intro z hz
        obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp (huF.1 hz)
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx)
        have hxM : zfNat.{u} i ∈ zfNat.{u} m :=
          zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hx) hkm)
        obtain ⟨b', hxb', _⟩ := hsF.2 (zfNat i) hxM
        have hbEq := (isFunction_of_isFunc htF).2 _ b b' (hut hz) (hst hxb')
        exact hbEq ▸ hxb'
      · right; intro z hz
        obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hx)
        have hxK : zfNat.{u} i ∈ zfNat.{u} k :=
          zfNat_mem_iff.mpr (lt_of_lt_of_le (zfNat_mem_iff.mp hx) (Nat.le_of_not_le hkm))
        obtain ⟨b', hxb', _⟩ := huF.2 (zfNat i) hxK
        have hbEq := (isFunction_of_isFunc htF).2 _ b b' (hst hz) (hut hxb')
        exact hbEq ▸ hxb'
  · obtain ⟨htB, hCmp⟩ := ZFSet.mem_sep.mp ht
    exact fsRndCylTree_extend hsB htB hCmp

/-- Helper: for `m ≤ k` and `v : Fin m → Bool`, `w : Fin k → Bool` belongs to
`rndLevelSet (fsRndCylTree (rndOfFinBool v)) k` iff `w` extends `v`. -/
private theorem mem_rndLevelSet_cyl_iff {m k : ℕ} (hmk : m ≤ k) (v : Fin m → Bool)
    (w : Fin k → Bool) :
    w ∈ rndLevelSet (fsRndCylTree (rndOfFinBool.{u} v)) k ↔
      ∀ i : Fin m, w ⟨i.val, lt_of_lt_of_le i.isLt hmk⟩ = v i := by
  rw [mem_rndLevelSet, fsRndCylTree, ZFSet.mem_sep]
  have hwB : rndOfFinBool.{u} w ∈ rndBinSeqs.{u} :=
    (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel w)).1
  simp only [hwB, true_and]
  constructor
  · rintro (hws | hsv) i
    · have hMem : ZFSet.pair (zfNat.{u} i.val)
          (if w ⟨i.val, lt_of_lt_of_le i.isLt hmk⟩ then zfNat.{u} 1 else ∅) ∈ rndOfFinBool.{u} v :=
        hws ((pair_mem_rndOfFinBool_iff w _ _).mpr ⟨⟨i.val, lt_of_lt_of_le i.isLt hmk⟩, rfl, rfl⟩)
      obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hMem
      have hji : j = i := Fin.ext (zfNat_injective hj.symm)
      subst hji
      cases hw : w ⟨j.val, lt_of_lt_of_le j.isLt hmk⟩ <;> cases hv : v j
      · rfl
      · rw [hw, hv] at hb; simp only [Bool.false_eq_true, ↓reduceIte] at hb
        exact (zfNat_zero_ne_zfNat_one hb).elim
      · rw [hw, hv] at hb; simp only [Bool.false_eq_true, ↓reduceIte] at hb
        exact (zfNat_zero_ne_zfNat_one hb.symm).elim
      · rfl
    · have hMem : ZFSet.pair (zfNat.{u} i.val) (if v i then zfNat.{u} 1 else ∅) ∈
          rndOfFinBool.{u} w :=
        hsv ((pair_mem_rndOfFinBool_iff v _ _).mpr ⟨i, rfl, rfl⟩)
      obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hMem
      have hji : j = ⟨i.val, lt_of_lt_of_le i.isLt hmk⟩ := Fin.ext (zfNat_injective hj.symm)
      subst hji
      cases hw : w ⟨i.val, lt_of_lt_of_le i.isLt hmk⟩ <;> cases hv : v i
      · rfl
      · rw [hw, hv] at hb; simp only [Bool.false_eq_true, ↓reduceIte] at hb
        exact (zfNat_zero_ne_zfNat_one hb.symm).elim
      · rw [hw, hv] at hb; simp only [Bool.false_eq_true, ↓reduceIte] at hb
        exact (zfNat_zero_ne_zfNat_one hb).elim
      · rfl
  · intro hExt
    right; intro pr hpr
    obtain ⟨x, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc v).1 hpr)
    obtain ⟨i, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff v _ _).mp hpr
    exact (pair_mem_rndOfFinBool_iff w _ _).mpr
      ⟨⟨i.val, lt_of_lt_of_le i.isLt hmk⟩, rfl, by rw [hExt i]⟩

/-- The measure of a basic cylinder `fsRndCylTree s` of length `n` is `1 / 2 ^ n`. -/
theorem fsRndMeas_fsRndCylTree {n : ℕ} {s : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n)) :
    fsRndMeas (fsRndCylTree s) = 1 / (2 : ℝ) ^ n := by
  obtain ⟨hsB, hDom⟩ := ZFSet.mem_sep.mp hs
  obtain ⟨mW, hmW, hsF⟩ := mem_finSeqs.mp hsB
  have hEqM : mW = zfNat.{u} n := (dom_eq_of_isFunc hsF).symm.trans hDom
  subst hEqM
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool hsF
  rw [fsRndMeas_eq_rndMeas]
  have hDens : ∀ k ≥ n, rndDensity (fsRndCylTree (rndOfFinBool.{u} v)) k = 1 / (2 : ℝ) ^ n := by
    intro k hnk
    let e : (Fin (k - n) → Bool) ↪ (Fin k → Bool) :=
      ⟨fun u i => if h : i.val < n then v ⟨i.val, h⟩ else u ⟨i.val - n, by omega⟩, fun u₁ u₂ h => by
        funext j
        have hj := congr_fun h ⟨n + j.val, by omega⟩
        simp only [Nat.not_lt.mpr (Nat.le_add_right n j.val), ↓reduceDIte,
          Nat.add_sub_cancel_left] at hj
        exact hj⟩
    have hMap : rndLevelSet (fsRndCylTree (rndOfFinBool.{u} v)) k = Finset.univ.map e := by
      ext w
      rw [mem_rndLevelSet_cyl_iff hnk, Finset.mem_map]
      constructor
      · intro hw
        refine ⟨fun j => w ⟨n + j.val, by omega⟩, Finset.mem_univ _, ?_⟩
        funext i; change (if h : i.val < n then v ⟨i.val, h⟩ else w ⟨n + (i.val - n), _⟩) = w i
        split_ifs with hi
        · exact (hw ⟨i.val, hi⟩).symm
        · congr 1; apply Fin.ext; dsimp only; omega
      · rintro ⟨u, _, rfl⟩ i
        change (if h : i.val < n then v ⟨i.val, h⟩ else u ⟨i.val - n, _⟩) = v i
        simp only [i.isLt, ↓reduceDIte]
    unfold rndDensity
    rw [hMap, Finset.card_map, Finset.card_univ, Fintype.card_fun, Fintype.card_bool,
      Fintype.card_fin]
    have hPow : (2 : ℝ) ^ k = (2 : ℝ) ^ (k - n) * (2 : ℝ) ^ n := by
      rw [← pow_add, Nat.sub_add_cancel hnk]
    push_cast; rw [hPow]
    field_simp
  have hTree : rndIsTree (fsRndCylTree (rndOfFinBool.{u} v)) :=
    (fsRndCylTree_isPrunedTree hsB).1
  apply le_antisymm
  · exact (rndMeas_le_density _ n).trans (hDens n le_rfl).le
  · rw [le_rndMeas_iff]; intro k
    by_cases hnk : n ≤ k
    · exact (hDens k hnk).ge
    · exact (hDens n le_rfl).ge.trans (rndDensity_antitone hTree (Nat.le_of_not_le hnk))

/-- Every basic cylinder tree `fsRndCylTree s` (`s ∈ rndBinSeqs`) has positive measure. -/
theorem fsRndMeas_fsRndCylTree_pos {s : ZFSet.{u}} (hsB : s ∈ rndBinSeqs.{u}) :
    0 < fsRndMeas (fsRndCylTree s) := by
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  rw [fsRndMeas_fsRndCylTree (ZFSet.mem_sep.mpr ⟨hsB, dom_eq_of_isFunc hsF⟩)]
  positivity

/-- Finite additivity of tree measure across level-`n` cylinders:
`fsRndMeas T = ∑ v : Fin n → Bool, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool v))`. -/
private theorem fsRndMeas_inter_cyl_sum {T : ZFSet.{u}} (hT : rndIsTree T) (n : ℕ) :
    fsRndMeas T = ∑ v : Fin n → Bool, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) := by
  simp_rw [fsRndMeas_eq_rndMeas]
  have hDensEq : ∀ k ≥ n,
      (∑ v : Fin n → Bool, rndDensity (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) k) =
        rndDensity T k := by
    intro k hnk
    unfold rndDensity
    rw [← Finset.sum_div]
    congr 1
    have hPart : (rndLevelSet T k).card =
        ∑ v : Fin n → Bool, (rndLevelSet (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) k).card := by
      rw [← Finset.card_biUnion]
      · congr 1; ext w
        simp only [Finset.mem_biUnion, Finset.mem_univ, true_and, mem_rndLevelSet, ZFSet.mem_inter]
        constructor
        · intro hwT
          refine ⟨fun i => w ⟨i.val, lt_of_lt_of_le i.isLt hnk⟩, hwT, ?_⟩
          exact (mem_rndLevelSet).mp ((mem_rndLevelSet_cyl_iff hnk _ w).mpr fun _ => rfl)
        · rintro ⟨_, hwT, _⟩; exact hwT
      · intro v₁ _ v₂ _ hne
        change Disjoint _ _
        rw [Finset.disjoint_left]
        intro w hw₁ hw₂
        have h1 := (mem_rndLevelSet_cyl_iff hnk v₁ w).mp
          (mem_rndLevelSet.mpr (ZFSet.mem_inter.mp (mem_rndLevelSet.mp hw₁)).2)
        have h2 := (mem_rndLevelSet_cyl_iff hnk v₂ w).mp
          (mem_rndLevelSet.mpr (ZFSet.mem_inter.mp (mem_rndLevelSet.mp hw₂)).2)
        exact hne (funext fun i => (h1 i).symm.trans (h2 i))
    exact_mod_cast hPart.symm
  apply le_antisymm
  · refine le_of_forall_pos_le_add fun ε hε => ?_
    let ε' : ℝ := ε / (2 : ℝ) ^ n
    have hε' : 0 < ε' := by positivity
    have hEx : ∀ v : Fin n → Bool, ∃ k : ℕ,
        rndDensity (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) k <
          rndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) + ε' := fun v =>
      exists_rndDensity_lt (by linarith)
    choose kv hkv using hEx
    let K : ℕ := max n (Finset.univ.sup kv)
    have hKn : n ≤ K := le_max_left _ _
    calc rndMeas T ≤ rndDensity T K := rndMeas_le_density T K
      _ = ∑ v : Fin n → Bool, rndDensity (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) K :=
          (hDensEq K hKn).symm
      _ ≤ ∑ v : Fin n → Bool, rndDensity (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) (kv v) := by
          refine Finset.sum_le_sum fun v _ => rndDensity_antitone (rndIsTree_inter hT
            (fsRndCylTree_isPrunedTree (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).1).1) ?_
          exact (Finset.le_sup (f := kv) (Finset.mem_univ v)).trans (le_max_right _ _)
      _ ≤ ∑ v : Fin n → Bool, (rndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) + ε') :=
          Finset.sum_le_sum fun v _ => (hkv v).le
      _ = (∑ v : Fin n → Bool, rndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v))) + ε := by
          rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fun,
            Fintype.card_bool, Fintype.card_fin, nsmul_eq_mul]
          dsimp only [ε']; push_cast; field_simp
  · rw [le_rndMeas_iff]; intro k
    let m : ℕ := max k n
    calc ∑ v : Fin n → Bool, rndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v))
        ≤ ∑ v : Fin n → Bool, rndDensity (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) m :=
          Finset.sum_le_sum fun v _ => rndMeas_le_density _ m
      _ = rndDensity T m := hDensEq m (le_max_right k n)
      _ ≤ rndDensity T k := rndDensity_antitone hT (le_max_left k n)

/-- **Lebesgue density-point lemma for positive-measure binary trees:** for any tree `T` with
`0 < fsRndMeas T` and any `θ ∈ (0, 1)`, there is a basic cylinder `s ∈ rndLevel (zfNat n)` in which
`T` has relative density strictly above `θ`:
`θ * (1 / 2 ^ n) < fsRndMeas (T ∩ fsRndCylTree s)`. -/
theorem fsRnd_exists_dense_cyl {T : ZFSet.{u}} (hT : rndIsTree T) (hPos : 0 < fsRndMeas T)
    {θ : ℝ} (hθ0 : 0 < θ) (hθ1 : θ < 1) :
    ∃ n : ℕ, ∃ s ∈ rndLevel (zfNat.{u} n),
      θ * (1 / (2 : ℝ) ^ n) < fsRndMeas (T ∩ fsRndCylTree s) := by
  have hPosR : 0 < rndMeas T := fsRndMeas_eq_rndMeas T ▸ hPos
  have hLt : rndMeas T < rndMeas T / θ := (lt_div_iff₀ hθ0).mpr (by nlinarith)
  obtain ⟨n, hn⟩ := exists_rndDensity_lt hLt
  by_contra hNone; push Not at hNone
  have hZeroOff : ∀ v : Fin n → Bool, v ∉ rndLevelSet T n →
      fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) = 0 := by
    intro v hvNot
    apply le_antisymm _ (fsRndMeas_eq_rndMeas _ ▸ rndMeas_nonneg _)
    rw [fsRndMeas_eq_rndMeas]
    have hLe := rndMeas_le_density (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) n
    have hEmpty : rndLevelSet (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) n = ∅ := by
      ext w; simp only [Finset.notMem_empty, iff_false, mem_rndLevelSet, ZFSet.mem_inter]
      rintro ⟨hwT, hwC⟩
      have hwv : w = v := funext ((mem_rndLevelSet_cyl_iff le_rfl v w).mp (mem_rndLevelSet.mpr hwC))
      exact hvNot (mem_rndLevelSet.mpr (hwv ▸ hwT))
    unfold rndDensity at hLe; rw [hEmpty, Finset.card_empty] at hLe; simpa using hLe
  have hSum : fsRndMeas T ≤ θ * rndDensity T n := by
    rw [fsRndMeas_inter_cyl_sum hT n]
    calc ∑ v : Fin n → Bool, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v))
        = ∑ v ∈ rndLevelSet T n, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) :=
          (Finset.sum_subset (Finset.subset_univ _) fun v _ hv => hZeroOff v hv).symm
      _ ≤ ∑ _v ∈ rndLevelSet T n, θ * (1 / (2 : ℝ) ^ n) :=
          Finset.sum_le_sum fun v _ => hNone n (rndOfFinBool.{u} v) (rndOfFinBool_mem_rndLevel v)
      _ = ((rndLevelSet T n).card : ℝ) * (θ * (1 / (2 : ℝ) ^ n)) := by
          simp [Finset.sum_const]
      _ = θ * rndDensity T n := by unfold rndDensity; ring
  rw [fsRndMeas_eq_rndMeas] at hSum
  have : θ * rndDensity T n < rndMeas T := by
    have := (lt_div_iff₀ hθ0).mp hn; linarith
  linarith

/-- Lower bound for the measure of an intersection of two binary trees:
`fsRndMeas T + fsRndMeas U - 1 ≤ fsRndMeas (T ∩ U)`. -/
theorem fsRndMeas_inter_ge_sub (T U : ZFSet.{u}) :
    fsRndMeas T + fsRndMeas U - 1 ≤ fsRndMeas (T ∩ U) := by
  simp_rw [fsRndMeas_eq_rndMeas]
  rw [le_rndMeas_iff]; intro n
  have hInter : rndLevelSet (T ∩ U) n = rndLevelSet T n ∩ rndLevelSet U n := by
    ext v; simp [mem_rndLevelSet, ZFSet.mem_inter]
  have hUnionLe : (rndLevelSet T n ∪ rndLevelSet U n).card ≤ 2 ^ n := by
    have h1 := Finset.card_le_univ (rndLevelSet T n ∪ rndLevelSet U n)
    simpa [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] using h1
  have hCard : (rndLevelSet T n).card + (rndLevelSet U n).card ≤
      (rndLevelSet (T ∩ U) n).card + 2 ^ n := by
    rw [hInter, ← Finset.card_union_add_card_inter]
    omega
  have hPos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
  have hD : rndDensity T n + rndDensity U n - 1 ≤ rndDensity (T ∩ U) n := by
    unfold rndDensity
    have hR : ((rndLevelSet T n).card : ℝ) + ((rndLevelSet U n).card : ℝ) ≤
        ((rndLevelSet (T ∩ U) n).card : ℝ) + (2 : ℝ) ^ n := by exact_mod_cast hCard
    rw [sub_le_iff_le_add, ← add_div]
    calc (((rndLevelSet T n).card : ℝ) + ((rndLevelSet U n).card : ℝ)) / (2 : ℝ) ^ n
        ≤ (((rndLevelSet (T ∩ U) n).card : ℝ) + (2 : ℝ) ^ n) / (2 : ℝ) ^ n :=
          div_le_div_of_nonneg_right hR hPos.le
      _ = ((rndLevelSet (T ∩ U) n).card : ℝ) / (2 : ℝ) ^ n + 1 := by
          rw [add_div, div_self hPos.ne']
  have hT := rndMeas_le_density T n
  have hU := rndMeas_le_density U n
  linarith

/-! ## Section 2: Single-Bit Trees, Constant Names, and `bitIdx` -/

/-- The single-bit cylinder tree `{ t ∈ 2^{<ω} | n ∈ dom t → (n, b) ∈ t }`. -/
def fsRndBitTree (n b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => n ∈ dom t → ZFSet.pair n b ∈ t) rndBinSeqs.{u}

/-- `fsRndBitTree n b` belongs to any transitive model containing `n` and `b`. -/
theorem fsRndBitTree_mem {n b : ZFSet.{u}} (hnM : n ∈ M) (hbM : b ∈ M) :
    fsRndBitTree n b ∈ M := by
  have hD1 := ((PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 2 0)).toDefinable1 (M := M)
    [n, b] (by simp [hnM, hbM])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) rndBinSeqs_mem

/-- Every `fsRndBitTree (zfNat n) b` (`b ∈ zfNat 2`) is a pruned binary tree. -/
theorem fsRndBitTree_isPrunedTree (n : ℕ) {b : ZFSet.{u}} (hb2 : b ∈ zfNat.{u} 2) :
    rndIsPrunedTree (fsRndBitTree (zfNat.{u} n) b) := by
  refine ⟨⟨ZFSet.sep_subset, fun t ht kW hkW hkt => ?_⟩,
    ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.2.1, fun h => by
      obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim⟩, fun t ht => ?_⟩
  · obtain ⟨htB, htBit⟩ := ZFSet.mem_sep.mp ht
    have huB : restrict t kW ∈ rndBinSeqs.{u} :=
      rndBinSeqs_isPrunedTree.1.2 t htB kW hkW hkt
    refine ZFSet.mem_sep.mpr ⟨huB, fun hnU => ?_⟩
    obtain ⟨y, hny⟩ := mem_dom.mp hnU
    have hnb : ZFSet.pair (zfNat.{u} n) b ∈ t := htBit (mem_dom.mpr ⟨y, (mem_restrict.mp hny).1⟩)
    obtain ⟨_, _, htF⟩ := mem_finSeqs.mp htB
    have hyb := (isFunction_of_isFunc htF).2 (zfNat n) y b (mem_restrict.mp hny).1 hnb
    exact hyb ▸ hny
  · obtain ⟨htB, htBit⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨kW, hkW, htF⟩ := mem_finSeqs.mp htB
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    have hDomT : dom t = zfNat.{u} k := dom_eq_of_isFunc htF
    let c : ZFSet.{u} := if k = n then b else ∅
    have hc2 : c ∈ zfNat.{u} 2 := by
      dsimp only [c]; split_ifs
      · exact hb2
      · exact zero_mem_two
    have hExtB : insert (ZFSet.pair (zfNat.{u} k) c) t ∈ rndBinSeqs.{u} :=
      hDomT ▸ extend_mem_rndBinSeqs htB hc2
    have hDomExt : dom (insert (ZFSet.pair (zfNat.{u} k) c) t) = zfNat.{u} (k + 1) := by
      ext x; rw [mem_dom]
      constructor
      · rintro ⟨y, hy⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hyt
        · rw [(ZFSet.pair_inj.mp hp).1]; exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mp (htF.1 hyt)).1
      · intro hx
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hxk
        · exact ⟨c, ZFSet.mem_insert _ _⟩
        · obtain ⟨y, hxy, _⟩ := htF.2 x hxk; exact ⟨y, ZFSet.mem_insert_of_mem _ hxy⟩
    refine ⟨c, hc2, hDomT.symm ▸ ZFSet.mem_sep.mpr ⟨hExtB, fun hnE => ?_⟩⟩
    rw [hDomExt] at hnE
    rcases ZFSet.mem_insert_iff.mp hnE with hEq | hnk
    · have hkn : k = n := zfNat_injective hEq.symm
      subst hkn
      simp only [c, ↓reduceIte]; exact ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ (htBit (hDomT.symm ▸ hnk))

/-- Helper: `fsRndMeas (fsRndBitTree (zfNat n) b) = 1 / 2` for `b ∈ zfNat 2`. -/
theorem fsRndMeas_fsRndBitTree (n : ℕ) {b : ZFSet.{u}} (hb2 : b ∈ zfNat.{u} 2) :
    fsRndMeas (fsRndBitTree (zfNat.{u} n) b) = 1 / 2 := by
  classical
  have hTree := (fsRndBitTree_isPrunedTree n hb2).1
  rw [fsRndMeas_inter_cyl_sum hTree (n + 1)]
  let flag : Bool := if b = ∅ then false else true
  have hFlag : (if flag then zfNat.{u} 1 else ∅) = b := by
    rcases eq_zero_or_one_of_mem_two hb2 with rfl | rfl
    · simp [flag]
    · have hne : zfNat.{u} 1 ≠ ∅ := zfNat_zero_ne_zfNat_one.symm
      simp [flag, hne]
  have hTerm : ∀ v : Fin (n + 1) → Bool,
      fsRndMeas (fsRndBitTree (zfNat.{u} n) b ∩ fsRndCylTree (rndOfFinBool.{u} v)) =
        if v ⟨n, Nat.lt_succ_self n⟩ = flag then 1 / (2 : ℝ) ^ (n + 1) else 0 := by
    intro v
    split_ifs with hv
    · have hSub : fsRndCylTree (rndOfFinBool.{u} v) ⊆ fsRndBitTree (zfNat.{u} n) b := by
        intro t ht
        obtain ⟨htB, hts | hst⟩ := ZFSet.mem_sep.mp ht
        · refine ZFSet.mem_sep.mpr ⟨htB, fun hnT => ?_⟩
          obtain ⟨y, hny⟩ := mem_dom.mp hnT
          have hMemV : ZFSet.pair (zfNat.{u} n) b ∈ rndOfFinBool.{u} v :=
            (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨n, Nat.lt_succ_self n⟩, rfl, hv ▸ hFlag.symm⟩
          have hyb := (isFunction_of_isFunc (rndOfFinBool_isFunc v)).2 _ y b (hts hny) hMemV
          exact hyb ▸ hny
        · refine ZFSet.mem_sep.mpr ⟨htB, fun _ => hst ((pair_mem_rndOfFinBool_iff v _ _).mpr
            ⟨⟨n, Nat.lt_succ_self n⟩, rfl, hv ▸ hFlag.symm⟩)⟩
      have hEq : fsRndBitTree (zfNat.{u} n) b ∩ fsRndCylTree (rndOfFinBool.{u} v) =
          fsRndCylTree (rndOfFinBool.{u} v) :=
        ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_inter.mp hz).2,
          fun hz => ZFSet.mem_inter.mpr ⟨hSub hz, hz⟩⟩
      rw [hEq, fsRndMeas_fsRndCylTree (rndOfFinBool_mem_rndLevel v)]
    · apply le_antisymm _ (fsRndMeas_eq_rndMeas _ ▸ rndMeas_nonneg _)
      rw [fsRndMeas_eq_rndMeas]
      have hLe := rndMeas_le_density
        (fsRndBitTree (zfNat.{u} n) b ∩ fsRndCylTree (rndOfFinBool.{u} v)) (n + 1)
      have hEmp : rndLevelSet
          (fsRndBitTree (zfNat.{u} n) b ∩ fsRndCylTree (rndOfFinBool.{u} v)) (n + 1) = ∅ := by
        ext w; simp only [Finset.notMem_empty, iff_false, mem_rndLevelSet, ZFSet.mem_inter]
        rintro ⟨hwBit, hwCyl⟩
        have hwv : w = v :=
          funext ((mem_rndLevelSet_cyl_iff le_rfl v w).mp (mem_rndLevelSet.mpr hwCyl))
        subst hwv
        have hnDom : zfNat.{u} n ∈ dom (rndOfFinBool.{u} w) := by
          rw [dom_eq_of_isFunc (rndOfFinBool_isFunc w)]
          exact zfNat_mem_iff.mpr (Nat.lt_succ_self n)
        have hnb := (ZFSet.mem_sep.mp hwBit).2 hnDom
        obtain ⟨j, hj, hbEq⟩ := (pair_mem_rndOfFinBool_iff w _ _).mp hnb
        have hjn : j = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext (zfNat_injective hj.symm)
        subst hjn
        rw [← hFlag] at hbEq
        cases hw0 : w ⟨n, Nat.lt_succ_self n⟩ <;> cases hf0 : flag <;>
          simp only [hw0, hf0, Bool.false_eq_true, Bool.true_eq_false, ↓reduceIte] at hbEq hv
        · exact (hv trivial).elim
        · exact zfNat_zero_ne_zfNat_one hbEq.symm
        · exact zfNat_zero_ne_zfNat_one hbEq
        · exact (hv trivial).elim
      unfold rndDensity at hLe; rw [hEmp, Finset.card_empty] at hLe; simpa using hLe
  simp_rw [hTerm]
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const]
  let e : (Fin n → Bool) ↪ (Fin (n + 1) → Bool) :=
    ⟨fun u i => if h : i.val < n then u ⟨i.val, h⟩ else flag, fun u₁ u₂ h => by
      funext j
      have hj := congr_fun h ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩
      simp only [j.isLt, ↓reduceDIte] at hj; exact hj⟩
  have hFilt : Finset.univ.filter (fun v : Fin (n + 1) → Bool => v ⟨n, Nat.lt_succ_self n⟩ = flag) =
      Finset.univ.map e := by
    ext v; simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_map]
    constructor
    · intro hv
      refine ⟨fun i => v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, ?_⟩
      funext i
      change (if h : i.val < n then v ⟨i.val, Nat.lt_succ_of_lt h⟩ else flag) = v i
      split_ifs with hi
      · rfl
      · have : i = ⟨n, Nat.lt_succ_self n⟩ := Fin.ext
          (Nat.le_antisymm (Nat.lt_succ_iff.mp i.isLt) (Nat.not_lt.mp hi))
        rw [this, hv]
    · rintro ⟨u, rfl⟩
      change (if h : n < n then u ⟨n, h⟩ else flag) = flag
      simp only [lt_irrefl, ↓reduceDIte]
  rw [hFilt, Finset.card_map, Finset.card_univ, Fintype.card_fun, Fintype.card_bool,
    Fintype.card_fin, nsmul_eq_mul]
  push_cast; rw [pow_succ]; field_simp

/-- The intersection of `fsRndBitTree (zfNat n) ∅` and `fsRndBitTree (zfNat n) (zfNat 1)` has
measure `0`. -/
theorem fsRndMeas_fsRndBitTree_disjoint (n : ℕ) :
    fsRndMeas (fsRndBitTree (zfNat.{u} n) ∅ ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1)) = 0 := by
  apply le_antisymm _ (fsRndMeas_eq_rndMeas _ ▸ rndMeas_nonneg _)
  rw [fsRndMeas_eq_rndMeas]
  have hLe := rndMeas_le_density
    (fsRndBitTree (zfNat.{u} n) ∅ ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1)) (n + 1)
  have hEmp : rndLevelSet
      (fsRndBitTree (zfNat.{u} n) ∅ ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1)) (n + 1) = ∅ := by
    ext w; simp only [Finset.notMem_empty, iff_false, mem_rndLevelSet, ZFSet.mem_inter]
    rintro ⟨h0, h1⟩
    have hnDom : zfNat.{u} n ∈ dom (rndOfFinBool.{u} w) := by
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc w)]; exact zfNat_mem_iff.mpr (Nat.lt_succ_self n)
    exact zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc (rndOfFinBool_isFunc w)).2 _ _ _
      ((ZFSet.mem_sep.mp h0).2 hnDom) ((ZFSet.mem_sep.mp h1).2 hnDom))
  unfold rndDensity at hLe; rw [hEmp, Finset.card_empty] at hLe; simpa using hLe

/-- For any tree `T`, `fsRndMeas T ≤ fsRndMeas (T ∩ fsRndBitTree (zfNat n) ∅) +
fsRndMeas (T ∩ fsRndBitTree (zfNat n) (zfNat 1))`. -/
theorem fsRndMeas_le_add_bitTree {T : ZFSet.{u}} (hT : rndIsTree T) (n : ℕ) :
    fsRndMeas T ≤ fsRndMeas (T ∩ fsRndBitTree (zfNat.{u} n) ∅) +
      fsRndMeas (T ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1)) := by
  rw [fsRndMeas_inter_cyl_sum hT (n + 1)]
  let S0 := Finset.univ.filter (fun v : Fin (n + 1) → Bool => v ⟨n, Nat.lt_succ_self n⟩ = false)
  let S1 := Finset.univ.filter (fun v : Fin (n + 1) → Bool => v ⟨n, Nat.lt_succ_self n⟩ = true)
  have hPart : (∑ v : Fin (n + 1) → Bool, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v))) =
      (∑ v ∈ S0, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v))) +
      (∑ v ∈ S1, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v))) := by
    rw [← Finset.sum_union (Finset.disjoint_filter.mpr fun v _ h0 h1 => by simp [h0] at h1)]
    congr 1; ext v; simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ,
      true_and]; cases v ⟨n, Nat.lt_succ_self n⟩ <;> simp
  rw [hPart]
  have hSubBit : ∀ (v : Fin (n + 1) → Bool) (b : ZFSet.{u}),
      (if v ⟨n, Nat.lt_succ_self n⟩ then zfNat.{u} 1 else ∅) = b →
      T ∩ fsRndCylTree (rndOfFinBool.{u} v) ⊆
        (T ∩ fsRndBitTree (zfNat.{u} n) b) ∩ fsRndCylTree (rndOfFinBool.{u} v) := by
    intro v b hvb t ht
    obtain ⟨htT, htC⟩ := ZFSet.mem_inter.mp ht
    refine ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_inter.mpr ⟨htT, ZFSet.mem_sep.mpr ⟨hT.1 htT, fun hnT => ?_⟩⟩, htC⟩
    obtain ⟨_, hts | hst⟩ := ZFSet.mem_sep.mp htC
    · obtain ⟨y, hny⟩ := mem_dom.mp hnT
      have hmv : ZFSet.pair (zfNat.{u} n) b ∈ rndOfFinBool.{u} v :=
        (pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨n, Nat.lt_succ_self n⟩, rfl, hvb.symm⟩
      exact ((isFunction_of_isFunc (rndOfFinBool_isFunc v)).2 _ y b (hts hny) hmv) ▸ hny
    · exact hst ((pair_mem_rndOfFinBool_iff v _ _).mpr ⟨⟨n, Nat.lt_succ_self n⟩, rfl, hvb.symm⟩)
  have hLe0 : ∑ v ∈ S0, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) ≤
      fsRndMeas (T ∩ fsRndBitTree (zfNat.{u} n) ∅) := by
    rw [fsRndMeas_inter_cyl_sum (rndIsTree_inter hT
      (fsRndBitTree_isPrunedTree n zero_mem_two).1) (n + 1)]
    calc ∑ v ∈ S0, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v))
        ≤ ∑ v ∈ S0, fsRndMeas ((T ∩ fsRndBitTree (zfNat.{u} n) ∅) ∩
            fsRndCylTree (rndOfFinBool.{u} v)) := Finset.sum_le_sum fun v hv => by
          rw [fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas]
          exact rndMeas_mono (hSubBit v ∅ (by simp [(Finset.mem_filter.mp hv).2]))
      _ ≤ ∑ v : Fin (n + 1) → Bool, fsRndMeas ((T ∩ fsRndBitTree (zfNat.{u} n) ∅) ∩
            fsRndCylTree (rndOfFinBool.{u} v)) := Finset.sum_le_univ_sum_of_nonneg fun v =>
          fsRndMeas_eq_rndMeas _ ▸ rndMeas_nonneg _
  have hLe1 : ∑ v ∈ S1, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) ≤
      fsRndMeas (T ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1)) := by
    rw [fsRndMeas_inter_cyl_sum (rndIsTree_inter hT
      (fsRndBitTree_isPrunedTree n (zfNat_mem_iff.mpr (by omega))).1) (n + 1)]
    calc ∑ v ∈ S1, fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v))
        ≤ ∑ v ∈ S1, fsRndMeas ((T ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1)) ∩
            fsRndCylTree (rndOfFinBool.{u} v)) := Finset.sum_le_sum fun v hv => by
          rw [fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas]
          exact rndMeas_mono (hSubBit v (zfNat 1) (by simp [(Finset.mem_filter.mp hv).2]))
      _ ≤ ∑ v : Fin (n + 1) → Bool, fsRndMeas ((T ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1)) ∩
            fsRndCylTree (rndOfFinBool.{u} v)) := Finset.sum_le_univ_sum_of_nonneg fun v =>
          fsRndMeas_eq_rndMeas _ ▸ rndMeas_nonneg _
  linarith

/-- Constant `fsRndTreeNames`-name for a ground-model subset `T ⊆ rndBinSeqs`: maps `s ∈ T` to
`{∅}` and `s ∉ T` to `∅`. This name belongs to `fsRndTreeNames M α` for every `α ∈ M`. -/
def fsRndConstName (T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ s ∈ rndBinSeqs.{u},
      (s ∈ T ∧ pr = ZFSet.pair s {(∅ : ZFSet.{u})}) ∨ (s ∉ T ∧ pr = ZFSet.pair s ∅))
    (ZFSet.prod rndBinSeqs.{u} (insert (∅ : ZFSet.{u}) {({(∅ : ZFSet.{u})} : ZFSet.{u})}))

/-- `fsRndConstName T ∈ fsRndTreeNames M α` for every `T ∈ M` and `α ∈ M`. -/
theorem fsRndConstName_mem_treeNames {α T : ZFSet.{u}} (hαM : α ∈ M) (hTM : T ∈ M) :
    fsRndConstName T ∈ fsRndTreeNames M α := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hS0M : ({(∅ : ZFSet.{u})} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have hPair0 : insert (∅ : ZFSet.{u}) {({(∅ : ZFSet.{u})} : ZFSet.{u})} ∈ M :=
    TransitiveModel.insert_mem h0M (TransitiveModel.singleton_mem hS0M)
  have hPαM : fsDomain M α ∈ M := fsDomain_mem hαM
  have hNameM : fsRndConstName T ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, (s ∈ ρ 2 ∧ ρ 0 = ZFSet.pair s (ρ 3)) ∨
          (s ∉ ρ 2 ∧ ρ 0 = ZFSet.pair s (ρ 4))) :=
      PureDelta0.bex 1 (((PureDelta0.mem 0 3).and (PureDelta0.isPair 0 4 1)).or
        (((PureDelta0.mem 0 3).not).and (PureDelta0.isPair 0 5 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [rndBinSeqs.{u}, T, {(∅ : ZFSet.{u})}, ∅]
      (by simp [hB, hTM, hS0M, h0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hB hPair0)
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M α) :=
    (mem_cntSubsetsIn hPαM).mpr ⟨h0M, ZFSet.empty_subset _,
      isCountableIn_of_isFiniteIn h0M isFiniteIn_empty⟩
  have hS0Cnt : ({(∅ : ZFSet.{u})} : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M α) :=
    (mem_cntSubsetsIn hPαM).mpr
      ⟨hS0M, fun _ hz => ZFSet.mem_singleton.mp hz ▸ empty_mem_fsDomain hαM,
       isCountableIn_of_isFiniteIn hS0M (isFiniteIn_insert h0M h0M isFiniteIn_empty)⟩
  refine (TransitiveModel.mem_funsIn hB (cntSubsetsIn_mem hPαM)).mpr ⟨hNameM, fun pr hpr => ?_,
    fun s hsB => ?_⟩
  · obtain ⟨_, s, hsB, ⟨_, rfl⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hpr
    · exact ZFSet.pair_mem_prod.mpr ⟨hsB, hS0Cnt⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨hsB, h0Cnt⟩
  · by_cases hsT : s ∈ T
    · refine ⟨{(∅ : ZFSet.{u})}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hsB, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩,
          s, hsB, Or.inl ⟨hsT, rfl⟩⟩, fun A hA => ?_⟩
      obtain ⟨_, s', _, ⟨_, hp⟩ | ⟨hNot, hp⟩⟩ := ZFSet.mem_sep.mp hA
      · exact (ZFSet.pair_inj.mp hp).2
      · exact (hNot ((ZFSet.pair_inj.mp hp).1 ▸ hsT)).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, ZFSet.mem_insert _ _⟩,
          s, hsB, Or.inr ⟨hsT, rfl⟩⟩, fun A hA => ?_⟩
      obtain ⟨_, s', _, ⟨hIn, hp⟩ | ⟨_, hp⟩⟩ := ZFSet.mem_sep.mp hA
      · exact (hsT ((ZFSet.pair_inj.mp hp).1 ▸ hIn)).elim
      · exact (ZFSet.pair_inj.mp hp).2

/-- Evaluating `fsRndConstName T` with any `GSet` containing `∅` yields `T`. -/
theorem fsRndEvalTree_constName {T GSet : ZFSet.{u}} (hTSub : T ⊆ rndBinSeqs.{u})
    (h0G : (∅ : ZFSet.{u}) ∈ GSet) :
    fsRndEvalTree (fsRndConstName T) GSet = T := by
  have hFunc : IsFunction (fsRndConstName T) := by
    refine ⟨fun z hz => by
        obtain ⟨_, s, _, ⟨_, rfl⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hz
        · exact ⟨s, {∅}, rfl⟩
        · exact ⟨s, ∅, rfl⟩,
      fun s y₁ y₂ h1 h2 => ?_⟩
    obtain ⟨_, s₁, _, ⟨h1T, hp1⟩ | ⟨h1N, hp1⟩⟩ := ZFSet.mem_sep.mp h1 <;>
      obtain ⟨_, s₂, _, ⟨h2T, hp2⟩ | ⟨h2N, hp2⟩⟩ := ZFSet.mem_sep.mp h2
    · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨hEq, _⟩ := ZFSet.pair_inj.mp hp2
      exact (h2N (hEq ▸ h1T)).elim
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨hEq, _⟩ := ZFSet.pair_inj.mp hp2
      exact (h1N (hEq ▸ h2T)).elim
    · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl
  ext s; rw [mem_fsRndEvalTree]
  constructor
  · rintro ⟨hsB, t, htApp, _⟩
    by_contra hsN
    have hMem : ZFSet.pair s ∅ ∈ fsRndConstName T := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, ZFSet.mem_insert _ _⟩, s, hsB, Or.inr ⟨hsN, rfl⟩⟩
    rw [apply_eq_of_mem hFunc hMem] at htApp
    exact ZFSet.notMem_empty _ htApp
  · intro hsT
    have hsB := hTSub hsT
    have hMem : ZFSet.pair s {(∅ : ZFSet.{u})} ∈ fsRndConstName T := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩,
       s, hsB, Or.inl ⟨hsT, rfl⟩⟩
    rw [apply_eq_of_mem hFunc hMem]
    exact ⟨hsB, ∅, ZFSet.mem_singleton.mpr rfl, h0G⟩

/-- Given a coherent stage-enumeration book `eBook ∈ M`, select inside `M` a uniform index map
`bitIdx : ω₂^M × (ω × 2) → ω₁^M` assigning to each `(α, (n, b))` a nonzero index `ξ ∈ ω₁^M`
for `fsRndConstName (fsRndBitTree n b)` in `apply eBook α`. -/
theorem exists_fsRndBitIdx {book eBook : ZFSet.{u}}
    (heBookM : eBook ∈ M)
    (heBookFunc : ZFSet.IsFunc (aleph2In M)
      (TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))) eBook)
    (hAllStageWith : ∀ α ∈ aleph2In M,
      FSRandomStageWith M α (fsIterLe M book α) (apply book α) (apply eBook α)) :
    ∃ bitIdx ∈ M,
      ZFSet.IsFunc (ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
        (aleph1In M) bitIdx ∧
      ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        let ξ := apply bitIdx (ZFSet.pair α (ZFSet.pair n b))
        ξ ∈ aleph1In M ∧ ξ ≠ ∅ ∧
          ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook α := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hTwoM : zfNat.{u} 2 ∈ M := TransitiveModel.trans hWM (zfNat_mem_omega 2)
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hS0M : ({(∅ : ZFSet.{u})} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have hP0M : insert (∅ : ZFSet.{u}) {(∅ : ZFSet.{u})} ∈ M :=
    TransitiveModel.insert_mem h0M hS0M
  have hN2M : fsRndTreeNames M (aleph2In M) ∈ M := fsRndTreeNames_mem h2M
  let EAll := TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))
  have hEAllM : EAll ∈ M := TransitiveModel.funsIn_mem h1M hN2M
  let NB := ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)
  have hNBM : NB ∈ M := TransitiveModel.prod_mem hWM hTwoM
  let Dom := ZFSet.prod (aleph2In M) NB
  have hDomM : Dom ∈ M := TransitiveModel.prod_mem h2M hNBM
  -- Step 1: build the map `nbMap : ω × 2 → fsRndTreeNames M ω₂^M` sending `(n, b)` to
  -- `fsRndConstName (fsRndBitTree n b)`.
  let nbMap := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      ∃ τ ∈ fsRndTreeNames M (aleph2In M),
      pr = ZFSet.pair (ZFSet.pair n b) τ ∧ τ = fsRndConstName (fsRndBitTree n b))
    (ZFSet.prod NB (fsRndTreeNames M (aleph2In M)))
  have hnbMapM : nbMap ∈ M := by
    -- Raw characterization of `τ = fsRndConstName (fsRndBitTree n b)`.
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ b ∈ ρ 2, ∃ nb ∈ ρ 7, nb = ZFSet.pair n b ∧
          ∃ τ ∈ ρ 3, ρ 0 = ZFSet.pair nb τ ∧
          (∀ z ∈ τ, ∃ s ∈ ρ 4,
            ((n ∈ dom s → ZFSet.pair n b ∈ s) ∧ z = ZFSet.pair s (ρ 5)) ∨
            (¬ (n ∈ dom s → ZFSet.pair n b ∈ s) ∧ z = ZFSet.pair s (ρ 6))) ∧
          (∀ s ∈ ρ 4,
            ((n ∈ dom s → ZFSet.pair n b ∈ s) → ZFSet.pair s (ρ 5) ∈ τ) ∧
            (¬ (n ∈ dom s → ZFSet.pair n b ∈ s) → ZFSet.pair s (ρ 6) ∈ τ))) := by
      -- Inside `∃ τ`: `0=τ, 1=nb, 2=b, 3=n, 4=pr, 5=ω, 6=2, 7=N2, 8=B, 9={∅}, 10=∅, 11=NB`
      let hCond (is_ in_ ib : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ in_ ∈ dom (ρ is_) → ZFSet.pair (ρ in_) (ρ ib) ∈ ρ is_) :=
        (PureDelta0.mem_dom in_ is_).imp (PureDelta0.pair_mem in_ ib is_)
      -- Inside `∀ z ∈ τ`: `0=z, 1=τ, 2=nb, 3=b, 4=n, 5=pr, 6=ω, 7=2, 8=N2, 9=B, 10={∅}, 11=∅`
      -- Inside `∃ s ∈ B`: `0=s, 1=z, 2=τ, 3=nb, 4=b, 5=n, 6=pr, 7=ω, 8=2, 9=N2, 10=B, 11={∅}, 12=∅`
      have hSub1 := PureDelta0.ball 0 (PureDelta0.bex 9
        (((hCond 0 5 4).and (PureDelta0.isPair 0 11 1)).or
         (((hCond 0 5 4).not).and (PureDelta0.isPair 0 12 1))))
      -- Inside `∀ s ∈ B`: `0=s, 1=τ, 2=nb, 3=b, 4=n, 5=pr, 6=ω, 7=2, 8=N2, 9=B, 10={∅}, 11=∅`
      have hSub2 := PureDelta0.ball 8
        (((hCond 0 4 3).imp (PureDelta0.pair_mem 0 10 1)).and
         (((hCond 0 4 3).not).imp (PureDelta0.pair_mem 0 11 1)))
      exact PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 9
        ((PureDelta0.isPair 2 1 0).and (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 4).and (hSub1.and hSub2))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.omega.{u}, zfNat.{u} 2, fsRndTreeNames M (aleph2In M), rndBinSeqs.{u},
        {(∅ : ZFSet.{u})}, ∅, NB] (by simp [hWM, hTwoM, hN2M, hB, hS0M, h0M, hNBM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hNBM hN2M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn =>
      exists_congr fun b => and_congr_right fun hb => ?_
    have hnb : ZFSet.pair n b ∈ NB := ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩
    refine Iff.trans
      ⟨fun ⟨_, _, rfl, τ, hτ, hp, hR⟩ => ⟨τ, hτ, hp, hR⟩,
       fun ⟨τ, hτ, hp, hR⟩ => ⟨_, hnb, rfl, τ, hτ, hp, hR⟩⟩
      (exists_congr fun τ => and_congr_right fun _ => and_congr_right fun _ => ?_)
    constructor
    · rintro ⟨h1, h2⟩
      ext z; unfold fsRndConstName; rw [ZFSet.mem_sep]
      constructor
      · intro hz
        obtain ⟨s, hsB, ⟨hC, rfl⟩ | ⟨hNC, rfl⟩⟩ := h1 z hz
        · exact ⟨ZFSet.pair_mem_prod.mpr
            ⟨hsB, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩,
            s, hsB, Or.inl ⟨ZFSet.mem_sep.mpr ⟨hsB, hC⟩, rfl⟩⟩
        · exact ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, ZFSet.mem_insert _ _⟩,
            s, hsB, Or.inr ⟨fun h => hNC (ZFSet.mem_sep.mp h).2, rfl⟩⟩
      · rintro ⟨_, s, hsB, ⟨hIn, rfl⟩ | ⟨hOut, rfl⟩⟩
        · exact (h2 s hsB).1 (ZFSet.mem_sep.mp hIn).2
        · exact (h2 s hsB).2 (fun h => hOut (ZFSet.mem_sep.mpr ⟨hsB, h⟩))
    · rintro rfl
      refine ⟨fun z hz => ?_, fun s hsB => ⟨fun hC => ?_, fun hNC => ?_⟩⟩
      · obtain ⟨_, s, hsB, ⟨hIn, rfl⟩ | ⟨hOut, rfl⟩⟩ := ZFSet.mem_sep.mp hz
        · exact ⟨s, hsB, Or.inl ⟨(ZFSet.mem_sep.mp hIn).2, rfl⟩⟩
        · exact ⟨s, hsB, Or.inr ⟨fun h => hOut (ZFSet.mem_sep.mpr ⟨hsB, h⟩), rfl⟩⟩
      · exact ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)⟩,
           s, hsB, Or.inl ⟨ZFSet.mem_sep.mpr ⟨hsB, hC⟩, rfl⟩⟩
      · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsB, ZFSet.mem_insert _ _⟩,
          s, hsB, Or.inr ⟨fun h => hNC (ZFSet.mem_sep.mp h).2, rfl⟩⟩
  -- Step 2: select the `∈`-least nonzero `ξ ∈ ω₁^M` with `(ξ, τ) ∈ apply eBook α`.
  let bitIdx := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M, ∃ nb ∈ NB, ∃ ξ ∈ aleph1In M,
      pr = ZFSet.pair (ZFSet.pair α nb) ξ ∧ ξ ≠ ∅ ∧
      ∃ e ∈ EAll, ZFSet.pair α e ∈ eBook ∧
      ∃ τ ∈ fsRndTreeNames M (aleph2In M), ZFSet.pair nb τ ∈ nbMap ∧
      ZFSet.pair ξ τ ∈ e ∧ ∀ ξ' ∈ ξ, ξ' ≠ ∅ → ZFSet.pair ξ' τ ∉ e)
    (ZFSet.prod Dom (aleph1In M))
  have hbitIdxM : bitIdx ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ nb ∈ ρ 2, ∃ k ∈ ρ 9, k = ZFSet.pair α nb ∧ ∃ ξ ∈ ρ 3,
          ρ 0 = ZFSet.pair k ξ ∧ ξ ≠ ρ 4 ∧
          ∃ e ∈ ρ 5, ZFSet.pair α e ∈ ρ 6 ∧
          ∃ τ ∈ ρ 7, ZFSet.pair nb τ ∈ ρ 8 ∧
          ZFSet.pair ξ τ ∈ e ∧ ∀ ξ' ∈ ξ, ξ' ≠ ρ 4 → ZFSet.pair ξ' τ ∉ e) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 11
        ((PureDelta0.isPair 2 1 0).and (PureDelta0.bex 6
          ((PureDelta0.isPair 1 0 4).and
            (((PureDelta0.eq 0 8).not).and
              (PureDelta0.bex 9 ((PureDelta0.pair_mem 4 0 11).and
                (PureDelta0.bex 12 ((PureDelta0.pair_mem 4 0 14).and
                  ((PureDelta0.pair_mem 2 0 1).and
                    (PureDelta0.ball 2 (((PureDelta0.eq 0 11).not).imp
                      ((PureDelta0.pair_mem 0 1 2).not))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph2In M, NB, aleph1In M, ∅, EAll, eBook, fsRndTreeNames M (aleph2In M), nbMap, Dom]
      (by simp [h2M, hNBM, h1M, h0M, hEAllM, heBookM, hN2M, hnbMapM, hDomM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hDomM h1M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun hα =>
      exists_congr fun nb => and_congr_right fun hnb => ?_
    exact ⟨fun ⟨_, _, rfl, ξ, hξ, hR⟩ => ⟨ξ, hξ, hR⟩,
      fun ⟨ξ, hξ, hR⟩ => ⟨_, ZFSet.pair_mem_prod.mpr ⟨hα, hnb⟩, rfl, ξ, hξ, hR⟩⟩
  have hnbPair : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair n b) (fsRndConstName (fsRndBitTree n b)) ∈ nbMap := fun n hn b hb => by
    have hTM := fsRndBitTree_mem (TransitiveModel.trans hWM hn) (TransitiveModel.trans hTwoM hb)
    have hτN := fsRndConstName_mem_treeNames h2M hTM
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩, hτN⟩,
      n, hn, b, hb, _, hτN, rfl, rfl⟩
  have hnbUniq : ∀ nb τ₁ τ₂, ZFSet.pair nb τ₁ ∈ nbMap → ZFSet.pair nb τ₂ ∈ nbMap → τ₁ = τ₂ := by
    intro nb τ₁ τ₂ h1 h2
    obtain ⟨_, n₁, _, b₁, _, _, _, hp1, rfl⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, n₂, _, b₂, _, _, _, hp2, rfl⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl
  have hFunc : ZFSet.IsFunc Dom (aleph1In M) bitIdx := by
    refine ⟨ZFSet.sep_subset, fun x hxDom => ?_⟩
    obtain ⟨α, hα2, nb, hnbNB, rfl⟩ := ZFSet.mem_prod.mp hxDom
    obtain ⟨n, hnW, b, hb2, rfl⟩ := ZFSet.mem_prod.mp hnbNB
    have hαM := TransitiveModel.trans h2M hα2
    let e := apply eBook α
    have heIn : e ∈ EAll := apply_mem_codomain heBookFunc hα2
    have hαe : ZFSet.pair α e ∈ eBook :=
      pair_apply_mem (isFunction_of_isFunc heBookFunc) ((dom_eq_of_isFunc heBookFunc).symm ▸ hα2)
    let τ := fsRndConstName (fsRndBitTree n b)
    have hTM := fsRndBitTree_mem (TransitiveModel.trans hWM hnW) (TransitiveModel.trans hTwoM hb2)
    have hτNα : τ ∈ fsRndTreeNames M α := fsRndConstName_mem_treeNames hαM hTM
    have hτN2 : τ ∈ fsRndTreeNames M (aleph2In M) := fsRndConstName_mem_treeNames h2M hTM
    have hSt := hAllStageWith α hα2
    let S : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ aleph1In M, rk = ξ.rank ∧ ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ e }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξ1, hne, hξτ⟩ := hSt.2.2.2.1 τ hτNα
      exact ⟨ξ.rank, ξ, hξ1, rfl, hne, hξτ⟩
    obtain ⟨ξ₀, hξ₀1, hξ₀r, hne₀, hξ₀τ⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin₀ : ∀ ξ' ∈ ξ₀, ξ' ≠ ∅ → ZFSet.pair ξ' τ ∉ e := fun ξ' hξ' hne' hIn' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ', isOrdinal_aleph1In.isTransitive _ hξ₀1 hξ', rfl, hne', hIn'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨ξ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hξ₀1⟩,
        α, hα2, ZFSet.pair n b, hnbNB, ξ₀, hξ₀1, rfl, hne₀,
        e, heIn, hαe, τ, hτN2, hnbPair n hnW b hb2, hξ₀τ, hMin₀⟩, fun ξ' hξ' => ?_⟩
    obtain ⟨_, _, _, _, _, _, hξ'1, hp, hne', e', _, hαe', τ', _, hnbτ', hξ'τ', hMin'⟩ :=
      ZFSet.mem_sep.mp hξ'
    obtain ⟨hEq1, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, hEq2⟩ := ZFSet.pair_inj.mp hEq1
    have heEq : e' = e := (isFunction_of_isFunc heBookFunc).2 _ _ _ hαe' hαe
    have hτEq : τ' = τ := hnbUniq _ _ _ (hEq2 ▸ hnbτ') (hnbPair n hnW b hb2)
    subst heEq; subst hτEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξ'1)
        (isOrdinal_aleph1In.mem hξ₀1) with hlt | rfl | hgt
    · exact (hMin₀ ξ' hlt hne' hξ'τ').elim
    · rfl
    · exact (hMin' ξ₀ hgt hne₀ hξ₀τ).elim
  refine ⟨bitIdx, hbitIdxM, hFunc, fun α hα2 n hnW b hb2 => ?_⟩
  have hxDom : ZFSet.pair α (ZFSet.pair n b) ∈ Dom :=
    ZFSet.pair_mem_prod.mpr ⟨hα2, ZFSet.pair_mem_prod.mpr ⟨hnW, hb2⟩⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc hFunc) ((dom_eq_of_isFunc hFunc).symm ▸ hxDom)
  obtain ⟨_, _, _, _, _, _, hξ1, hp, hne, e', _, hαe', τ', _, hnbτ', hξτ', _⟩ :=
    ZFSet.mem_sep.mp hMem
  obtain ⟨hEq1, hEqXi⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨rfl, hEq2⟩ := ZFSet.pair_inj.mp hEq1
  have hαe : ZFSet.pair α (apply eBook α) ∈ eBook :=
    pair_apply_mem (isFunction_of_isFunc heBookFunc) ((dom_eq_of_isFunc heBookFunc).symm ▸ hα2)
  have heEq : e' = apply eBook α := (isFunction_of_isFunc heBookFunc).2 _ _ _ hαe' hαe
  have hτEq : τ' = fsRndConstName (fsRndBitTree n b) :=
    hnbUniq _ _ _ (hEq2 ▸ hnbτ') (hnbPair n hnW b hb2)
  subst heEq; subst hτEq
  exact ⟨hEqXi ▸ hξ1, hEqXi ▸ hne, hEqXi ▸ hξτ'⟩

/-- Evaluating `fsRndEffTree (apply eBook α) GSet (bitIdx(α, (n, b)))` yields `fsRndBitTree n b`
whenever `∅ ∈ GSet`. -/
theorem fsRndEffTree_bitIdx {book eBook bitIdx α n b GSet : ZFSet.{u}}
    (hα2 : α ∈ aleph2In M) (hnW : n ∈ ZFSet.omega.{u}) (hb2 : b ∈ zfNat.{u} 2)
    (hAllStageWith : ∀ α ∈ aleph2In M,
      FSRandomStageWith M α (fsIterLe M book α) (apply book α) (apply eBook α))
    (hBitSpec : ∀ α ∈ aleph2In M, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair α (ZFSet.pair n b))
      ξ ∈ aleph1In M ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook α)
    (h0G : (∅ : ZFSet.{u}) ∈ GSet) :
    fsRndEffTree (apply eBook α) GSet (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) =
      fsRndBitTree n b := by
  obtain ⟨hξ1, hne, hPair⟩ := hBitSpec α hα2 n hnW b hb2
  have heFunc := (hAllStageWith α hα2).2.2.1
  have hApp : apply (apply eBook α) (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) =
      fsRndConstName (fsRndBitTree n b) :=
    apply_eq_of_mem (isFunction_of_isFunc heFunc) hPair
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
  have hPr := fsRndBitTree_isPrunedTree k hb2
  have hPos : 0 < fsRndMeas (fsRndBitTree (zfNat.{u} k) b) := by
    rw [fsRndMeas_fsRndBitTree k hb2]; positivity
  unfold fsRndEffTree
  rw [hApp, fsRndEvalTree_constName hPr.1.1 h0G]
  simp only [hne, hPr, hPos, ne_eq, not_false_eq_true, and_self, ↓reduceIte]

/-! ## Section 3: Stage-`α` Generic Random Real `fsRndReal` -/

/-- The stage-`α` generic random real read off from `GSet` via the uniform single-bit index table
`bitIdx`. -/
def fsRndReal (bitIdx GSet α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
      pr = ZFSet.pair n b ∧
      ∃ p ∈ GSet, ZFSet.pair α (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) ∈ p)
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))

/-- `fsRndReal bitIdx GSet α` belongs to any transitive model containing `bitIdx`, `GSet`, `α`. -/
theorem fsRndReal_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    {bitIdx GSet α : ZFSet.{u}} (hSub : M ⊆ N)
    (hBitM : bitIdx ∈ M)
    (hBitFunc : ZFSet.IsFunc (ZFSet.prod (aleph2In M) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M) bitIdx)
    (hα2 : α ∈ aleph2In M) (hGN : GSet ∈ N) :
    fsRndReal bitIdx GSet α ∈ N := by
  have hWN : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hTwoN : zfNat.{u} 2 ∈ N := TransitiveModel.trans hWN (zfNat_mem_omega 2)
  have h1N : aleph1In M ∈ N := hSub aleph1In_mem
  have hαN : α ∈ N := hSub (TransitiveModel.trans aleph2In_mem hα2)
  have hBitN : bitIdx ∈ N := hSub hBitM
  let NB := ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)
  have hNBN : NB ∈ N := TransitiveModel.prod_mem hWN hTwoN
  have hDomN : ZFSet.prod (aleph2In M) NB ∈ N :=
    TransitiveModel.prod_mem (hSub aleph2In_mem) hNBN
  have hDefRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ 1, ∃ b ∈ ρ 2, ρ 0 = ZFSet.pair n b ∧
        ∃ nb ∈ ρ 3, nb = ZFSet.pair n b ∧
        ∃ k ∈ ρ 4, k = ZFSet.pair (ρ 5) nb ∧
        ∃ ξ ∈ ρ 6, ZFSet.pair k ξ ∈ ρ 7 ∧
        ∃ p ∈ ρ 8, ZFSet.pair (ρ 5) ξ ∈ p) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.bex 7 ((PureDelta0.isPair 9 1 0).and
          (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 12).and
            (PureDelta0.bex 13 (PureDelta0.pair_mem 11 1 0))))))))))
  have hD1 := hDefRaw.toDefinable1 (M := N)
    [ZFSet.omega.{u}, zfNat.{u} 2, NB, ZFSet.prod (aleph2In M) NB, α, aleph1In M, bitIdx, GSet]
    (by simp [hWN, hTwoN, hNBN, hDomN, hαN, h1N, hBitN, hGN])
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_) hNBN
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun n => and_congr_right fun hn =>
    exists_congr fun b => and_congr_right fun hb => and_congr_right fun _ => ?_
  have hnb : ZFSet.pair n b ∈ NB := ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩
  have hk : ZFSet.pair α (ZFSet.pair n b) ∈ ZFSet.prod (aleph2In M) NB :=
    ZFSet.pair_mem_prod.mpr ⟨hα2, hnb⟩
  have hApp := pair_apply_mem (isFunction_of_isFunc hBitFunc)
    ((dom_eq_of_isFunc hBitFunc).symm ▸ hk)
  have hξ1 : apply bitIdx (ZFSet.pair α (ZFSet.pair n b)) ∈ aleph1In M :=
    apply_mem_codomain hBitFunc hk
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, ξ, _, hξBit, p, hpG, hαξ⟩
    rw [(isFunction_of_isFunc hBitFunc).2 _ _ _ hξBit hApp] at hαξ
    exact ⟨p, hpG, hαξ⟩
  · rintro ⟨p, hpG, hαξ⟩
    exact ⟨ZFSet.pair n b, hnb, rfl, ZFSet.pair α (ZFSet.pair n b), hk, rfl,
      apply bitIdx (ZFSet.pair α (ZFSet.pair n b)), hξ1, hApp, p, hpG, hαξ⟩

/-- Helper: `insert α α ∈ aleph2In M` for any `α ∈ aleph2In M`. -/
theorem succ_mem_aleph2In {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    insert α α ∈ aleph2In M := by
  have hLim := isSuccLimit_rank_of_isCardinalIn (aleph2In_mem (M := M)) isCardinalIn_aleph2In
    (omega_subset_alephNatIn 2)
  have hLt : α.rank < (aleph2In M).rank := by
    rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
      isOrdinal_aleph2In.toZFSet_rank_eq]; exact hα2
  rw [← isOrdinal_aleph2In.toZFSet_rank_eq, ← (isOrdinal_aleph2In.mem hα2).toZFSet_rank_eq,
    ← toZFSet_succ]
  exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)

/-- `fsRndReal bitIdx (genericSet P₂ G) α` already belongs to the stage-`(α + 1)` extension
`M[G_{α+1}]` because restricting any `p ∈ G` to `insert α α` preserves `(α, ξ) ∈ p`. -/
theorem fsRndReal_eq_stage_succ (M : CTM.{u}) {book bitIdx α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ (succ_mem_aleph2In hα2)
    let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
    let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
    fsRndReal bitIdx (genericSet P₂ G) α = fsRndReal bitIdx (genericSet Pα1 Gα1) α := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hα12 : insert α α ∈ aleph2In M.carrier := succ_mem_aleph2In hα2
  let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα12
  let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
  let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα12
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα12 hγ
  have hGα1 : IsGeneric Pα1 Gα1 := fsIter_generic_restrict hBookM hBookFunc hω2Ins hα1Ins hα1Sub hG
  ext pr; unfold fsRndReal; rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ => exists_congr fun n => and_congr_right fun _ =>
    exists_congr fun b => and_congr_right fun _ => and_congr_right fun _ => ?_
  constructor
  · rintro ⟨p, hpGSet, hαp⟩
    have hpG : p ∈ G := (mem_genericSet hG.toIsFilter.subset).mp hpGSet
    have hpP2 : p ∈ fsDomain M.carrier (aleph2In M.carrier) := hG.toIsFilter.subset hpG
    have hqP1 : restrict p (insert α α) ∈ fsDomain M.carrier (insert α α) :=
      restrict_mem_fsDomain aleph2In_mem hα1M hα1Sub hpP2
    have hLe : ZFSet.pair p (restrict p (insert α α)) ∈
        fsIterLe M.carrier book (aleph2In M.carrier) := by
      have hRefl := (fsIterLe_preorder_and_restrict (M := M.carrier) (book := book)
        (aleph2In M.carrier) hω2Ins).1 p hpP2
      rw [mem_fsIterLe_iff (fun _ h => h) aleph2In_mem] at hRefl ⊢
      refine ⟨hpP2, fsDomain_mono hα1M aleph2In_mem hα1Sub hqP1, fun γ hγ => ?_,
        fun β hβq hGood => ?_⟩
      · obtain ⟨y, hγy⟩ := mem_dom.mp hγ
        exact mem_dom.mpr ⟨y, (mem_restrict.mp hγy).1⟩
      · obtain ⟨y, hβy⟩ := mem_dom.mp hβq
        have hβp : β ∈ dom p := mem_dom.mpr ⟨y, (mem_restrict.mp hβy).1⟩
        have hAppEq : apply (restrict p (insert α α)) β = apply p β := by
          have hpFn := ((mem_fsDomain aleph2In_mem).mp hpP2).2.2.1
          have hqFn := ((mem_fsDomain hα1M).mp hqP1).2.2.1
          exact (apply_eq_of_mem hqFn hβy).trans (apply_eq_of_mem hpFn (mem_restrict.mp hβy).1).symm
        rw [hAppEq]; exact hRefl.2.2.2 β hβp hGood
    have hqG : restrict p (insert α α) ∈ G :=
      hG.toIsFilter.upward hpG (fsDomain_mono hα1M aleph2In_mem hα1Sub hqP1) hLe
    refine ⟨restrict p (insert α α),
      (mem_genericSet hGα1.toIsFilter.subset).mpr ⟨hqG, hqP1⟩,
      mem_restrict.mpr ⟨hαp, α, ZFSet.mem_insert _ _, _, rfl⟩⟩
  · rintro ⟨q, hqG1, hαq⟩
    have hqG : q ∈ G := ((mem_genericSet hGα1.toIsFilter.subset).mp hqG1).1
    exact ⟨q, (mem_genericSet hG.toIsFilter.subset).mpr hqG, hαq⟩

/-- Exact density-meeting lemma for the canonical stage-`α` filter
`H := { ξ ∈ ω₁^M | ∃ p ∈ genericSet P₂ G, (α, ξ) ∈ p }`. -/
theorem fsIter_stage_H_meets_dense (M : CTM.{u}) {book α : ZFSet.{u}}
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
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    ∀ D ∈ (M.extend Pα (fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
        (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG)).carrier,
      (∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα) →
      ∃ ξ ∈ H, ξ ∈ D := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ aleph2In M.carrier := succ_mem_aleph2In hα2
  let hα1Ins : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ aleph2In M.carrier :=
    fun γ hγ => isOrdinal_aleph2In.isTransitive _ hαIns2 hγ
  let Pα1 := fsIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hGα1 : IsGeneric Pα1 Gα1 :=
    fsIter_generic_restrict hBookM hBookFunc hω2Ins hα1Ins hα1Sub hG
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  obtain ⟨_, _, _, _, _, hRestrGα⟩ :=
    fsIter_stage_filter_basic M hBookM hBookFunc hα2 hGood hG
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  dsimp only
  intro D hDM hDDense
  obtain ⟨τ, hτM, hτName, hDeq⟩ := hDM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := Pα))).mp hgFuns
  have hgCnt : g ∈ fsCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mpr
      ⟨hgM, fun pr hpr => ?_, hgFunc.2⟩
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
  have hUDM : UD ∈ M.carrier := fsIter_stage_ud_mem M hBookM hBookFunc hα2 hαIns2 hgCnt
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

/-- Helper: if `ξ ∈ H_α`, then `InTreeBody r_α (fsRndEffTree e_α G_α ξ)`. -/
private theorem fsRndReal_inTreeBody_aux {eBook bitIdx α GαSet H : ZFSet.{u}}
    (hα2 : α ∈ aleph2In M)
    (hBitSpec : ∀ γ ∈ aleph2In M, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    {r Rα : ZFSet.{u}}
    (hHSub : H ⊆ aleph1In M)
    (hHDir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα)
    (hRel : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ZFSet.pair ξ η ∈ Rα ↔ fsRndEffTree (apply eBook α) GαSet ξ ⊆
        fsRndEffTree (apply eBook α) GαSet η)
    (hBitEff : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      fsRndEffTree (apply eBook α) GαSet (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) =
        fsRndBitTree n b)
    (hMemR : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair n b ∈ r ↔ apply bitIdx (ZFSet.pair α (ZFSet.pair n b)) ∈ H)
    {ξ : ZFSet.{u}} (hξH : ξ ∈ H) :
    InTreeBody r (fsRndEffTree (apply eBook α) GαSet ξ) := by
  intro s hsB hsr
  obtain ⟨kW, hkW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
  have hLower : ∀ m : ℕ, m ≤ k → ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧
      ∀ i : ℕ, i < m → ∀ b ∈ zfNat.{u} 2, ZFSet.pair (zfNat.{u} i) b ∈ s →
        ZFSet.pair ζ (apply bitIdx (ZFSet.pair α (ZFSet.pair (zfNat.{u} i) b))) ∈ Rα := by
    intro m
    induction m with
    | zero =>
      intro _; exact ⟨ξ, hξH, (hRel ξ (hHSub hξH) ξ (hHSub hξH)).mpr (fun _ h => h),
        fun i hi => (Nat.not_lt_zero i hi).elim⟩
    | succ m ih =>
      intro hmk
      obtain ⟨ζ₀, hζ₀H, hζ₀ξ, hζ₀All⟩ := ih (Nat.le_of_succ_le hmk)
      obtain ⟨b₀, hmb₀, _⟩ := hsF.2 (zfNat m) (zfNat_mem_iff.mpr hmk)
      have hb₀2 : b₀ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hsF.1 hmb₀)).2
      have hBitH : apply bitIdx (ZFSet.pair α (ZFSet.pair (zfNat.{u} m) b₀)) ∈ H :=
        (hMemR _ (zfNat_mem_omega m) _ hb₀2).mp (hsr hmb₀)
      obtain ⟨ζ, hζH, hζζ₀, hζb₀⟩ := hHDir ζ₀ hζ₀H _ hBitH
      have hTrans : ∀ a ∈ aleph1In M, ∀ b ∈ aleph1In M, ∀ c ∈ aleph1In M,
          ZFSet.pair a b ∈ Rα → ZFSet.pair b c ∈ Rα → ZFSet.pair a c ∈ Rα :=
        fun a ha b hb c hc h1 h2 =>
          (hRel a ha c hc).mpr fun x hx => ((hRel b hb c hc).mp h2) (((hRel a ha b hb).mp h1) hx)
      refine ⟨ζ, hζH, hTrans _ (hHSub hζH) _ (hHSub hζ₀H) _ (hHSub hξH) hζζ₀ hζ₀ξ,
        fun i hi b hb hib => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact hTrans _ (hHSub hζH) _ (hHSub hζ₀H) _ (hBitSpec α hα2 _ (zfNat_mem_omega i) _ hb).1
          hζζ₀ (hζ₀All i hlt b hb hib)
      · exact ((isFunction_of_isFunc hsF).2 _ _ _ hib hmb₀) ▸ hζb₀
  obtain ⟨ζ, hζH, hζξ, hζBits⟩ := hLower k le_rfl
  let Tζ := fsRndEffTree (apply eBook α) GαSet ζ
  have hTζPr := fsRndEffTree_isPrunedTree (apply eBook α) GαSet ζ
  have hExLev : ∀ m : ℕ, ∃ t ∈ Tζ, dom t = zfNat.{u} m := by
    intro m
    induction m with
    | zero =>
      refine ⟨∅, hTζPr.2.1, ZFSet.ext fun x => ?_⟩
      simp only [mem_dom, ZFSet.notMem_empty, exists_false, false_iff]
      exact ZFSet.notMem_empty x
    | succ m ih =>
      obtain ⟨t, htT, hDomT⟩ := ih
      obtain ⟨b, _, hbT⟩ := hTζPr.2.2 t htT
      obtain ⟨mW, _, htF⟩ := mem_finSeqs.mp (hTζPr.1.1 htT)
      have hmEq : mW = zfNat.{u} m := (dom_eq_of_isFunc htF).symm.trans hDomT
      subst hmEq
      refine ⟨insert (ZFSet.pair (dom t) b) t, hbT, ZFSet.ext fun x => ?_⟩
      rw [mem_dom]
      constructor
      · rintro ⟨y, hy⟩
        rcases ZFSet.mem_insert_iff.mp hy with hp | hyt
        · rw [(ZFSet.pair_inj.mp hp).1, hDomT]; exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mp (htF.1 hyt)).1
      · intro hx
        rcases ZFSet.mem_insert_iff.mp hx with rfl | hxm
        · exact ⟨b, hDomT.symm ▸ ZFSet.mem_insert _ _⟩
        · obtain ⟨y, hxy, _⟩ := htF.2 x hxm; exact ⟨y, ZFSet.mem_insert_of_mem _ hxy⟩
  obtain ⟨t, htTζ, hDomT⟩ := hExLev k
  have hts : t = s := by
    obtain ⟨mW, _, htF⟩ := mem_finSeqs.mp (hTζPr.1.1 htTζ)
    have hmEq : mW = zfNat.{u} k := (dom_eq_of_isFunc htF).symm.trans hDomT
    subst hmEq
    ext z; constructor
    · intro hzt
      obtain ⟨x, hx, b, _, rfl⟩ := ZFSet.mem_prod.mp (htF.1 hzt)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx)
      have hik : i < k := zfNat_mem_iff.mp hx
      obtain ⟨b', hib', _⟩ := hsF.2 (zfNat i) hx
      have hb'2 : b' ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (hsF.1 hib')).2
      have hSubB := (hRel ζ (hHSub hζH) _ (hBitSpec α hα2 _ (zfNat_mem_omega i) _ hb'2).1).mp
        (hζBits i hik b' hb'2 hib')
      rw [hBitEff _ (zfNat_mem_omega i) _ hb'2] at hSubB
      have hib'T : ZFSet.pair (zfNat.{u} i) b' ∈ t :=
        (ZFSet.mem_sep.mp (hSubB htTζ)).2 (hDomT.symm ▸ hx)
      exact ((isFunction_of_isFunc htF).2 _ _ _ hzt hib'T) ▸ hib'
    · intro hzs
      obtain ⟨x, hx, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hzs)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hx)
      have hik : i < k := zfNat_mem_iff.mp hx
      have hSubB := (hRel ζ (hHSub hζH) _ (hBitSpec α hα2 _ (zfNat_mem_omega i) _ hb).1).mp
        (hζBits i hik b hb hzs)
      rw [hBitEff _ (zfNat_mem_omega i) _ hb] at hSubB
      exact (ZFSet.mem_sep.mp (hSubB htTζ)).2 (hDomT.symm ▸ hx)
  exact ((hRel ζ (hHSub hζH) ξ (hHSub hξH)).mp hζξ) (hts ▸ htTζ)

/-- **Core properties of `r_α = fsRndReal bitIdx GSet α`:** `r_α ∈ cantorRealsIn MG` and for every
`ξ ∈ H_α`, `InTreeBody r_α (fsRndEffTree (apply eBook α) G_α ξ)`. -/
theorem fsRndReal_mem_cantorRealsIn (M : CTM.{u}) {book eBook bitIdx α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let r := fsRndReal bitIdx (genericSet P₂ G) α
    let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    r ∈ cantorRealsIn (M.extend P₂ hG).carrier ∧
    ∀ ξ ∈ H, InTreeBody r (fsRndEffTree (apply eBook α) (genericSet Pα Gα) ξ) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hαSub : α ⊆ aleph2In M.carrier := fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  let MG := (M.extend P₂ hG).carrier
  let MGα := (M.extend Pα hGα).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.toIsFilter.one_mem
  have hSubMGα : M.carrier ⊆ MGα := subset_genericExtension Pα hGα.toIsFilter.one_mem
  have hGSetMG : genericSet P₂ G ∈ MG := genericSet_mem_genericExtension P₂ hG.toIsFilter
  have hGαSet : genericSet Pα Gα ∈ MGα := genericSet_mem_genericExtension Pα hGα.toIsFilter
  have h0Gα : (∅ : ZFSet.{u}) ∈ genericSet Pα Gα :=
    (mem_genericSet hGα.toIsFilter.subset).mpr hGα.toIsFilter.one_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have heαM : apply eBook α ∈ M.carrier :=
    TransitiveModel.trans (TransitiveModel.funsIn_mem aleph1In_mem
      (fsRndTreeNames_mem aleph2In_mem)) (apply_mem_codomain heBookFunc hα2)
  have hStage := hAllStageWith α hα2
  have heαFunc := hStage.2.2.1
  have hEval := fsRandomStageWith_eval_spec M hBookM hBookFunc hα2 heαM hStage Gα hGα
  have hRel := hEval.1
  have hSurj := hEval.2
  let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
  have hRαMGα : Rα ∈ MGα := fsEvalRel_mem_ext hSubMGα (apply_mem_codomain hBookFunc hα2) hGαSet
  let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  obtain ⟨_, hHSub, _, hHUp, hHDir, _⟩ :=
    fsIter_stage_filter_basic M hBookM hBookFunc hα2 (hAllGood α hα2) hG
  have hHDense := fsIter_stage_H_meets_dense M hBookM hBookFunc hα2 (hAllGood α hα2) hG
  let r := fsRndReal bitIdx (genericSet P₂ G) α
  have hrMG : r ∈ MG := fsRndReal_mem_ext hSubMG hBitM hBitFunc hα2 hGSetMG
  have hBitEff : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      fsRndEffTree (apply eBook α) (genericSet Pα Gα)
        (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) = fsRndBitTree n b := fun n hn b hb =>
    fsRndEffTree_bitIdx hα2 hn hb hAllStageWith hBitSpec h0Gα
  have hMemR : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      ZFSet.pair n b ∈ r ↔ apply bitIdx (ZFSet.pair α (ZFSet.pair n b)) ∈ H := fun n hn b hb => by
    have hξ1 := (hBitSpec α hα2 n hn b hb).1
    simp only [r, fsRndReal, H, ZFSet.mem_sep, ZFSet.pair_mem_prod, hξ1, true_and, hn, hb]
    constructor
    · rintro ⟨n', _, b', _, hp, hEx⟩; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEx
    · intro hEx; exact ⟨n, hn, b, hb, rfl, hEx⟩
  have h02 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zero_mem_two
  have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  have hrFunc : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) r := by
    refine ⟨ZFSet.sep_subset, fun nW hnW => ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
    let ξ₀ := apply bitIdx (ZFSet.pair α (ZFSet.pair (zfNat.{u} n) ∅))
    let ξ₁ := apply bitIdx (ZFSet.pair α (ZFSet.pair (zfNat.{u} n) (zfNat.{u} 1)))
    have hξ₀1 : ξ₀ ∈ aleph1In M.carrier := (hBitSpec α hα2 _ hnW _ h02).1
    have hξ₁1 : ξ₁ ∈ aleph1In M.carrier := (hBitSpec α hα2 _ hnW _ h12).1
    have hUniq : ∀ b₁ b₂, ZFSet.pair (zfNat.{u} n) b₁ ∈ r →
        ZFSet.pair (zfNat.{u} n) b₂ ∈ r → b₁ = b₂ := by
      intro b₁ b₂ h1 h2
      have hb₁ : b₁ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
      have hb₂ : b₂ ∈ zfNat.{u} 2 := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).2
      by_contra hne
      have h1H := (hMemR _ hnW _ hb₁).mp h1
      have h2H := (hMemR _ hnW _ hb₂).mp h2
      obtain ⟨ζ, hζH, hζ1, hζ2⟩ := hHDir _ h1H _ h2H
      have hSub1 := (hRel ζ (hHSub hζH) _ (hHSub h1H)).mp hζ1
      have hSub2 := (hRel ζ (hHSub hζH) _ (hHSub h2H)).mp hζ2
      rw [hBitEff _ hnW _ hb₁] at hSub1
      rw [hBitEff _ hnW _ hb₂] at hSub2
      have hDisj : fsRndMeas (fsRndBitTree (zfNat.{u} n) b₁ ∩
          fsRndBitTree (zfNat.{u} n) b₂) = 0 := by
        rcases eq_zero_or_one_of_mem_two hb₁ with rfl | rfl <;>
          rcases eq_zero_or_one_of_mem_two hb₂ with rfl | rfl
        · exact (hne rfl).elim
        · exact fsRndMeas_fsRndBitTree_disjoint n
        · have hComm : fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1) ∩
              fsRndBitTree (zfNat.{u} n) ∅ =
              fsRndBitTree (zfNat.{u} n) ∅ ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1) :=
            ZFSet.ext fun x => by simp only [ZFSet.mem_inter, and_comm]
          rw [hComm]; exact fsRndMeas_fsRndBitTree_disjoint n
        · exact (hne rfl).elim
      have hPos := fsRndEffTree_posMeas (apply eBook α) (genericSet Pα Gα) ζ
      have hLe : fsRndMeas (fsRndEffTree (apply eBook α) (genericSet Pα Gα) ζ) ≤ 0 := by
        rw [← hDisj, fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas]
        exact rndMeas_mono fun s hs => ZFSet.mem_inter.mpr ⟨hSub1 hs, hSub2 hs⟩
      linarith
    -- Show `D_n := { η ∈ ω₁^M | (η, ξ₀) ∈ Rα ∨ (η, ξ₁) ∈ Rα }` is dense in `Q_α`.
    let Dn := ZFSet.sep (fun η => ZFSet.pair η ξ₀ ∈ Rα ∨ ZFSet.pair η ξ₁ ∈ Rα)
      (aleph1In M.carrier)
    have hDnM : Dn ∈ MGα := by
      have hD1 := ((PureDelta0.pair_mem 0 1 3).or (PureDelta0.pair_mem 0 2 3)).toDefinable1
        (M := MGα) [ξ₀, ξ₁, Rα] (by
          simp [hSubMGα (TransitiveModel.trans aleph1In_mem hξ₀1),
            hSubMGα (TransitiveModel.trans aleph1In_mem hξ₁1), hRαMGα])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (hSubMGα aleph1In_mem)
    have hDnDense : ∀ ξ ∈ aleph1In M.carrier,
        ∃ η ∈ Dn, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα := by
      intro ξ hξ1
      let T := fsRndEffTree (apply eBook α) (genericSet Pα Gα) ξ
      have hTM : T ∈ MGα := fsRndEffTree_mem_ext hSubMGα hαM heαFunc hξ1 hGαSet
      have hTPr := fsRndEffTree_isPrunedTree (apply eBook α) (genericSet Pα Gα) ξ
      have hTPos := fsRndEffTree_posMeas (apply eBook α) (genericSet Pα Gα) ξ
      have hSum := fsRndMeas_le_add_bitTree hTPr.1 n
      have hBranch : 0 < fsRndMeas (T ∩ fsRndBitTree (zfNat.{u} n) ∅) ∨
          0 < fsRndMeas (T ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1)) := by
        by_contra hBoth; push Not at hBoth; linarith
      rcases hBranch with hP | hP
      · have hIT := rndIsTree_inter hTPr.1 (fsRndBitTree_isPrunedTree n h02).1
        let Q := rndPrune (T ∩ fsRndBitTree (zfNat.{u} n) ∅)
        have hQM : Q ∈ MGα := rndPrune_mem (TransitiveModel.inter_mem hTM
          (fsRndBitTree_mem (TransitiveModel.trans TransitiveModel.omega_mem hnW)
            (TransitiveModel.empty_mem MGα)))
        have hQPr := rndPrune_isPrunedTree_of_pos hIT (fsRndMeas_eq_rndMeas _ ▸ hP)
        have hQPos : 0 < fsRndMeas Q := by
          rw [fsRndMeas_eq_rndMeas, rndMeas_rndPrune hIT]; exact fsRndMeas_eq_rndMeas _ ▸ hP
        obtain ⟨η, hη1, hηEq⟩ := hSurj Q hQM hQPr hQPos
        refine ⟨η, ZFSet.mem_sep.mpr ⟨hη1, Or.inl ((hRel η hη1 ξ₀ hξ₀1).mpr ?_)⟩, hη1,
          (hRel η hη1 ξ hξ1).mpr ?_⟩
        · rw [hηEq, hBitEff _ hnW _ h02]
          exact fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2
        · rw [hηEq]; exact fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1
      · have hIT := rndIsTree_inter hTPr.1 (fsRndBitTree_isPrunedTree n h12).1
        let Q := rndPrune (T ∩ fsRndBitTree (zfNat.{u} n) (zfNat.{u} 1))
        have hQM : Q ∈ MGα := rndPrune_mem (TransitiveModel.inter_mem hTM
          (fsRndBitTree_mem (TransitiveModel.trans TransitiveModel.omega_mem hnW)
            (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1))))
        have hQPr := rndPrune_isPrunedTree_of_pos hIT (fsRndMeas_eq_rndMeas _ ▸ hP)
        have hQPos : 0 < fsRndMeas Q := by
          rw [fsRndMeas_eq_rndMeas, rndMeas_rndPrune hIT]; exact fsRndMeas_eq_rndMeas _ ▸ hP
        obtain ⟨η, hη1, hηEq⟩ := hSurj Q hQM hQPr hQPos
        refine ⟨η, ZFSet.mem_sep.mpr ⟨hη1, Or.inr ((hRel η hη1 ξ₁ hξ₁1).mpr ?_)⟩, hη1,
          (hRel η hη1 ξ hξ1).mpr ?_⟩
        · rw [hηEq, hBitEff _ hnW _ h12]
          exact fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2
        · rw [hηEq]; exact fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1
    obtain ⟨η, hηH, hηDn⟩ := hHDense Dn hDnM hDnDense
    rcases (ZFSet.mem_sep.mp hηDn).2 with h0 | h1
    · exact ⟨∅, (hMemR _ hnW _ h02).mpr (hHUp η hηH ξ₀ hξ₀1 h0), fun b' hb' => hUniq b' ∅ hb'
        ((hMemR _ hnW _ h02).mpr (hHUp η hηH ξ₀ hξ₀1 h0))⟩
    · exact ⟨zfNat 1, (hMemR _ hnW _ h12).mpr (hHUp η hηH ξ₁ hξ₁1 h1), fun b' hb' =>
        hUniq b' (zfNat 1) hb' ((hMemR _ hnW _ h12).mpr (hHUp η hηH ξ₁ hξ₁1 h1))⟩
  exact ⟨(mem_cantorRealsIn (M := MG)).mpr ⟨hrMG, hrFunc⟩, fun ξ hξH =>
    fsRndReal_inTreeBody_aux hα2 hBitSpec hHSub hHDir hRel hBitEff hMemR hξH⟩

/-- Every stage-`α` generic random real `r_α` avoids every Borel null code `c ∈ M[G_α]`. -/
theorem fsRndReal_avoids_nullCode (M : CTM.{u}) {book eBook bitIdx α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
      (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
    ∀ c ∈ (M.extend Pα hGα).carrier, IsNullCodeIn (M.extend Pα hGα).carrier c →
      ¬ InNullCode (fsRndReal bitIdx (genericSet P₂ G) α) c := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hαSub : α ⊆ aleph2In M.carrier := fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  let MGα := (M.extend Pα hGα).carrier
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  have hSubMGα : M.carrier ⊆ MGα := subset_genericExtension Pα hGα.toIsFilter.one_mem
  have hGαSet : genericSet Pα Gα ∈ MGα := genericSet_mem_genericExtension Pα hGα.toIsFilter
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have heαM : apply eBook α ∈ M.carrier :=
    TransitiveModel.trans (TransitiveModel.funsIn_mem aleph1In_mem
      (fsRndTreeNames_mem aleph2In_mem)) (apply_mem_codomain heBookFunc hα2)
  have hStage := hAllStageWith α hα2
  have heαFunc := hStage.2.2.1
  have hEval := fsRandomStageWith_eval_spec M hBookM hBookFunc hα2 heαM hStage Gα hGα
  have hRel := hEval.1
  have hSurj := hEval.2
  let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
  have hHDense := fsIter_stage_H_meets_dense M hBookM hBookFunc hα2 (hAllGood α hα2) hG
  have hInBody := (fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hα2 hG).2
  dsimp only
  intro c hcMGα hcNull
  have hcM' : c ∈ MGα := hcMGα
  have hcNull' : IsNullCodeIn MGα c := hcNull
  obtain ⟨Tmap, hTmapM, hTmapPair⟩ := fsRndEffTree_map_mem_ext hSubMGα hαM heαM heαFunc hGαSet
    (hSubMGα aleph1In_mem) (fun _ h => h)
  let PowB := TransitiveModel.powersetIn MGα rndBinSeqs.{u}
  have hPowBM : PowB ∈ MGα := TransitiveModel.powersetIn_mem rndBinSeqs_mem
  have hcFn := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hPowBM).mp hcNull'.1).2
  let D := ZFSet.sep (fun η => ∃ T ∈ PowB, ZFSet.pair η T ∈ Tmap ∧
      ∃ k ∈ ZFSet.omega.{u}, ∃ U ∈ PowB, ZFSet.pair k U ∈ c ∧ T ⊆ U) (aleph1In M.carrier)
  have hDM : D ∈ MGα := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ T ∈ ρ 1, ZFSet.pair (ρ 0) T ∈ ρ 2 ∧
          ∃ k ∈ ρ 3, ∃ U ∈ ρ 1, ZFSet.pair k U ∈ ρ 4 ∧ T ⊆ U) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.bex 4 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 7).and
          (PureDelta0.subset 2 0)))))
    have hD1 := hRaw.toDefinable1 (M := MGα) [PowB, Tmap, ZFSet.omega.{u}, c] (by
      simp [hPowBM, hTmapM, TransitiveModel.omega_mem, hcM'])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMGα aleph1In_mem)
  have hDDense : ∀ ξ ∈ aleph1In M.carrier,
      ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα := by
    intro ξ hξ1
    let T := fsRndEffTree (apply eBook α) (genericSet Pα Gα) ξ
    have hTM : T ∈ MGα := fsRndEffTree_mem_ext hSubMGα hαM heαFunc hξ1 hGαSet
    have hTPr := fsRndEffTree_isPrunedTree (apply eBook α) (genericSet Pα Gα) ξ
    have hTPos := fsRndEffTree_posMeas (apply eBook α) (genericSet Pα Gα) ξ
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hTPos
    let Uk := apply c (zfNat.{u} k)
    have hUkP : Uk ∈ PowB := apply_mem_codomain hcFn (zfNat_mem_omega k)
    have hUkM : Uk ∈ MGα := ((TransitiveModel.mem_powersetIn rndBinSeqs_mem).mp hUkP).1
    have hUkSpec := hcNull'.2 k
    have hUkMeas : (k : ℝ) / ((k : ℝ) + 1) ≤ fsRndMeas Uk := by
      unfold fsRndMeas
      refine le_ciInf fun n => ?_
      have hCard := hUkSpec.2 n
      have hPos2 : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
      have hPosK : (0 : ℝ) < (k : ℝ) + 1 := by positivity
      rw [div_le_div_iff₀ hPosK hPos2]
      have hR : ((k * 2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (cantorLevelSet Uk n).card : ℕ) : ℝ) := by
        exact_mod_cast hCard
      push_cast at hR; linarith
    have hInterPos : 0 < fsRndMeas (T ∩ Uk) := by
      have hGe := fsRndMeas_inter_ge_sub T Uk
      have hSub1 : (1 : ℝ) - (k : ℝ) / ((k : ℝ) + 1) = 1 / ((k : ℝ) + 1) := by
        field_simp; ring
      linarith
    have hIT := rndIsTree_inter hTPr.1 hUkSpec.1.1
    let Q := rndPrune (T ∩ Uk)
    have hQM : Q ∈ MGα := rndPrune_mem (TransitiveModel.inter_mem hTM hUkM)
    have hQPr := rndPrune_isPrunedTree_of_pos hIT (fsRndMeas_eq_rndMeas _ ▸ hInterPos)
    have hQPos : 0 < fsRndMeas Q := by
      rw [fsRndMeas_eq_rndMeas, rndMeas_rndPrune hIT]; exact fsRndMeas_eq_rndMeas _ ▸ hInterPos
    obtain ⟨η, hη1, hηEq⟩ := hSurj Q hQM hQPr hQPos
    have hQSubT : Q ⊆ T := fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1
    have hQSubU : Q ⊆ Uk := fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2
    have hkPair : ZFSet.pair (zfNat.{u} k) Uk ∈ c :=
      pair_apply_mem (isFunction_of_isFunc hcFn) ((dom_eq_of_isFunc hcFn).symm ▸ zfNat_mem_omega k)
    refine ⟨η, ZFSet.mem_sep.mpr ⟨hη1, Q,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨hQM, hQPr.1.1⟩,
        (hTmapPair η Q).mpr ⟨hη1, hηEq.symm⟩, zfNat k, zfNat_mem_omega k, Uk, hUkP, hkPair, hQSubU⟩,
      hη1, (hRel η hη1 ξ hξ1).mpr (hηEq ▸ hQSubT)⟩
  obtain ⟨η, hηH, hηD⟩ := hHDense D hDM hDDense
  obtain ⟨_, T, _, hηT, kW, hkW, U, _, hkU, hTU⟩ := ZFSet.mem_sep.mp hηD
  have hTEq : T = fsRndEffTree (apply eBook α) (genericSet Pα Gα) η := ((hTmapPair η T).mp hηT).2
  have hUEq : U = apply c kW := (apply_eq_of_mem (isFunction_of_isFunc hcFn) hkU).symm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
  intro hInNull
  have hBody : InTreeBody (fsRndReal bitIdx (genericSet P₂ G) α) (apply c (zfNat.{u} k)) :=
    fun s hsB hsr => hUEq ▸ hTU (hTEq ▸ hInBody η hηH s hsB hsr)
  exact hInNull k hBody

/-- Every stage-`α` generic random real `r_α` is fresh: `r_α ∉ M[G_α]`. -/
theorem fsRndReal_not_mem_stage (M : CTM.{u}) {book eBook bitIdx α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    (hα2 : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns
      (fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ) hG
    fsRndReal bitIdx (genericSet P₂ G) α ∉ (M.extend Pα hGα).carrier := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hαSub : α ⊆ aleph2In M.carrier := fun _ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  let MGα := (M.extend Pα hGα).carrier
  have : TransitiveModel MGα := (M.extend Pα hGα).model
  have hSubMGα : M.carrier ⊆ MGα := subset_genericExtension Pα hGα.toIsFilter.one_mem
  have hGαSet : genericSet Pα Gα ∈ MGα := genericSet_mem_genericExtension Pα hGα.toIsFilter
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have heαM : apply eBook α ∈ M.carrier :=
    TransitiveModel.trans (TransitiveModel.funsIn_mem aleph1In_mem
      (fsRndTreeNames_mem aleph2In_mem)) (apply_mem_codomain heBookFunc hα2)
  have hStage := hAllStageWith α hα2
  have heαFunc := hStage.2.2.1
  have hEval := fsRandomStageWith_eval_spec M hBookM hBookFunc hα2 heαM hStage Gα hGα
  have hRel := hEval.1
  have hSurj := hEval.2
  let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
  have hHDense := fsIter_stage_H_meets_dense M hBookM hBookFunc hα2 (hAllGood α hα2) hG
  have hProps := fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
    hAllGood hBitM hBitFunc hBitSpec hα2 hG
  let r := fsRndReal bitIdx (genericSet P₂ G) α
  dsimp only
  intro hrMGα
  have hrM' : r ∈ MGα := hrMGα
  have hrF : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) r :=
    ((mem_cantorRealsIn (M := (M.extend P₂ hG).carrier)).mp hProps.1).2
  obtain ⟨Tmap, hTmapM, hTmapPair⟩ := fsRndEffTree_map_mem_ext hSubMGα hαM heαM heαFunc hGαSet
    (hSubMGα aleph1In_mem) (fun _ h => h)
  let PowB := TransitiveModel.powersetIn MGα rndBinSeqs.{u}
  have hPowBM : PowB ∈ MGα := TransitiveModel.powersetIn_mem rndBinSeqs_mem
  let D := ZFSet.sep (fun η => ∃ T ∈ PowB, ZFSet.pair η T ∈ Tmap ∧
      ∃ s ∈ rndBinSeqs.{u}, s ⊆ r ∧ s ∉ T) (aleph1In M.carrier)
  have hDM : D ∈ MGα := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ T ∈ ρ 1, ZFSet.pair (ρ 0) T ∈ ρ 2 ∧
          ∃ s ∈ ρ 3, s ⊆ ρ 4 ∧ s ∉ T) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.bex 4 ((PureDelta0.subset 0 6).and ((PureDelta0.mem 0 1).not))))
    have hD1 := hRaw.toDefinable1 (M := MGα) [PowB, Tmap, rndBinSeqs.{u}, r]
      (by simp [hPowBM, hTmapM, rndBinSeqs_mem, hrM'])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMGα aleph1In_mem)
  have hDDense : ∀ ξ ∈ aleph1In M.carrier,
      ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα := by
    intro ξ hξ1
    let T := fsRndEffTree (apply eBook α) (genericSet Pα Gα) ξ
    have hTM : T ∈ MGα := fsRndEffTree_mem_ext hSubMGα hαM heαFunc hξ1 hGαSet
    have hTPr := fsRndEffTree_isPrunedTree (apply eBook α) (genericSet Pα Gα) ξ
    have hTPos := fsRndEffTree_posMeas (apply eBook α) (genericSet Pα Gα) ξ
    -- Choose `n` with `1 / 2 ^ n < fsRndMeas T`.
    obtain ⟨n, hn⟩ : ∃ n : ℕ, 1 / (2 : ℝ) ^ n < fsRndMeas T := by
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hTPos
      refine ⟨k + 1, lt_trans ?_ hk⟩
      have hPow : (k + 1 : ℝ) < (2 : ℝ) ^ (k + 1) := by
        exact_mod_cast Nat.lt_two_pow_self (n := k + 1)
      exact one_div_lt_one_div_of_lt (by positivity) hPow
    -- `restrict r (zfNat n) = rndOfFinBool v₀` for some `v₀ : Fin n → Bool`.
    have hrnB : restrict r (zfNat.{u} n) ∈ rndLevel (zfNat.{u} n) :=
      restrict_mem_rndLevel_of_cantor hrF n
    obtain ⟨mW, _, hrnF⟩ := mem_finSeqs.mp (ZFSet.mem_sep.mp hrnB).1
    have hmEq : mW = zfNat.{u} n := (dom_eq_of_isFunc hrnF).symm.trans (ZFSet.mem_sep.mp hrnB).2
    subst hmEq
    obtain ⟨v₀, hv₀Eq⟩ := exists_rndOfFinBool hrnF
    -- Some `v ≠ v₀` has `0 < fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool v))`.
    have hExV : ∃ v : Fin n → Bool, v ≠ v₀ ∧
        0 < fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) := by
      by_contra hNone; push Not at hNone
      have hZero : ∀ v : Fin n → Bool, v ≠ v₀ →
          fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v)) = 0 := fun v hv =>
        le_antisymm (hNone v hv) (fsRndMeas_eq_rndMeas _ ▸ rndMeas_nonneg _)
      have hSum := fsRndMeas_inter_cyl_sum hTPr.1 n
      rw [Finset.sum_eq_single v₀ (fun v _ hv => hZero v hv)
        (fun h => (h (Finset.mem_univ _)).elim)] at hSum
      have hLe : fsRndMeas (T ∩ fsRndCylTree (rndOfFinBool.{u} v₀)) ≤ 1 / (2 : ℝ) ^ n := by
        rw [← fsRndMeas_fsRndCylTree (rndOfFinBool_mem_rndLevel v₀),
          fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas]
        exact rndMeas_mono fun _ hz => (ZFSet.mem_inter.mp hz).2
      linarith
    obtain ⟨v, hvv₀, hvPos⟩ := hExV
    have hvB : rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
      (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).1
    have hIT := rndIsTree_inter hTPr.1 (fsRndCylTree_isPrunedTree hvB).1
    let Q := rndPrune (T ∩ fsRndCylTree (rndOfFinBool.{u} v))
    have hQM : Q ∈ MGα := rndPrune_mem (TransitiveModel.inter_mem hTM
      (fsRndCylTree_mem (rndOfFinBool_mem_M v)))
    have hQPr := rndPrune_isPrunedTree_of_pos hIT (fsRndMeas_eq_rndMeas _ ▸ hvPos)
    have hQPos : 0 < fsRndMeas Q := by
      rw [fsRndMeas_eq_rndMeas, rndMeas_rndPrune hIT]; exact fsRndMeas_eq_rndMeas _ ▸ hvPos
    obtain ⟨η, hη1, hηEq⟩ := hSurj Q hQM hQPr hQPos
    have hrnNotQ : restrict r (zfNat.{u} n) ∉ Q := fun hIn => by
      have hInC := (ZFSet.mem_inter.mp (ZFSet.sep_subset hIn)).2
      rw [hv₀Eq] at hInC
      have hvEq : v₀ = v := funext ((mem_rndLevelSet_cyl_iff le_rfl v v₀).mp
        (mem_rndLevelSet.mpr hInC))
      exact hvv₀ hvEq.symm
    refine ⟨η, ZFSet.mem_sep.mpr ⟨hη1, Q,
        (TransitiveModel.mem_powersetIn rndBinSeqs_mem).mpr ⟨hQM, hQPr.1.1⟩,
        (hTmapPair η Q).mpr ⟨hη1, hηEq.symm⟩, restrict r (zfNat.{u} n),
        restrict_mem_rndBinSeqs_of_cantor hrF n, fun _ hz => (mem_restrict.mp hz).1, hrnNotQ⟩,
      hη1, (hRel η hη1 ξ hξ1).mpr (hηEq ▸ fun _ hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1)⟩
  obtain ⟨η, hηH, hηD⟩ := hHDense D hDM hDDense
  obtain ⟨_, T, _, hηT, s, hsB, hsr, hsNot⟩ := ZFSet.mem_sep.mp hηD
  have hTEq : T = fsRndEffTree (apply eBook α) (genericSet Pα Gα) η := ((hTmapPair η T).mp hηT).2
  exact hsNot (hTEq ▸ hProps.2 η hηH s hsB hsr)

/-- The map `α ↦ fsRndReal bitIdx (genericSet P₂ G) α` injects `ω₂^M` into `cantorRealsIn MG`. -/
theorem fsRndReal_inj_aleph2 (M : CTM.{u}) {book eBook bitIdx : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookFunc : ZFSet.IsFunc (aleph2In M.carrier)
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (fsRndTreeNames M.carrier (aleph2In M.carrier))) eBook)
    (hAllStageWith : ∀ γ ∈ aleph2In M.carrier,
      FSRandomStageWith M.carrier γ (fsIterLe M.carrier book γ) (apply book γ) (apply eBook γ))
    (hAllGood : ∀ γ ∈ aleph2In M.carrier,
      FSStageGood M.carrier γ (fsIterLe M.carrier book γ) (apply book γ))
    (hBitM : bitIdx ∈ M.carrier)
    (hBitFunc : ZFSet.IsFunc
      (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)))
      (aleph1In M.carrier) bitIdx)
    (hBitSpec : ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
      let ξ := apply bitIdx (ZFSet.pair γ (ZFSet.pair n b))
      ξ ∈ aleph1In M.carrier ∧ ξ ≠ ∅ ∧
        ZFSet.pair ξ (fsRndConstName (fsRndBitTree n b)) ∈ apply eBook γ)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
    HasInjectionIn (M.extend P₂ hG).carrier (aleph2In M.carrier)
      (cantorRealsIn (M.extend P₂ hG).carrier) := by
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hSubMG : M.carrier ⊆ MG := subset_genericExtension P₂ hG.toIsFilter.one_mem
  have hGSetMG : genericSet P₂ G ∈ MG := genericSet_mem_genericExtension P₂ hG.toIsFilter
  have h2MG : aleph2In M.carrier ∈ MG := hSubMG aleph2In_mem
  have h1MG : aleph1In M.carrier ∈ MG := hSubMG aleph1In_mem
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hTwoMG : zfNat.{u} 2 ∈ MG := TransitiveModel.trans hWMG (zfNat_mem_omega 2)
  have hCMG : cantorRealsIn MG ∈ MG := cantorRealsIn_mem
  let NB := ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)
  have hNBMG : NB ∈ MG := TransitiveModel.prod_mem hWMG hTwoMG
  let DomB := ZFSet.prod (aleph2In M.carrier) NB
  have hDomBMG : DomB ∈ MG := TransitiveModel.prod_mem h2MG hNBMG
  let GSet := genericSet P₂ G
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M.carrier, ∃ r ∈ cantorRealsIn MG,
      pr = ZFSet.pair α r ∧ r = fsRndReal bitIdx GSet α)
    (ZFSet.prod (aleph2In M.carrier) (cantorRealsIn MG))
  have hfMG : f ∈ MG := by
    -- Express `r = fsRndReal bitIdx GSet α` by PureDelta0 inside `ω₂ × cantorRealsIn MG`.
    -- `0=r, 1=α, 2=pr, 3=ω₂, 4=C, 5=ω, 6=2, 7=NB, 8=DomB, 9=ω₁, 10=bitIdx, 11=GSet`
    let hIn (in_ ib iα iNB iDom i1 iBit iG : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ nb ∈ ρ iNB, nb = ZFSet.pair (ρ in_) (ρ ib) ∧
        ∃ k ∈ ρ iDom, k = ZFSet.pair (ρ iα) nb ∧
        ∃ ξ ∈ ρ i1, ZFSet.pair k ξ ∈ ρ iBit ∧
        ∃ p ∈ ρ iG, ZFSet.pair (ρ iα) ξ ∈ p) :=
      PureDelta0.bex iNB ((PureDelta0.isPair (in_ + 1) (ib + 1) 0).and
        (PureDelta0.bex (iDom + 1) ((PureDelta0.isPair (iα + 2) 1 0).and
          (PureDelta0.bex (i1 + 2) ((PureDelta0.pair_mem 1 0 (iBit + 3)).and
            (PureDelta0.bex (iG + 3) (PureDelta0.pair_mem (iα + 4) 1 0)))))))
    have hDir1 := PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
      ((PureDelta0.isPair 1 0 2).and (hIn 1 0 4 10 11 12 13 14))))
    have hDir2 := PureDelta0.ball 5 (PureDelta0.ball 7
      ((hIn 1 0 3 9 10 11 12 13).imp (PureDelta0.pair_mem 1 0 2)))
    have hRaw := PureDelta0.bex 1 (PureDelta0.bex 3
      ((PureDelta0.isPair 1 0 2).and (hDir1.and hDir2)))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph2In M.carrier, cantorRealsIn MG, ZFSet.omega.{u}, zfNat.{u} 2, NB, DomB,
        aleph1In M.carrier, bitIdx, genericSet P₂ G]
      (by simp [h2MG, hCMG, hWMG, hTwoMG, hNBMG, hDomBMG, h1MG, hSubMG hBitM, hGSetMG])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem h2MG hCMG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun hα2 =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ => ?_
    have hBitIff : ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ zfNat.{u} 2,
        (∃ nb ∈ NB, nb = ZFSet.pair n b ∧ ∃ k ∈ DomB, k = ZFSet.pair α nb ∧
          ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair k ξ ∈ bitIdx ∧ ∃ p ∈ GSet, ZFSet.pair α ξ ∈ p) ↔
        ∃ p ∈ GSet, ZFSet.pair α (apply bitIdx (ZFSet.pair α (ZFSet.pair n b))) ∈ p := by
      intro n hn b hb
      have hnb : ZFSet.pair n b ∈ NB := ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩
      have hk : ZFSet.pair α (ZFSet.pair n b) ∈
          ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2)) :=
        ZFSet.pair_mem_prod.mpr ⟨hα2, hnb⟩
      have hApp := pair_apply_mem (isFunction_of_isFunc hBitFunc)
        ((dom_eq_of_isFunc hBitFunc).symm ▸ hk)
      constructor
      · rintro ⟨_, _, rfl, _, _, rfl, ξ, _, hξBit, p, hpG, hαξ⟩
        rw [(isFunction_of_isFunc hBitFunc).2 _ _ _ hξBit hApp] at hαξ; exact ⟨p, hpG, hαξ⟩
      · rintro ⟨p, hpG, hαξ⟩
        exact ⟨_, hnb, rfl, _, hk, rfl, _, apply_mem_codomain hBitFunc hk, hApp, p, hpG, hαξ⟩
    constructor
    · rintro ⟨h1, h2⟩
      ext z; unfold fsRndReal; rw [ZFSet.mem_sep]
      constructor
      · intro hz
        obtain ⟨n, hn, b, hb, rfl, hEx⟩ := h1 z hz
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩, n, hn, b, hb, rfl, (hBitIff n hn b hb).mp hEx⟩
      · rintro ⟨_, n, hn, b, hb, rfl, hEx⟩
        exact h2 n hn b hb ((hBitIff n hn b hb).mpr hEx)
    · rintro rfl
      refine ⟨fun z hz => ?_, fun n hn b hb hEx => ?_⟩
      · obtain ⟨_, n, hn, b, hb, rfl, hEx⟩ := ZFSet.mem_sep.mp hz
        exact ⟨n, hn, b, hb, rfl, (hBitIff n hn b hb).mpr hEx⟩
      · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩,
          n, hn, b, hb, rfl, (hBitIff n hn b hb).mp hEx⟩
  refine ⟨f, hfMG, ⟨ZFSet.sep_subset, fun α hα2 => ?_⟩, fun α₁ hα₁2 α₂ hα₂2 r _ h1 h2 => ?_⟩
  · have hrC := (fsRndReal_mem_cantorRealsIn M hBookM hBookFunc heBookFunc hAllStageWith
      hAllGood hBitM hBitFunc hBitSpec hα2 hG).1
    refine ⟨fsRndReal bitIdx GSet α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hrC⟩,
        α, hα2, _, hrC, rfl, rfl⟩, fun r' hr' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  · obtain ⟨_, _, _, _, _, hp1, rfl⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hp2, hEq⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, hEqR⟩ := ZFSet.pair_inj.mp hp2
    have hEqReal : fsRndReal bitIdx GSet α₁ = fsRndReal bitIdx GSet α₂ := hEqR.trans hEq
    -- Show `α₁ ∈ α₂ → fsRndReal α₁ ∈ MG_{α₂}`, contradicting `fsRndReal α₂ ∉ MG_{α₂}`.
    have hNotLt : ∀ γ₁ ∈ aleph2In M.carrier, ∀ γ₂ ∈ aleph2In M.carrier, γ₁ ∈ γ₂ →
        fsRndReal bitIdx GSet γ₁ ≠ fsRndReal bitIdx GSet γ₂ := by
      intro γ₁ hγ₁2 γ₂ hγ₂2 hlt hEq'
      have hγ₁SuccSub : insert γ₁ γ₁ ⊆ γ₂ := fun δ hδ =>
        (ZFSet.mem_insert_iff.mp hδ).elim (fun h => h ▸ hlt)
          (fun h => (isOrdinal_aleph2In.mem hγ₂2).isTransitive _ hlt h)
      have hγ₁1M : insert γ₁ γ₁ ∈ M.carrier :=
        TransitiveModel.trans aleph2In_mem (succ_mem_aleph2In hγ₁2)
      let hγ₂Ins : γ₂ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
        ZFSet.mem_insert_of_mem _ hγ₂2
      let Pγ₂ := fsIterPoset M.carrier book hBookM hBookFunc γ₂ hγ₂Ins
      let Gγ₂ : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier γ₂ }
      have hGγ₂ : IsGeneric Pγ₂ Gγ₂ := fsIter_generic_restrict hBookM hBookFunc hω2Ins hγ₂Ins
        (fun _ hδ => isOrdinal_aleph2In.isTransitive _ hγ₂2 hδ) hG
      let hγ₁1Ins : insert γ₁ γ₁ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
        ZFSet.mem_insert_of_mem _ (succ_mem_aleph2In hγ₁2)
      let Pγ₁1 := fsIterPoset M.carrier book hBookM hBookFunc (insert γ₁ γ₁) hγ₁1Ins
      let Gγ₁1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert γ₁ γ₁) }
      have hGγ₁1 : IsGeneric Pγ₁1 Gγ₁1 := fsIter_generic_restrict hBookM hBookFunc hω2Ins hγ₁1Ins
        (fun _ hδ => isOrdinal_aleph2In.isTransitive _ (succ_mem_aleph2In hγ₁2) hδ) hG
      have hGSetSub : genericSet Pγ₁1 Gγ₁1 =
          genericSet Pγ₂ Gγ₂ ∩ fsDomain M.carrier (insert γ₁ γ₁) := by
        ext p; rw [ZFSet.mem_inter, mem_genericSet hGγ₁1.toIsFilter.subset,
          mem_genericSet hGγ₂.toIsFilter.subset]
        exact ⟨fun ⟨hpG, hp1⟩ => ⟨⟨hpG, fsDomain_mono hγ₁1M
            (TransitiveModel.trans aleph2In_mem hγ₂2) hγ₁SuccSub hp1⟩, hp1⟩,
          fun ⟨⟨hpG, _⟩, hp1⟩ => ⟨hpG, hp1⟩⟩
      let MGγ₂ := (M.extend Pγ₂ hGγ₂).carrier
      have : TransitiveModel MGγ₂ := (M.extend Pγ₂ hGγ₂).model
      have hSub2 : M.carrier ⊆ MGγ₂ := subset_genericExtension Pγ₂ hGγ₂.toIsFilter.one_mem
      have hG1In2 : genericSet Pγ₁1 Gγ₁1 ∈ MGγ₂ := hGSetSub ▸ TransitiveModel.inter_mem
        (genericSet_mem_genericExtension Pγ₂ hGγ₂.toIsFilter) (hSub2 (fsDomain_mem hγ₁1M))
      have hr1In2 : fsRndReal bitIdx GSet γ₁ ∈ MGγ₂ := by
        rw [fsRndReal_eq_stage_succ M hBookM hBookFunc hγ₁2 hG]
        exact fsRndReal_mem_ext hSub2 hBitM hBitFunc hγ₁2 hG1In2
      exact fsRndReal_not_mem_stage M hBookM hBookFunc heBookFunc hAllStageWith hAllGood
        hBitM hBitFunc hBitSpec hγ₂2 hG (hEq' ▸ hr1In2)
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hα₁2)
        (isOrdinal_aleph2In.mem hα₂2) with hlt | rfl | hgt
    · exact (hNotLt α₁ hα₁2 α₂ hα₂2 hlt hEqReal).elim
    · rfl
    · exact (hNotLt α₂ hα₂2 α₁ hα₁2 hgt hEqReal.symm).elim

end FSRandomReal

end TopologyByExample.Forcing
