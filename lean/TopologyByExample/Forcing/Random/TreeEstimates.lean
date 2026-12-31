/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Random.MeasureAlgebra
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Cardinals.Injection
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Measures of cylinders and intersections of binary trees

A prefix or a single prescribed bit determines a cylinder. We compute its measure and
decompose tree measure into a sum over all cylinders of a fixed length. This gives
high-density cylinders, bounds for intersections within a cylinder and an antichain bound.
All the estimates use the level densities and `rndMeas` of `Random.TreeMeasure`.

These results were written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) consolidated the results and revised the proofs
under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open ZFSet

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Prefix cylinders -/

/-- Basic cylinder tree in `2^{<ω}` determined by a finite binary sequence `s`. -/
def rndPrefixTree (s : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => t ⊆ s ∨ s ⊆ t) rndBinSeqs.{u}

/-- `rndPrefixTree s` belongs to any transitive model containing `s`. -/
theorem rndPrefixTree_mem {s : ZFSet.{u}} (hsM : s ∈ M) : rndPrefixTree s ∈ M := by
  have hD1 := ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)).toDefinable1 (M := M) [s]
    (by simp [hsM])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) rndBinSeqs_mem

/-- Helper: every `t ∈ rndBinSeqs` with `t ⊆ s` or `s ⊆ t` extends in `rndPrefixTree s`. -/
private theorem rndPrefixTree_extend {s t : ZFSet.{u}} (hsB : s ∈ rndBinSeqs.{u})
    (htB : t ∈ rndBinSeqs.{u}) (hCmp : t ⊆ s ∨ s ⊆ t) :
    ∃ b ∈ zfNat.{u} 2, insert (ZFSet.pair (dom t) b) t ∈ rndPrefixTree s := by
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

/-- Every basic cylinder `rndPrefixTree s` (`s ∈ rndBinSeqs`) is a pruned binary tree. -/
theorem rndPrefixTree_isPrunedTree {s : ZFSet.{u}} (hsB : s ∈ rndBinSeqs.{u}) :
    rndIsPrunedTree (rndPrefixTree s) := by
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
    exact rndPrefixTree_extend hsB htB hCmp

/-- Helper: for `m ≤ k` and `v : Fin m → Bool`, `w : Fin k → Bool` belongs to
`rndLevelSet (rndPrefixTree (rndOfFinBool v)) k` iff `w` extends `v`. -/
theorem mem_rndLevelSet_cyl_iff {m k : ℕ} (hmk : m ≤ k) (v : Fin m → Bool)
    (w : Fin k → Bool) :
    w ∈ rndLevelSet (rndPrefixTree (rndOfFinBool.{u} v)) k ↔
      ∀ i : Fin m, w ⟨i.val, lt_of_lt_of_le i.isLt hmk⟩ = v i := by
  rw [mem_rndLevelSet, rndPrefixTree, ZFSet.mem_sep]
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

/-- Above its defining level a cylinder has constant density. -/
theorem rndDensity_rndPrefixTree {n k : ℕ} {s : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat n))
    (hnk : n ≤ k) : rndDensity (rndPrefixTree s) k = 1 / (2 : ℝ) ^ n := by
  obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega n)).mp hs)
  let e : (Fin (k - n) → Bool) ↪ (Fin k → Bool) :=
    ⟨fun u i => if h : i.val < n then v ⟨i.val, h⟩ else u ⟨i.val - n, by omega⟩, fun u₁ u₂ h => by
      funext j
      have hj := congr_fun h ⟨n + j.val, by omega⟩
      simp only [Nat.not_lt.mpr (Nat.le_add_right n j.val), ↓reduceDIte,
        Nat.add_sub_cancel_left] at hj
      exact hj⟩
  have hMap : rndLevelSet (rndPrefixTree (rndOfFinBool.{u} v)) k = Finset.univ.map e := by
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

/-- The measure of a cylinder of length `n` is `1 / 2 ^ n`. -/
theorem rndMeas_rndPrefixTree {n : ℕ} {s : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat n)) :
    rndMeas (rndPrefixTree s) = 1 / (2 : ℝ) ^ n := by
  have hTree := (rndPrefixTree_isPrunedTree (ZFSet.mem_sep.mp hs).1).1
  have hn := rndDensity_rndPrefixTree hs le_rfl
  refine le_antisymm ((rndMeas_le_density _ n).trans hn.le) (le_rndMeas_iff.mpr fun k ↦ ?_)
  rcases le_total n k with h | h
  · exact (rndDensity_rndPrefixTree hs h).ge
  · exact hn.ge.trans (rndDensity_antitone hTree h)

/-- Every basic cylinder tree `rndPrefixTree s` (`s ∈ rndBinSeqs`) has positive measure. -/
theorem rndMeas_rndPrefixTree_pos {s : ZFSet.{u}} (hsB : s ∈ rndBinSeqs.{u}) :
    0 < rndMeas (rndPrefixTree s) := by
  obtain ⟨nW, hnW, hsF⟩ := mem_finSeqs.mp hsB
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hnW
  rw [rndMeas_rndPrefixTree (ZFSet.mem_sep.mpr ⟨hsB, dom_eq_of_isFunc hsF⟩)]
  positivity

/-- Finite additivity of tree measure across level-`n` cylinders:
`rndMeas T = ∑ v : Fin n → Bool, rndMeas (T ∩ rndPrefixTree (rndOfFinBool v))`. -/
theorem rndMeas_inter_cyl_sum {T : ZFSet.{u}} (hT : rndIsTree T) (n : ℕ) :
    rndMeas T = ∑ v : Fin n → Bool, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) := by
  have hDensEq : ∀ k ≥ n,
      (∑ v : Fin n → Bool, rndDensity (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) k) =
        rndDensity T k := by
    intro k hnk
    unfold rndDensity
    rw [← Finset.sum_div]
    congr 1
    have hPart : (rndLevelSet T k).card =
        ∑ v : Fin n → Bool, (rndLevelSet (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) k).card := by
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
        rndDensity (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) k <
          rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) + ε' := fun v =>
      exists_rndDensity_lt (by linarith)
    choose kv hkv using hEx
    let K : ℕ := max n (Finset.univ.sup kv)
    have hKn : n ≤ K := le_max_left _ _
    calc rndMeas T ≤ rndDensity T K := rndMeas_le_density T K
      _ = ∑ v : Fin n → Bool, rndDensity (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) K :=
          (hDensEq K hKn).symm
      _ ≤ ∑ v : Fin n → Bool, rndDensity (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) (kv v) := by
          refine Finset.sum_le_sum fun v _ => rndDensity_antitone (rndIsTree_inter hT
            (rndPrefixTree_isPrunedTree (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).1).1) ?_
          exact (Finset.le_sup (f := kv) (Finset.mem_univ v)).trans (le_max_right _ _)
      _ ≤ ∑ v : Fin n → Bool, (rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) + ε') :=
          Finset.sum_le_sum fun v _ => (hkv v).le
      _ = (∑ v : Fin n → Bool, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v))) + ε := by
          rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fun,
            Fintype.card_bool, Fintype.card_fin, nsmul_eq_mul]
          dsimp only [ε']; push_cast; field_simp
  · rw [le_rndMeas_iff]; intro k
    let m : ℕ := max k n
    calc ∑ v : Fin n → Bool, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v))
        ≤ ∑ v : Fin n → Bool, rndDensity (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) m :=
          Finset.sum_le_sum fun v _ => rndMeas_le_density _ m
      _ = rndDensity T m := hDensEq m (le_max_right k n)
      _ ≤ rndDensity T k := rndDensity_antitone hT (le_max_left k n)

/-- **High-density cylinders.** For any tree `T` with
`0 < rndMeas T` and any `θ ∈ (0, 1)`, there is a basic cylinder `s ∈ rndLevel (zfNat n)` in which
`T` has relative density strictly above `θ`:
`θ * (1 / 2 ^ n) < rndMeas (T ∩ rndPrefixTree s)`. -/
theorem rnd_exists_dense_cyl {T : ZFSet.{u}} (hT : rndIsTree T) (hPos : 0 < rndMeas T)
    {θ : ℝ} (hθ0 : 0 < θ) (hθ1 : θ < 1) :
    ∃ n : ℕ, ∃ s ∈ rndLevel (zfNat.{u} n),
      θ * (1 / (2 : ℝ) ^ n) < rndMeas (T ∩ rndPrefixTree s) := by
  have hLt : rndMeas T < rndMeas T / θ := (lt_div_iff₀ hθ0).mpr (by nlinarith)
  obtain ⟨n, hn⟩ := exists_rndDensity_lt hLt
  by_contra hNone; push Not at hNone
  have hZeroOff : ∀ v : Fin n → Bool, v ∉ rndLevelSet T n →
      rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) = 0 := by
    intro v hvNot
    apply le_antisymm _ (rndMeas_nonneg _)
    have hLe := rndMeas_le_density (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) n
    have hEmpty : rndLevelSet (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) n = ∅ := by
      ext w; simp only [Finset.notMem_empty, iff_false, mem_rndLevelSet, ZFSet.mem_inter]
      rintro ⟨hwT, hwC⟩
      have hwv : w = v := funext ((mem_rndLevelSet_cyl_iff le_rfl v w).mp (mem_rndLevelSet.mpr hwC))
      exact hvNot (mem_rndLevelSet.mpr (hwv ▸ hwT))
    unfold rndDensity at hLe; rw [hEmpty, Finset.card_empty] at hLe; simpa using hLe
  have hSum : rndMeas T ≤ θ * rndDensity T n := by
    rw [rndMeas_inter_cyl_sum hT n]
    calc ∑ v : Fin n → Bool, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v))
        = ∑ v ∈ rndLevelSet T n, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) :=
          (Finset.sum_subset (Finset.subset_univ _) fun v _ hv => hZeroOff v hv).symm
      _ ≤ ∑ _v ∈ rndLevelSet T n, θ * (1 / (2 : ℝ) ^ n) :=
          Finset.sum_le_sum fun v _ => hNone n (rndOfFinBool.{u} v) (rndOfFinBool_mem_rndLevel v)
      _ = ((rndLevelSet T n).card : ℝ) * (θ * (1 / (2 : ℝ) ^ n)) := by
          simp [Finset.sum_const]
      _ = θ * rndDensity T n := by unfold rndDensity; ring
  have : θ * rndDensity T n < rndMeas T := by
    have := (lt_div_iff₀ hθ0).mp hn; linarith
  linarith

/-! ## Single-bit cylinders -/

/-- The single-bit cylinder tree `{ t ∈ 2^{<ω} | n ∈ dom t → (n, b) ∈ t }`. -/
def rndBitTree (n b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => n ∈ dom t → ZFSet.pair n b ∈ t) rndBinSeqs.{u}

/-- `rndBitTree n b` belongs to any transitive model containing `n` and `b`. -/
theorem rndBitTree_mem {n b : ZFSet.{u}} (hnM : n ∈ M) (hbM : b ∈ M) :
    rndBitTree n b ∈ M := by
  have hD1 := ((PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 2 0)).toDefinable1 (M := M)
    [n, b] (by simp [hnM, hbM])
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]) rndBinSeqs_mem

/-- Every `rndBitTree (zfNat n) b` (`b ∈ zfNat 2`) is a pruned binary tree. -/
theorem rndBitTree_isPrunedTree (n : ℕ) {b : ZFSet.{u}} (hb2 : b ∈ zfNat.{u} 2) :
    rndIsPrunedTree (rndBitTree (zfNat.{u} n) b) := by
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

/-- Helper: `rndMeas (rndBitTree (zfNat n) b) = 1 / 2` for `b ∈ zfNat 2`. -/
theorem rndMeas_rndBitTree (n : ℕ) {b : ZFSet.{u}} (hb2 : b ∈ zfNat.{u} 2) :
    rndMeas (rndBitTree (zfNat.{u} n) b) = 1 / 2 := by
  classical
  have hTree := (rndBitTree_isPrunedTree n hb2).1
  rw [rndMeas_inter_cyl_sum hTree (n + 1)]
  let flag : Bool := if b = ∅ then false else true
  have hFlag : (if flag then zfNat.{u} 1 else ∅) = b := by
    rcases eq_zero_or_one_of_mem_two hb2 with rfl | rfl
    · simp [flag]
    · have hne : zfNat.{u} 1 ≠ ∅ := zfNat_zero_ne_zfNat_one.symm
      simp [flag, hne]
  have hTerm : ∀ v : Fin (n + 1) → Bool,
      rndMeas (rndBitTree (zfNat.{u} n) b ∩ rndPrefixTree (rndOfFinBool.{u} v)) =
        if v ⟨n, Nat.lt_succ_self n⟩ = flag then 1 / (2 : ℝ) ^ (n + 1) else 0 := by
    intro v
    split_ifs with hv
    · have hSub : rndPrefixTree (rndOfFinBool.{u} v) ⊆ rndBitTree (zfNat.{u} n) b := by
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
      have hEq : rndBitTree (zfNat.{u} n) b ∩ rndPrefixTree (rndOfFinBool.{u} v) =
          rndPrefixTree (rndOfFinBool.{u} v) :=
        ZFSet.ext fun z => ⟨fun hz => (ZFSet.mem_inter.mp hz).2,
          fun hz => ZFSet.mem_inter.mpr ⟨hSub hz, hz⟩⟩
      rw [hEq, rndMeas_rndPrefixTree (rndOfFinBool_mem_rndLevel v)]
    · apply le_antisymm _ (rndMeas_nonneg _)
      have hLe := rndMeas_le_density
        (rndBitTree (zfNat.{u} n) b ∩ rndPrefixTree (rndOfFinBool.{u} v)) (n + 1)
      have hEmp : rndLevelSet
          (rndBitTree (zfNat.{u} n) b ∩ rndPrefixTree (rndOfFinBool.{u} v)) (n + 1) = ∅ := by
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

/-- The intersection of `rndBitTree (zfNat n) ∅` and `rndBitTree (zfNat n) (zfNat 1)` has
measure `0`. -/
theorem rndMeas_rndBitTree_disjoint (n : ℕ) :
    rndMeas (rndBitTree (zfNat.{u} n) ∅ ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1)) = 0 := by
  apply le_antisymm _ (rndMeas_nonneg _)
  have hLe := rndMeas_le_density
    (rndBitTree (zfNat.{u} n) ∅ ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1)) (n + 1)
  have hEmp : rndLevelSet
      (rndBitTree (zfNat.{u} n) ∅ ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1)) (n + 1) = ∅ := by
    ext w; simp only [Finset.notMem_empty, iff_false, mem_rndLevelSet, ZFSet.mem_inter]
    rintro ⟨h0, h1⟩
    have hnDom : zfNat.{u} n ∈ dom (rndOfFinBool.{u} w) := by
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc w)]; exact zfNat_mem_iff.mpr (Nat.lt_succ_self n)
    exact zfNat_zero_ne_zfNat_one ((isFunction_of_isFunc (rndOfFinBool_isFunc w)).2 _ _ _
      ((ZFSet.mem_sep.mp h0).2 hnDom) ((ZFSet.mem_sep.mp h1).2 hnDom))
  unfold rndDensity at hLe; rw [hEmp, Finset.card_empty] at hLe; simpa using hLe

/-- For any tree `T`, `rndMeas T ≤ rndMeas (T ∩ rndBitTree (zfNat n) ∅) +
rndMeas (T ∩ rndBitTree (zfNat n) (zfNat 1))`. -/
theorem rndMeas_le_add_bitTree {T : ZFSet.{u}} (hT : rndIsTree T) (n : ℕ) :
    rndMeas T ≤ rndMeas (T ∩ rndBitTree (zfNat.{u} n) ∅) +
      rndMeas (T ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1)) := by
  rw [rndMeas_inter_cyl_sum hT (n + 1)]
  let S0 := Finset.univ.filter (fun v : Fin (n + 1) → Bool => v ⟨n, Nat.lt_succ_self n⟩ = false)
  let S1 := Finset.univ.filter (fun v : Fin (n + 1) → Bool => v ⟨n, Nat.lt_succ_self n⟩ = true)
  have hPart : (∑ v : Fin (n + 1) → Bool, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v))) =
      (∑ v ∈ S0, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v))) +
      (∑ v ∈ S1, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v))) := by
    rw [← Finset.sum_union (Finset.disjoint_filter.mpr fun v _ h0 h1 => by simp [h0] at h1)]
    congr 1; ext v; simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ,
      true_and]; cases v ⟨n, Nat.lt_succ_self n⟩ <;> simp
  rw [hPart]
  have hSubBit : ∀ (v : Fin (n + 1) → Bool) (b : ZFSet.{u}),
      (if v ⟨n, Nat.lt_succ_self n⟩ then zfNat.{u} 1 else ∅) = b →
      T ∩ rndPrefixTree (rndOfFinBool.{u} v) ⊆
        (T ∩ rndBitTree (zfNat.{u} n) b) ∩ rndPrefixTree (rndOfFinBool.{u} v) := by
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
  have hLe0 : ∑ v ∈ S0, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) ≤
      rndMeas (T ∩ rndBitTree (zfNat.{u} n) ∅) := by
    rw [rndMeas_inter_cyl_sum (rndIsTree_inter hT
      (rndBitTree_isPrunedTree n zero_mem_two).1) (n + 1)]
    calc ∑ v ∈ S0, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v))
        ≤ ∑ v ∈ S0, rndMeas ((T ∩ rndBitTree (zfNat.{u} n) ∅) ∩
            rndPrefixTree (rndOfFinBool.{u} v)) := Finset.sum_le_sum fun v hv => by
          exact rndMeas_mono (hSubBit v ∅ (by simp [(Finset.mem_filter.mp hv).2]))
      _ ≤ ∑ v : Fin (n + 1) → Bool, rndMeas ((T ∩ rndBitTree (zfNat.{u} n) ∅) ∩
            rndPrefixTree (rndOfFinBool.{u} v)) := Finset.sum_le_univ_sum_of_nonneg fun v =>
          rndMeas_nonneg _
  have hLe1 : ∑ v ∈ S1, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v)) ≤
      rndMeas (T ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1)) := by
    rw [rndMeas_inter_cyl_sum (rndIsTree_inter hT
      (rndBitTree_isPrunedTree n (zfNat_mem_iff.mpr (by omega))).1) (n + 1)]
    calc ∑ v ∈ S1, rndMeas (T ∩ rndPrefixTree (rndOfFinBool.{u} v))
        ≤ ∑ v ∈ S1, rndMeas ((T ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1)) ∩
            rndPrefixTree (rndOfFinBool.{u} v)) := Finset.sum_le_sum fun v hv => by
          exact rndMeas_mono (hSubBit v (zfNat 1) (by simp [(Finset.mem_filter.mp hv).2]))
      _ ≤ ∑ v : Fin (n + 1) → Bool, rndMeas ((T ∩ rndBitTree (zfNat.{u} n) (zfNat.{u} 1)) ∩
            rndPrefixTree (rndOfFinBool.{u} v)) := Finset.sum_le_univ_sum_of_nonneg fun v =>
          rndMeas_nonneg _
  linarith

/-! ## Intersections inside one cylinder -/

/-- A node of a cylinder at or above its defining level extends the defining string. -/
theorem cyl_sub_of_mem_ge {n m : ℕ} {s : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hmn : n ≤ m) {f : Fin m → Bool} (hf : rndOfFinBool.{u} f ∈ rndPrefixTree s) :
    s ⊆ rndOfFinBool.{u} f := by
  have hsF := (mem_rndLevel (zfNat_mem_omega n)).mp hs
  have hDomS := dom_eq_of_isFunc hsF
  rcases (ZFSet.mem_sep.mp hf).2 with h | h
  · intro z hz
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
    have haD : a ∈ dom (rndOfFinBool.{u} f) := by
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc f)]
      exact zfNat_subset_iff.mpr hmn (hDomS ▸ mem_dom.mpr ⟨b, hz⟩)
    obtain ⟨b', hb'⟩ := mem_dom.mp haD
    exact ((isFunction_of_isFunc hsF).2 a b b' hz (h hb')) ▸ hb'
  · exact h

/-- `rndMeas (A ∩ B)` inside a cylinder `rndPrefixTree s` satisfies
`rndMeas A + rndMeas B - 1 / 2^n ≤ rndMeas (A ∩ B)`. -/
theorem rndMeas_inter_cyl_ge {n : ℕ} {s A B : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hASub : A ⊆ rndPrefixTree s) (hBSub : B ⊆ rndPrefixTree s) :
    rndMeas A + rndMeas B - 1 / (2 : ℝ) ^ n ≤ rndMeas (A ∩ B) := by
  refine le_rndMeas_iff.mpr fun m ↦ ?_
  have hA := rndMeas_le_density A m
  have hB := rndMeas_le_density B m
  by_cases hmn : n ≤ m
  · have hsub : A ∪ B ⊆ rndPrefixTree s := fun _ h ↦
      (ZFSet.mem_union.mp h).elim (fun ha ↦ hASub ha) (fun hb ↦ hBSub hb)
    have hu : rndDensity (A ∪ B) m ≤ rndDensity (rndPrefixTree s) m := by
      unfold rndDensity rndLevelSet
      gcongr
    rw [rndDensity_rndPrefixTree hs hmn] at hu
    linarith [rndDensity_union_add_inter A B m]
  -- Below this level there is at most one possible node in either set.
  have hsF := (mem_rndLevel (zfNat_mem_omega n)).mp hs
  have hsub {f : Fin m → Bool} (hf : rndOfFinBool.{u} f ∈ rndPrefixTree s) :
      rndOfFinBool.{u} f ⊆ s := by
    rcases (ZFSet.mem_sep.mp hf).2 with h | h
    · exact h
    have hd := finSeqs_subset_dom_of_subset h
    rw [dom_eq_of_isFunc hsF, dom_eq_of_isFunc (rndOfFinBool_isFunc f)] at hd
    exact (hmn (zfNat_subset_iff.mp hd)).elim
  have ha := (rndMeas_mono hASub).trans (rndMeas_rndPrefixTree hs).le
  have hb := (rndMeas_mono hBSub).trans (rndMeas_rndPrefixTree hs).le
  by_cases hex : (rndLevelSet A m).Nonempty
  · obtain ⟨f, hf⟩ := hex
    have he : rndLevelSet (A ∩ B) m = rndLevelSet B m := by
      ext g
      rw [mem_rndLevelSet, mem_rndLevelSet, ZFSet.mem_inter]
      refine and_iff_right_of_imp fun hg ↦ ?_
      have hfa := mem_rndLevelSet.mp hf
      have hfg : f = g := by
        funext i
        exact rnd_bool_eq_of_zf ((isFunction_of_isFunc hsF).2 _ _ _
          (hsub (hASub hfa) ((pair_mem_rndOfFinBool_iff f _ _).mpr ⟨i, rfl, rfl⟩))
          (hsub (hBSub hg) ((pair_mem_rndOfFinBool_iff g _ _).mpr ⟨i, rfl, rfl⟩)))
      exact hfg ▸ hfa
    unfold rndDensity at hB ⊢
    rw [he]
    linarith
  · have hz := Finset.not_nonempty_iff_eq_empty.mp hex
    unfold rndDensity at hA
    rw [hz, Finset.card_empty, Nat.cast_zero, zero_div] at hA
    linarith [rndDensity_nonneg (A ∩ B) m]

/-- Finite subadditivity of `rndMeas`: if `0 < rndMeas (A ∩ ⋃_{i ∈ I} T i)` for trees `T i`,
then `∃ i ∈ I, 0 < rndMeas (A ∩ T i)`. -/
theorem exists_pos_rndMeas_of_biUnion {ι : Type*} (I : Finset ι) (T : ι → ZFSet.{u})
    (hT : ∀ i ∈ I, rndIsTree (T i)) (A : ZFSet.{u}) (hA : rndIsTree A)
    (hPos : 0 < rndMeas (A ∩ ZFSet.sep (fun t => ∃ i ∈ I, t ∈ T i) rndBinSeqs.{u})) :
    ∃ i ∈ I, 0 < rndMeas (A ∩ T i) := by
  classical
  by_contra hAll; push Not at hAll
  have hZero : ∀ i ∈ I, rndMeas (A ∩ T i) = 0 := fun i hi =>
    le_antisymm (hAll i hi) (rndMeas_nonneg _)
  set U := A ∩ ZFSet.sep (fun t => ∃ i ∈ I, t ∈ T i) rndBinSeqs.{u}
  by_cases hIE : I = ∅
  · subst hIE
    have hUE : U = ∅ := ZFSet.ext fun t => ⟨fun ht => by
      obtain ⟨_, i, hi, _⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).2
      exact (Finset.notMem_empty _ hi).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩
    have hD0 : rndMeas U ≤ rndDensity U 0 := rndMeas_le_density U 0
    have hC0 : (rndLevelSet U 0).card = 0 := by
      rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
      intro f hf; rw [hUE] at hf; simp [rndLevelSet] at hf
    unfold rndDensity at hD0; simp [hC0] at hD0; linarith
  · have hINe : I.Nonempty := Finset.ne_empty_iff_nonempty.mp hIE
    have hICardPos : (0 : ℝ) < (I.card : ℝ) := by exact_mod_cast Finset.card_pos.mpr hINe
    have hExM : ∀ i ∈ I, ∃ m : ℕ, rndDensity (A ∩ T i) m < rndMeas U / (2 * (I.card : ℝ)) := by
      intro i hi
      exact exists_rndDensity_lt (by rw [hZero i hi]; positivity)
    choose mFun hmFun using hExM
    let M : ℕ := I.sup fun i => if h : i ∈ I then mFun i h else 0
    have hSubU : rndLevelSet U M ⊆ I.biUnion (fun i => rndLevelSet (A ∩ T i) M) := by
      intro f hf
      simp only [rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and, U,
        ZFSet.mem_inter, ZFSet.mem_sep] at hf
      obtain ⟨hfA, _, i, hiI, hfTi⟩ := hf
      exact Finset.mem_biUnion.mpr ⟨i, hiI, by
        simp only [rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and, ZFSet.mem_inter]
        exact ⟨hfA, hfTi⟩⟩
    have hCardLe : (rndLevelSet U M).card ≤ ∑ i ∈ I, (rndLevelSet (A ∩ T i) M).card :=
      (Finset.card_le_card hSubU).trans Finset.card_biUnion_le
    have hPowPos : (0 : ℝ) < (2 : ℝ) ^ M := by positivity
    have hDensLe : rndDensity U M ≤ ∑ i ∈ I, rndDensity (A ∩ T i) M := by
      unfold rndDensity; rw [← Finset.sum_div]
      exact div_le_div_of_nonneg_right (by exact_mod_cast hCardLe) hPowPos.le
    have hSumLt : ∑ i ∈ I, rndDensity (A ∩ T i) M < rndMeas U / 2 := by
      have hTerm : ∀ i ∈ I, rndDensity (A ∩ T i) M < rndMeas U / (2 * (I.card : ℝ)) := by
        intro i hi
        have hAT : rndIsTree (A ∩ T i) := ⟨fun t ht => hA.1 (ZFSet.mem_inter.mp ht).1,
          fun t ht m hm hSub => ZFSet.mem_inter.mpr
            ⟨hA.2 t (ZFSet.mem_inter.mp ht).1 m hm hSub,
             (hT i hi).2 t (ZFSet.mem_inter.mp ht).2 m hm hSub⟩⟩
        have hLeM : mFun i hi ≤ M := by
          have := Finset.le_sup (f := fun j => if h : j ∈ I then mFun j h else 0) hi
          simpa [hi] using this
        exact (rndDensity_antitone hAT hLeM).trans_lt (hmFun i hi)
      have hSum := Finset.sum_lt_sum_of_nonempty hINe hTerm
      rw [Finset.sum_const, nsmul_eq_mul] at hSum
      have hEq : (I.card : ℝ) * (rndMeas U / (2 * (I.card : ℝ))) = rndMeas U / 2 := by field_simp
      linarith
    have hULe := rndMeas_le_density U M
    linarith

/-- No `k + 2` binary trees of measure `≥ 1 / (k + 1)` can have pairwise zero-measure
intersections. -/
theorem singleTree_no_k_plus_2_antichain (k : ℕ) (T : Fin (k + 2) → ZFSet.{u})
    (hTree : ∀ i, rndIsTree (T i))
    (hMeas : ∀ i, (1 : ℝ) / ((k : ℝ) + 1) ≤ rndMeas (T i))
    (hDisj : ∀ i j : Fin (k + 2), i ≠ j → rndMeas (T i ∩ T j) = 0) : False := by
  have hSum := rndMeas_rndFinUnion_eq_sum (f := T) hTree hDisj
  have hLe1 : rndMeas (rndFinUnion T) ≤ 1 := rndMeas_le_one (rndFinUnion T)
  have hGe : ((k + 2 : ℕ) : ℝ) * ((1 : ℝ) / ((k : ℝ) + 1)) ≤ ∑ i : Fin (k + 2), rndMeas (T i) := by
    calc ((k + 2 : ℕ) : ℝ) * ((1 : ℝ) / ((k : ℝ) + 1))
        = ∑ _i : Fin (k + 2), ((1 : ℝ) / ((k : ℝ) + 1)) := by
          simp [Finset.sum_const, Fintype.card_fin]
      _ ≤ ∑ i : Fin (k + 2), rndMeas (T i) := Finset.sum_le_sum fun i _ => hMeas i
  have hPos : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hGt1 : (1 : ℝ) < ((k + 2 : ℕ) : ℝ) * ((1 : ℝ) / ((k : ℝ) + 1)) := by
    rw [mul_one_div, one_lt_div hPos]; push_cast; linarith
  linarith

/-- An indexed family of positive trees with pairwise null intersections is countable
in any transitive model containing the index set and the graph of the family. -/
theorem rnd_tree_antichain_countable {A F : ZFSet.{u}} (hA : A ∈ M) (hF : F ∈ M)
    (T : ZFSet.{u} → ZFSet.{u}) (hgraph : ∀ i t, ZFSet.pair i t ∈ F ↔ i ∈ A ∧ t = T i)
    (ht : ∀ i ∈ A, rndIsTree (T i)) (hp : ∀ i ∈ A, 0 < rndMeas (T i))
    (hzero : ∀ i ∈ A, ∀ j ∈ A, i ≠ j → rndMeas (T i ∩ T j) = 0) :
    IsCountableIn M A := by
  have hB := rndBinSeqs_mem (M := M)
  have hω := TransitiveModel.omega_mem (M := M)
  have hR := ran_mem hF
  let R (k i : ZFSet.{u}) := ∃ t ∈ ran F, ZFSet.pair i t ∈ F ∧ ∀ n ∈ ZFSet.omega,
    HasInjectionIn M (rndLevel n) (ZFSet.prod (insert k k) (t ∩ rndLevel n))
  have hd : Definable2 M R := by
    unfold R rndLevel
    zfdef [definable_hasInjectionIn (V := M)]
  refine isCountableIn_of_cover hω hA isCountableIn_omega hd ?_ ?_
  · intro k hk
    have hkM := TransitiveModel.trans hω hk
    have hs : ZFSet.sep (R k) A ∈ M :=
      TransitiveModel.sep_mem_of_definable (by zfdef [hd]) hA
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine isCountableIn_of_isFiniteIn hs (isFiniteIn_of_finite hs ?_)
    by_contra hinf
    have hinf' : {i | i ∈ ZFSet.sep (R (zfNat k)) A}.Infinite := hinf
    let a := hinf'.natEmbedding _
    let f : Fin (k + 2) → ZFSet.{u} := fun i ↦ (a i.val).val
    have hf (i) : f i ∈ A ∧ R (zfNat k) (f i) := ZFSet.mem_sep.mp (a i.val).property
    refine singleTree_no_k_plus_2_antichain k (fun i ↦ T (f i)) (fun i ↦ ht _ (hf i).1) ?_ ?_
    · intro i
      obtain ⟨t, htr, hit, h⟩ := (hf i).2
      rw [← ((hgraph _ _).mp hit).2]
      exact (le_rndMeas_iff_hasInjectionIn (TransitiveModel.trans hR htr) k).mpr h
    · intro i j h
      exact hzero _ (hf i).1 _ (hf j).1 fun heq ↦ h (Fin.ext (a.injective (Subtype.ext heq)))
  · intro i hi
    have hpair := (hgraph i (T i)).mpr ⟨hi, rfl⟩
    have hti := mem_ran.mpr ⟨i, hpair⟩
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (hp i hi)
    exact ⟨zfNat k, zfNat_mem_omega k, _, hti, hpair,
      (le_rndMeas_iff_hasInjectionIn (TransitiveModel.trans hR hti) k).mp hk.le⟩

/-- A positive set of nodes has positive intersection with a tree in any null code. -/
theorem IsNullCodeIn.exists_pos_inter {c T : ZFSet.{u}} (hc : IsNullCodeIn M c)
    (hp : 0 < rndMeas T) : ∃ k : ℕ, 0 < rndMeas (T ∩ apply c (zfNat k)) := by
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hp
  have he : (1 : ℝ) - (k : ℝ) / ((k : ℝ) + 1) = 1 / ((k : ℝ) + 1) := by
    field_simp
    ring
  exact ⟨k, by linarith [hc.le_rndMeas k, rndMeas_inter_ge_sub T (apply c (zfNat k))]⟩

end TopologyByExample.Forcing
