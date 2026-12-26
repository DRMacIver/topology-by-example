/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Real
import TopologyByExample.Forcing.Examples.RandomModel
import TopologyByExample.Forcing.FSRandom.TreeSpec
import TopologyByExample.Forcing.Internal.HTheta
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Finite Exhaustion and Syntactic Cylinder Covering for FS-Iterated Random Forcing

This module proves the two random-algebra ingredients used in `FSRandom.Bounding` to show that
ground-model reals remain unbounded (`𝔟 = ℵ₁`) in the length-`ω₂` finite-support iteration of
single-real random forcing:

1. **Finite exhaustion (`rnd_predense_exhaust_cyl`)**: in any transitive model `N`, if a countable
   sequence `F : ω → 𝒫^N(2^{<ω})` of binary trees is predense below a cylinder `fsRndCylTree s`
   (with `s ∈ rndLevel n`), then some finite initial union `⋃_{k < K₀} F(k)` covers strictly more
   than `(3 / 4) / 2^n` of `fsRndCylTree s`.
2. **Syntactic cylinder covering (`fsRndUnionCovers`)**: a ground-model `DefinablePred` predicate
   (using finite injections `3 × A_L ↪ 4 × B_L` at every level `L ≥ n`) characterizing when a
   condition `w ∈ P_β` forces `(3 / 4) / 2^n ≤ fsRndMeas (fsRndCylTree s ∩ ⋃_{ξ ∈ S} effTree ξ)`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

section ExhaustMeasure

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Basic Measure Inequalities and Cylinder Intersections -/

/-- `fsRndMeas` is non-negative. -/
theorem fsRndMeas_nonneg (T : ZFSet.{u}) : 0 ≤ fsRndMeas T := by
  rw [fsRndMeas_eq_rndMeas]; exact rndMeas_nonneg T

/-- `fsRndMeas` is monotone with respect to subset inclusion. -/
theorem fsRndMeas_mono {A B : ZFSet.{u}} (hSub : A ⊆ B) : fsRndMeas A ≤ fsRndMeas B := by
  rw [fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas]; exact rndMeas_mono hSub

theorem rndOfFinBool_mem_binSeqs {n : ℕ} (v : Fin n → Bool) :
    rndOfFinBool.{u} v ∈ rndBinSeqs.{u} :=
  mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, rndOfFinBool_isFunc v⟩

theorem mem_rndLevel_mem_binSeqs {n : ℕ} {s : ZFSet.{u}}
    (hs : s ∈ rndLevel (zfNat.{u} n)) : s ∈ rndBinSeqs.{u} :=
  mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n, (mem_rndLevel (zfNat_mem_omega n)).mp hs⟩

private theorem mem_rndLevel_dom {n : ℕ} {s : ZFSet.{u}}
    (hs : s ∈ rndLevel (zfNat.{u} n)) : dom s = zfNat.{u} n :=
  dom_eq_of_isFunc ((mem_rndLevel (zfNat_mem_omega n)).mp hs)

theorem rnd_bool_eq_of_zf {b₁ b₂ : Bool}
    (h : (if b₁ then zfNat.{u} 1 else ∅) = (if b₂ then zfNat.{u} 1 else ∅)) : b₁ = b₂ := by
  cases b₁ <;> cases b₂
  · rfl
  · simp only [Bool.false_eq_true, ↓reduceIte] at h
    exact (ZFSet.notMem_empty (zfNat.{u} 0)
      (h ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
  · simp only [Bool.false_eq_true, ↓reduceIte] at h
    exact (ZFSet.notMem_empty (zfNat.{u} 0)
      (h.symm ▸ zfNat_mem_iff.mpr (by omega : 0 < 1))).elim
  · rfl

private theorem cyl_sub_of_mem_ge {n m : ℕ} {s : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hmn : n ≤ m) {f : Fin m → Bool} (hf : rndOfFinBool.{u} f ∈ fsRndCylTree s) :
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

/-- `fsRndMeas (A ∩ B)` inside a cylinder `fsRndCylTree s` satisfies
`fsRndMeas A + fsRndMeas B - 1 / 2^n ≤ fsRndMeas (A ∩ B)`. -/
theorem fsRndMeas_inter_cyl_ge {n : ℕ} {s A B : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hASub : A ⊆ fsRndCylTree s) (hBSub : B ⊆ fsRndCylTree s) :
    fsRndMeas A + fsRndMeas B - 1 / (2 : ℝ) ^ n ≤ fsRndMeas (A ∩ B) := by
  rw [fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas, le_rndMeas_iff]
  intro m
  have h1 : rndMeas A ≤ rndDensity A m := rndMeas_le_density A m
  have h2 : rndMeas B ≤ rndDensity B m := rndMeas_le_density B m
  have hsF := (mem_rndLevel (zfNat_mem_omega n)).mp hs
  have hDomS := dom_eq_of_isFunc hsF
  have hUnionSub : rndLevelSet A m ∪ rndLevelSet B m ⊆ rndLevelSet (fsRndCylTree s) m := by
    intro f hf
    simp only [Finset.mem_union, rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and] at hf ⊢
    exact hf.elim (fun h => hASub h) (fun h => hBSub h)
  have hInterEq : rndLevelSet (A ∩ B) m = rndLevelSet A m ∩ rndLevelSet B m := by
    ext f
    simp only [rndLevelSet, Finset.mem_inter, Finset.mem_filter, Finset.mem_univ, true_and,
      ZFSet.mem_inter]
  have hCardUI := Finset.card_union_add_card_inter (rndLevelSet A m) (rndLevelSet B m)
  have hCardLe : (rndLevelSet A m ∪ rndLevelSet B m).card ≤
      (rndLevelSet (fsRndCylTree s) m).card := Finset.card_le_card hUnionSub
  have hPowPos : (0 : ℝ) < (2 : ℝ) ^ m := by positivity
  by_cases hmn : n ≤ m
  · have hSubCard : (rndLevelSet (fsRndCylTree s) m).card ≤ 2 ^ (m - n) := by
      let tail : (Fin m → Bool) → (Fin (m - n) → Bool) :=
        fun f j => f ⟨n + j.val, by omega⟩
      have hInj : Set.InjOn tail (rndLevelSet (fsRndCylTree s) m : Set (Fin m → Bool)) := by
        intro f₁ hf₁ f₂ hf₂ hEq
        simp only [Finset.mem_coe, rndLevelSet, Finset.mem_filter, Finset.mem_univ,
          true_and] at hf₁ hf₂
        have h1sub := cyl_sub_of_mem_ge hs hmn hf₁
        have h2sub := cyl_sub_of_mem_ge hs hmn hf₂
        funext i
        by_cases hi : i.val < n
        · obtain ⟨b, hb⟩ := mem_dom.mp (hDomS.symm ▸ zfNat_mem_iff.mpr hi)
          obtain ⟨j₁, hj₁, hfb₁⟩ := (pair_mem_rndOfFinBool_iff f₁ _ _).mp (h1sub hb)
          obtain ⟨j₂, hj₂, hfb₂⟩ := (pair_mem_rndOfFinBool_iff f₂ _ _).mp (h2sub hb)
          have hij₁ : i = j₁ := Fin.ext (zfNat_injective hj₁)
          have hij₂ : i = j₂ := Fin.ext (zfNat_injective hj₂)
          subst hij₁; subst hij₂
          exact rnd_bool_eq_of_zf (hfb₁.symm.trans hfb₂)
        · have hEq' := congrFun hEq ⟨i.val - n, by omega⟩
          simpa [tail, Nat.add_sub_cancel' (not_lt.mp hi)] using hEq'
      have hC := Finset.card_le_card_of_injOn tail (fun _ _ => Finset.mem_univ _) hInj
      simpa [Fintype.card_pi] using hC
    have hCylLe : rndDensity (fsRndCylTree s) m ≤ 1 / (2 : ℝ) ^ n := by
      unfold rndDensity
      have hMul : ((2 : ℝ) ^ (m - n)) * (2 : ℝ) ^ n = (2 : ℝ) ^ m := by
        rw [← pow_add, Nat.sub_add_cancel hmn]
      have hSubR : ((rndLevelSet (fsRndCylTree s) m).card : ℝ) ≤ (2 : ℝ) ^ (m - n) := by
        exact_mod_cast hSubCard
      rw [div_le_div_iff₀ hPowPos (by positivity)]
      have hProdLe := mul_le_mul_of_nonneg_right hSubR (by positivity : (0 : ℝ) ≤ (2 : ℝ) ^ n)
      linarith
    have hReal : ((rndLevelSet A m).card : ℝ) + ((rndLevelSet B m).card : ℝ) ≤
        ((rndLevelSet (fsRndCylTree s) m).card : ℝ) + ((rndLevelSet (A ∩ B) m).card : ℝ) := by
      rw [hInterEq]; exact_mod_cast (by omega : (rndLevelSet A m).card + (rndLevelSet B m).card ≤
        (rndLevelSet (fsRndCylTree s) m).card + (rndLevelSet A m ∩ rndLevelSet B m).card)
    unfold rndDensity at h1 h2 hCylLe ⊢
    have hDiv := div_le_div_of_nonneg_right hReal hPowPos.le
    rw [add_div, add_div] at hDiv
    linarith
  · have hlt : m < n := not_le.mp hmn
    have hCard1 : (rndLevelSet (fsRndCylTree s) m).card ≤ 1 := by
      refine Finset.card_le_one.mpr fun f₁ hf₁ f₂ hf₂ => ?_
      simp only [rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and] at hf₁ hf₂
      have hSubS : ∀ f : Fin m → Bool, rndOfFinBool.{u} f ∈ fsRndCylTree s →
          rndOfFinBool.{u} f ⊆ s := fun f hf => by
        rcases (ZFSet.mem_sep.mp hf).2 with h | h
        · exact h
        · exfalso
          have hSubDom : dom s ⊆ dom (rndOfFinBool.{u} f) := fun a ha => by
            obtain ⟨b, hb⟩ := mem_dom.mp ha; exact mem_dom.mpr ⟨b, h hb⟩
          rw [hDomS, dom_eq_of_isFunc (rndOfFinBool_isFunc f)] at hSubDom
          have := zfNat_subset_iff.mp hSubDom; omega
      funext i
      have h1m := hSubS f₁ hf₁ ((pair_mem_rndOfFinBool_iff f₁ _ _).mpr ⟨i, rfl, rfl⟩)
      have h2m := hSubS f₂ hf₂ ((pair_mem_rndOfFinBool_iff f₂ _ _).mpr ⟨i, rfl, rfl⟩)
      exact rnd_bool_eq_of_zf ((isFunction_of_isFunc hsF).2 _ _ _ h1m h2m)
    have hAM : rndMeas A ≤ 1 / (2 : ℝ) ^ n := by
      have hM := rndMeas_mono hASub
      have hCyl := fsRndMeas_fsRndCylTree hs
      rw [fsRndMeas_eq_rndMeas] at hCyl; linarith
    have hBM : rndMeas B ≤ 1 / (2 : ℝ) ^ n := by
      have hM := rndMeas_mono hBSub
      have hCyl := fsRndMeas_fsRndCylTree hs
      rw [fsRndMeas_eq_rndMeas] at hCyl; linarith
    by_cases hIntEmpty : (rndLevelSet (A ∩ B) m).card = 0
    · have hOne : (rndLevelSet A m).card = 0 ∨ (rndLevelSet B m).card = 0 := by
        by_contra hBoth; push Not at hBoth
        obtain ⟨f₁, hf₁⟩ := Finset.card_pos.mp (Nat.pos_of_ne_zero hBoth.1)
        obtain ⟨f₂, hf₂⟩ := Finset.card_pos.mp (Nat.pos_of_ne_zero hBoth.2)
        have hEq : f₁ = f₂ := Finset.card_le_one.mp hCard1 f₁
          (hUnionSub (Finset.mem_union_left _ hf₁)) f₂ (hUnionSub (Finset.mem_union_right _ hf₂))
        subst hEq
        have hfI : f₁ ∈ rndLevelSet (A ∩ B) m := hInterEq ▸ Finset.mem_inter.mpr ⟨hf₁, hf₂⟩
        exact Nat.ne_of_gt (Finset.card_pos.mpr ⟨f₁, hfI⟩) hIntEmpty
      have hNN : 0 ≤ rndDensity (A ∩ B) m := rndDensity_nonneg _ _
      rcases hOne with hA0 | hB0
      · have hAZ : rndMeas A ≤ 0 := by
          have hD := rndMeas_le_density A m; unfold rndDensity at hD
          rw [hA0] at hD; norm_num at hD; exact hD
        linarith
      · have hBZ : rndMeas B ≤ 0 := by
          have hD := rndMeas_le_density B m; unfold rndDensity at hD
          rw [hB0] at hD; norm_num at hD; exact hD
        linarith
    · have hGe1 : (1 : ℝ) ≤ (rndLevelSet (A ∩ B) m).card := by
        exact_mod_cast Nat.pos_of_ne_zero hIntEmpty
      have hPowLe : (2 : ℝ) ^ m ≤ (2 : ℝ) ^ n := pow_le_pow_right₀ (by norm_num) hlt.le
      have hDGe : 1 / (2 : ℝ) ^ n ≤ rndDensity (A ∩ B) m := by
        unfold rndDensity
        rw [div_le_div_iff₀ (by positivity) hPowPos]
        nlinarith
      linarith

/-- Finite subadditivity of `fsRndMeas`: if `0 < fsRndMeas (A ∩ ⋃_{i ∈ I} T i)` for trees `T i`,
then `∃ i ∈ I, 0 < fsRndMeas (A ∩ T i)`. -/
theorem exists_pos_fsRndMeas_of_biUnion {ι : Type*} (I : Finset ι) (T : ι → ZFSet.{u})
    (hT : ∀ i ∈ I, rndIsTree (T i)) (A : ZFSet.{u}) (hA : rndIsTree A)
    (hPos : 0 < fsRndMeas (A ∩ ZFSet.sep (fun t => ∃ i ∈ I, t ∈ T i) rndBinSeqs.{u})) :
    ∃ i ∈ I, 0 < fsRndMeas (A ∩ T i) := by
  classical
  by_contra hAll; push Not at hAll
  have hZero : ∀ i ∈ I, fsRndMeas (A ∩ T i) = 0 := fun i hi =>
    le_antisymm (hAll i hi) (fsRndMeas_nonneg _)
  set U := A ∩ ZFSet.sep (fun t => ∃ i ∈ I, t ∈ T i) rndBinSeqs.{u}
  have hPosR : 0 < rndMeas U := fsRndMeas_eq_rndMeas U ▸ hPos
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
      have hZ : rndMeas (A ∩ T i) = 0 := fsRndMeas_eq_rndMeas _ ▸ hZero i hi
      exact exists_rndDensity_lt (by rw [hZ]; positivity)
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

/-! ## Section 2: Random-Algebra Finite Exhaustion (`rnd_predense_exhaust_cyl`) -/

private theorem half_geom_sum_le (m : ℕ) :
    ∑ k ∈ Finset.range (m + 1), (1 / 2 : ℝ) ^ k ≤ 2 := by
  have hEq : ∀ r : ℕ, ∑ k ∈ Finset.range (r + 1), (1 / 2 : ℝ) ^ k = 2 - (1 / 2 : ℝ) ^ r := by
    intro r; induction r with
    | zero => norm_num
    | succ r ih => rw [Finset.sum_range_succ, ih]; ring
  rw [hEq m]
  have hNN : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ m := by positivity
  linarith

/-- Helper: `2^d * |A| ≤ 2^m` from an injection `rndLevel d × A ↪ rndLevel m`. -/
private theorem card_le_div_pow_of_level_inj {d m : ℕ} {A : Finset (Fin m → Bool)}
    {g : ZFSet.{u}}
    (hg : ∀ a ∈ rndLevel (zfNat.{u} d), ∀ f ∈ A,
      ∃ t ∈ rndLevel (zfNat.{u} m), ZFSet.pair (ZFSet.pair a (rndOfFinBool.{u} f)) t ∈ g)
    (hgInj : ∀ a₁ ∈ rndBinSeqs.{u}, ∀ a₂ ∈ rndBinSeqs.{u},
      ∀ f₁ f₂ : Fin m → Bool, ∀ t ∈ rndBinSeqs.{u},
      ZFSet.pair (ZFSet.pair a₁ (rndOfFinBool.{u} f₁)) t ∈ g →
      ZFSet.pair (ZFSet.pair a₂ (rndOfFinBool.{u} f₂)) t ∈ g →
      a₁ = a₂ ∧ rndOfFinBool.{u} f₁ = rndOfFinBool.{u} f₂) :
    (2 : ℝ) ^ d * (A.card : ℝ) ≤ (2 : ℝ) ^ m := by
  classical
  have hMap : ∀ p : (Fin d → Bool) × (Fin m → Bool),
      p ∈ (Finset.univ : Finset (Fin d → Bool)) ×ˢ A →
      ∃ q : Fin m → Bool, ZFSet.pair (ZFSet.pair (rndOfFinBool.{u} p.1) (rndOfFinBool.{u} p.2))
        (rndOfFinBool.{u} q) ∈ g := by
    intro p hp
    obtain ⟨t, htL, hgt⟩ := hg _ (rndOfFinBool_mem_rndLevel p.1) p.2 (Finset.mem_product.mp hp).2
    obtain ⟨q, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega m)).mp htL)
    exact ⟨q, hgt⟩
  let φ : (Fin d → Bool) × (Fin m → Bool) → (Fin m → Bool) := fun p =>
    if h : p ∈ (Finset.univ : Finset (Fin d → Bool)) ×ˢ A then (hMap p h).choose else fun _ => false
  have hInj : Set.InjOn φ (((Finset.univ : Finset (Fin d → Bool)) ×ˢ A : Finset _) : Set _) := by
    intro p₁ hp₁ p₂ hp₂ hEq
    have hp₁' : p₁ ∈ (Finset.univ : Finset (Fin d → Bool)) ×ˢ A := hp₁
    have hp₂' : p₂ ∈ (Finset.univ : Finset (Fin d → Bool)) ×ˢ A := hp₂
    have h1 := (hMap p₁ hp₁').choose_spec
    have h2 := (hMap p₂ hp₂').choose_spec
    have hEq' : (hMap p₁ hp₁').choose = (hMap p₂ hp₂').choose := by
      simpa only [φ, hp₁', hp₂', ↓reduceDIte] using hEq
    rw [hEq'] at h1
    obtain ⟨hFst, hSnd⟩ := hgInj _ (rndOfFinBool_mem_binSeqs p₁.1) _ (rndOfFinBool_mem_binSeqs p₂.1)
      p₁.2 p₂.2 _ (rndOfFinBool_mem_binSeqs (hMap p₂ hp₂').choose) h1 h2
    exact Prod.ext (rndOfFinBool_injective hFst) (rndOfFinBool_injective hSnd)
  have hCard := Finset.card_le_card_of_injOn φ (fun _ _ => Finset.mem_univ _) hInj
  rw [Finset.card_product] at hCard
  have hCardD : (Finset.univ : Finset (Fin d → Bool)).card = 2 ^ d := by simp [Fintype.card_pi]
  have hCardM : (Finset.univ : Finset (Fin m → Bool)).card = 2 ^ m := by simp [Fintype.card_pi]
  rw [hCardD, hCardM] at hCard
  exact_mod_cast hCard

/-- Helper: given `2^d * |A| ≤ 2^m`, build an explicit injection `rndLevel d × A ↪ rndLevel m`
belonging to any transitive model `N`. -/
private theorem exists_level_inj_in_model {N : Set ZFSet.{u}} [TransitiveModel N]
    {d m : ℕ} {A : Finset (Fin m → Bool)} (hBound : 2 ^ d * A.card ≤ 2 ^ m) :
    ∃ g ∈ N,
      (∀ a ∈ rndLevel (zfNat.{u} d), ∀ f ∈ A,
        ∃ t₂ ∈ rndLevel (zfNat.{u} m),
          ZFSet.pair (ZFSet.pair a (rndOfFinBool.{u} f)) t₂ ∈ g) ∧
      (∀ a₁ a₂ t₁ t₁' t₂,
        ZFSet.pair (ZFSet.pair a₁ t₁) t₂ ∈ g →
        ZFSet.pair (ZFSet.pair a₂ t₁') t₂ ∈ g → a₁ = a₂ ∧ t₁ = t₁') := by
  classical
  let Dom : Finset ((Fin d → Bool) × (Fin m → Bool)) := Finset.univ ×ˢ A
  let Cod : Finset (Fin m → Bool) := Finset.univ
  have hCardLe : Dom.card ≤ Cod.card := by
    simp only [Dom, Cod, Finset.card_product, Finset.card_univ, Fintype.card_pi,
      Fintype.card_bool, Finset.prod_const, Fintype.card_fin]
    exact hBound
  let eDom := Dom.equivFin
  let eCod := Cod.equivFin
  let embed : ((Fin d → Bool) × (Fin m → Bool)) → (Fin m → Bool) := fun p =>
    if h : p ∈ Dom then
      (eCod.symm ⟨(eDom ⟨p, h⟩).val, lt_of_lt_of_le (eDom ⟨p, h⟩).isLt hCardLe⟩).val
    else fun _ => false
  have hEmbedInj : ∀ p₁ ∈ Dom, ∀ p₂ ∈ Dom, embed p₁ = embed p₂ → p₁ = p₂ := by
    intro p₁ h1 p₂ h2 hEq
    simp only [embed, h1, h2, ↓reduceDIte] at hEq
    have hEqFin :
        (⟨(eDom ⟨p₁, h1⟩).val, lt_of_lt_of_le (eDom ⟨p₁, h1⟩).isLt hCardLe⟩ : Fin Cod.card) =
        ⟨(eDom ⟨p₂, h2⟩).val, lt_of_lt_of_le (eDom ⟨p₂, h2⟩).isLt hCardLe⟩ :=
      eCod.symm.injective (Subtype.ext hEq)
    have hVal : (eDom ⟨p₁, h1⟩).val = (eDom ⟨p₂, h2⟩).val :=
      congrArg (fun x : Fin Cod.card => x.val) hEqFin
    exact congrArg Subtype.val (eDom.injective (Fin.ext hVal))
  let pairOf : ((Fin d → Bool) × (Fin m → Bool)) → ZFSet.{u} := fun p =>
    ZFSet.pair (ZFSet.pair (rndOfFinBool.{u} p.1) (rndOfFinBool.{u} p.2))
      (rndOfFinBool.{u} (embed p))
  let B := ZFSet.prod (ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u}) rndBinSeqs.{u}
  have hBM : B ∈ N := TransitiveModel.prod_mem
    (TransitiveModel.prod_mem rndBinSeqs_mem rndBinSeqs_mem) rndBinSeqs_mem
  have hPairInB : ∀ p ∈ Dom, pairOf p ∈ B := fun p _ =>
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨rndOfFinBool_mem_binSeqs p.1, rndOfFinBool_mem_binSeqs p.2⟩,
      rndOfFinBool_mem_binSeqs (embed p)⟩
  let g := ZFSet.sep (fun z => ∃ p ∈ Dom, z = pairOf p) B
  have hgFin : g ∈ b3FinSubsetsIn N B :=
    finset_image_mem_b3FinSubsetsIn (M := N) hBM Dom pairOf hPairInB (fun z => by
      simp only [g, ZFSet.mem_sep]
      exact ⟨fun ⟨_, p, hp, h⟩ => ⟨p, hp, h.symm⟩,
        fun ⟨p, hp, h⟩ => ⟨h ▸ hPairInB p hp, p, hp, h.symm⟩⟩)
  have hgM : g ∈ N := TransitiveModel.trans (b3FinSubsetsIn_mem hBM) hgFin
  refine ⟨g, hgM, ?_, ?_⟩
  · intro a ha f hfA
    obtain ⟨q, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega d)).mp ha)
    have hpD : (q, f) ∈ Dom := Finset.mem_product.mpr ⟨Finset.mem_univ q, hfA⟩
    exact ⟨rndOfFinBool (embed (q, f)), rndOfFinBool_mem_rndLevel _,
      ZFSet.mem_sep.mpr ⟨hPairInB (q, f) hpD, (q, f), hpD, rfl⟩⟩
  · intro a₁ a₂ t₁ t₁' t₂ h1 h2
    obtain ⟨_, p₁, hp₁, hE1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, p₂, hp₂, hE2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨hP1, hT1⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨hP2, hT2⟩ := ZFSet.pair_inj.mp hE2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
    have hpEq := hEmbedInj p₁ hp₁ p₂ hp₂ (rndOfFinBool_injective (hT1.symm.trans hT2))
    rw [hpEq]; exact ⟨rfl, rfl⟩

/-- Helper: `addN5 = { (k, k + n + 5) | k ∈ ω }` belongs to any transitive model `N`. -/
private theorem exhaust_addN5_mem {N : Set ZFSet.{u}} [TransitiveModel N] (n : ℕ) :
    ZFSet.sep (fun pr => ∃ k : ℕ, pr = ZFSet.pair (zfNat.{u} k) (zfNat.{u} (k + n + 5)))
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∈ N := by
  have hTrans := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  let base : ZFSet.{u} := zfNat.{u} (n + 5)
  have hBaseW : base ∈ ZFSet.omega.{u} := zfNat_mem_omega _
  have hBaseM : base ∈ N := hTrans hW hBaseW
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun α r y =>
    (α = ∅ ∧ y = base) ∨ (∃ β ∈ α, α = insert β β ∧ ∃ z ∈ ZFSet.omega.{u},
      ZFSet.pair β z ∈ r ∧ y = insert z z)
  have hStepDef : Definable3 N Step := by
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        ((∀ x ∈ σ 0, x ∉ σ 0) ∧ σ 2 = σ 3) ∨
        (∃ β ∈ σ 0, (∀ x ∈ σ 0, x ∈ β ∨ x = β) ∧ (∀ x ∈ β, x ∈ σ 0) ∧ β ∈ σ 0 ∧
          ∃ z ∈ σ 4, ZFSet.pair β z ∈ σ 1 ∧
            (∀ x ∈ σ 2, x ∈ z ∨ x = z) ∧ (∀ x ∈ z, x ∈ σ 2) ∧ z ∈ σ 2)) :=
      ((PureDelta0.ball 0 (PureDelta0.mem 0 1).not).and (PureDelta0.eq 2 3)).or
        (PureDelta0.bex 0
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1))).and
            ((PureDelta0.ball 0 (PureDelta0.mem 0 2)).and ((PureDelta0.mem 0 1).and
              (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 3).and
                ((PureDelta0.ball 4 ((PureDelta0.mem 0 1).or (PureDelta0.eq 0 1))).and
                 ((PureDelta0.ball 0 (PureDelta0.mem 0 5)).and (PureDelta0.mem 0 4)))))))))
    exact (hRaw.toDefinable3 (M := N) [base, ZFSet.omega.{u}] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)).of_iff fun ρ _ => by
      simp only [Step, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]
      constructor
      · rintro (⟨h0, hy⟩ | ⟨β, hβα, h1, h2, h3, z, hzW, hβz, h4, h5, h6⟩)
        · exact Or.inl ⟨ZFSet.ext fun x => ⟨fun hx => (h0 x hx hx).elim,
            fun hx => (ZFSet.notMem_empty _ hx).elim⟩, hy⟩
        · refine Or.inr ⟨β, hβα, ZFSet.ext fun x => ?_, z, hzW, hβz, ZFSet.ext fun x => ?_⟩
          · rw [ZFSet.mem_insert_iff]
            exact ⟨fun hx => (h1 x hx).symm, fun hx => hx.elim (· ▸ h3) (h2 x)⟩
          · rw [ZFSet.mem_insert_iff]
            exact ⟨fun hx => (h4 x hx).symm, fun hx => hx.elim (· ▸ h6) (h5 x)⟩
      · rintro (⟨h0, hy⟩ | ⟨β, hβα, hEq, z, hzW, hβz, hyEq⟩)
        · exact Or.inl ⟨fun x hx => (ZFSet.notMem_empty _ (h0 ▸ hx)).elim, hy⟩
        · refine Or.inr ⟨β, hβα, fun x hx => (ZFSet.mem_insert_iff.mp (hEq ▸ hx)).symm,
            fun x hx => hEq ▸ ZFSet.mem_insert_of_mem _ hx, hEq ▸ ZFSet.mem_insert _ _,
            z, hzW, hβz, fun x hx => (ZFSet.mem_insert_iff.mp (hyEq ▸ hx)).symm,
            fun x hx => hyEq ▸ ZFSet.mem_insert_of_mem _ hx, hyEq ▸ ZFSet.mem_insert _ _⟩
  obtain ⟨f, hfFuns, hfStep⟩ := exists_ord_seq_of_step hW isOrdinal_omega hW hBaseW hStepDef
    (fun α hαW r _ hrFunc _ => by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hαW
      cases k with
      | zero => exact ⟨base, hBaseW, Or.inl ⟨rfl, rfl⟩⟩
      | succ k =>
        have hkIn : zfNat.{u} k ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self k)
        have hPair := pair_apply_mem (isFunction_of_isFunc hrFunc)
          ((dom_eq_of_isFunc hrFunc).symm ▸ hkIn)
        have hzW : apply r (zfNat k) ∈ ZFSet.omega := apply_mem_codomain hrFunc hkIn
        exact ⟨insert (apply r (zfNat k)) (apply r (zfNat k)), ZFSet.omega_succ hzW,
          Or.inr ⟨zfNat k, hkIn, rfl, apply r (zfNat k), hzW, hPair, rfl⟩⟩)
  obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hfFuns
  have hfVal : ∀ k : ℕ, apply f (zfNat.{u} k) = zfNat.{u} (k + n + 5) := by
    intro k; induction k with
    | zero =>
      rcases hfStep ∅ ZFSet.omega_zero with ⟨_, h⟩ | ⟨β, hβ, _⟩
      · change apply f ∅ = zfNat.{u} (0 + n + 5); simpa [base] using h
      · exact (ZFSet.notMem_empty _ hβ).elim
    | succ k ih =>
      rcases hfStep (zfNat (k + 1)) (zfNat_mem_omega _) with ⟨h0, _⟩ |
          ⟨β, hβ, hEq, z, _, hβz, hyEq⟩
      · exact absurd (ZFSet.mem_insert (zfNat k) (zfNat k)) (by rw [← zfNat, h0]; simp)
      · have hβEq : β = zfNat.{u} k := by
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hβ)
          have hEq' : zfNat.{u} (k + 1) = zfNat.{u} (j + 1) := hEq
          have hkj : k + 1 = j + 1 := zfNat_injective hEq'
          have : k = j := by omega
          rw [this]
        subst hβEq
        have hzEq : z = apply f (zfNat k) :=
          (apply_eq_of_mem (isFunction_of_isFunc hfFunc) (mem_restrict.mp hβz).1).symm
        rw [hyEq, hzEq, ih]; simp only [Nat.succ_add]; rfl
  have hEqF : ZFSet.sep (fun pr => ∃ k : ℕ, pr = ZFSet.pair (zfNat.{u} k) (zfNat.{u} (k + n + 5)))
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) = f := by
    ext z; constructor
    · intro hz
      obtain ⟨_, k, rfl⟩ := ZFSet.mem_sep.mp hz
      rw [← hfVal k]
      exact pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ zfNat_mem_omega k)
    · intro hz
      obtain ⟨a, haW, b, hbW, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp haW
      have hbEq : b = zfNat.{u} (k + n + 5) := by
        rw [← hfVal k]; exact (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hz).symm
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hbW⟩, k,
        by rw [hbEq]⟩
  exact hEqF ▸ hfM

/-- Helper: syntactic predicate `GoodLevel` for `rnd_predense_exhaust_cyl`. -/
private def exhaustGoodLevel (N : Set ZFSet.{u}) (s F addN5 k L : ZFSet.{u}) : Prop :=
  dom s ⊆ L ∧ k ⊆ L ∧
  ∀ m ∈ ZFSet.omega.{u}, L ⊆ m →
    ∃ g ∈ N, ∃ d ∈ ZFSet.omega.{u}, ZFSet.pair k d ∈ addN5 ∧
      (∀ a ∈ rndBinSeqs.{u}, dom a = d → ∀ t ∈ rndBinSeqs.{u}, dom t = m →
        s ⊆ t → (∃ r ∈ rndBinSeqs.{u}, dom r = L ∧ r ⊆ t ∧
          ∃ T ∈ ran F, ZFSet.pair k T ∈ F ∧ r ∈ T) →
        (∀ T ∈ ran F, ZFSet.pair k T ∈ F → t ∉ T) →
        ∃ t₂ ∈ rndBinSeqs.{u}, dom t₂ = m ∧
          ∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
            p = ZFSet.pair a t ∧ ZFSet.pair p t₂ ∈ g) ∧
      (∀ a₁ ∈ rndBinSeqs.{u}, ∀ a₂ ∈ rndBinSeqs.{u},
        ∀ t₁ ∈ rndBinSeqs.{u}, ∀ t₁' ∈ rndBinSeqs.{u}, ∀ t₂ ∈ rndBinSeqs.{u},
        (∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
          p = ZFSet.pair a₁ t₁ ∧ ZFSet.pair p t₂ ∈ g) →
        (∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
          p = ZFSet.pair a₂ t₁' ∧ ZFSet.pair p t₂ ∈ g) →
        a₁ = a₂ ∧ t₁ = t₁')

/-- Helper: `DefinablePred` for `exhaustGoodLevel`. -/
private theorem definablePred_exhaustGoodLevel {N : Set ZFSet.{u}} [TransitiveModel N]
    {s F addN5 : ZFSet.{u}} (hsM : s ∈ N) (hFM : F ∈ N) (hAddM : addN5 ∈ N) :
    DefinablePred N (fun ρ => exhaustGoodLevel N s F addN5 (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := N)
  have hNe := TransitiveModel.nonempty (M := N)
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hBB : ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u} ∈ N := TransitiveModel.prod_mem hB hB
  have hDomSM : dom s ∈ N := dom_mem hsM
  have hRanFM : ran F ∈ N := ran_mem hFM
  -- Indices for `inner`: `0=d, 1=g, 2=m, 3=L, 4=k, 5=s, 6=F, 7=ran F, 8=B, 9=B×B`.
  have hP1 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ a ∈ σ 8, dom a = σ 0 → ∀ t ∈ σ 8, dom t = σ 2 →
        σ 5 ⊆ t → (∃ r ∈ σ 8, dom r = σ 3 ∧ r ⊆ t ∧
          ∃ T ∈ σ 7, ZFSet.pair (σ 4) T ∈ σ 6 ∧ r ∈ T) →
        (∀ T ∈ σ 7, ZFSet.pair (σ 4) T ∈ σ 6 → t ∉ T) →
        ∃ t₂ ∈ σ 8, dom t₂ = σ 2 ∧ ∃ p ∈ σ 9, p = ZFSet.pair a t ∧ ZFSet.pair p t₂ ∈ σ 1) :=
    PureDelta0.ball 8 ((rnd_pureDelta0_domEq 0 1).imp
      (PureDelta0.ball 9 ((rnd_pureDelta0_domEq 0 4).imp ((PureDelta0.subset 7 0).imp
        ((PureDelta0.bex 10 ((rnd_pureDelta0_domEq 0 6).and ((PureDelta0.subset 0 1).and
          (PureDelta0.bex 10 ((PureDelta0.pair_mem 8 0 10).and (PureDelta0.mem 1 0)))))).imp
        ((PureDelta0.ball 9 ((PureDelta0.pair_mem 7 0 9).imp (PureDelta0.mem 1 0).not)).imp
          (PureDelta0.bex 10 ((rnd_pureDelta0_domEq 0 5).and
            (PureDelta0.bex 12 ((PureDelta0.isPair 3 2 0).and
              (PureDelta0.pair_mem 0 1 5)))))))))))
  have hP2 : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      ∀ a₁ ∈ σ 8, ∀ a₂ ∈ σ 8, ∀ t₁ ∈ σ 8, ∀ t₁' ∈ σ 8, ∀ t₂ ∈ σ 8,
        (∃ p ∈ σ 9, p = ZFSet.pair a₁ t₁ ∧ ZFSet.pair p t₂ ∈ σ 1) →
        (∃ p ∈ σ 9, p = ZFSet.pair a₂ t₁' ∧ ZFSet.pair p t₂ ∈ σ 1) → a₁ = a₂ ∧ t₁ = t₁') :=
    PureDelta0.ball 8 (PureDelta0.ball 9 (PureDelta0.ball 10 (PureDelta0.ball 11
      (PureDelta0.ball 12
        ((PureDelta0.bex 14 ((PureDelta0.isPair 5 3 0).and (PureDelta0.pair_mem 0 1 7))).imp
         ((PureDelta0.bex 14 ((PureDelta0.isPair 4 2 0).and (PureDelta0.pair_mem 0 1 7))).imp
           ((PureDelta0.eq 4 3).and (PureDelta0.eq 2 1))))))))
  have hInnerDef : DefinablePred N (fun σ =>
      (∀ a ∈ rndBinSeqs.{u}, dom a = σ 0 → ∀ t ∈ rndBinSeqs.{u}, dom t = σ 2 →
        s ⊆ t → (∃ r ∈ rndBinSeqs.{u}, dom r = σ 3 ∧ r ⊆ t ∧
          ∃ T ∈ ran F, ZFSet.pair (σ 4) T ∈ F ∧ r ∈ T) →
        (∀ T ∈ ran F, ZFSet.pair (σ 4) T ∈ F → t ∉ T) →
        ∃ t₂ ∈ rndBinSeqs.{u}, dom t₂ = σ 2 ∧
          ∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
            p = ZFSet.pair a t ∧ ZFSet.pair p t₂ ∈ σ 1) ∧
      (∀ a₁ ∈ rndBinSeqs.{u}, ∀ a₂ ∈ rndBinSeqs.{u},
        ∀ t₁ ∈ rndBinSeqs.{u}, ∀ t₁' ∈ rndBinSeqs.{u}, ∀ t₂ ∈ rndBinSeqs.{u},
        (∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
          p = ZFSet.pair a₁ t₁ ∧ ZFSet.pair p t₂ ∈ σ 1) →
        (∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
          p = ZFSet.pair a₂ t₁' ∧ ZFSet.pair p t₂ ∈ σ 1) →
        a₁ = a₂ ∧ t₁ = t₁')) := by
    have hD0 := PureDelta0.toDefinablePred (M := N) (hP1.and hP2)
    have hRe := hD0.reindex (fun
      | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 8 | 4 => 9
      | 5 => 0 | 6 => 1 | 7 => 2 | 8 => 3 | _ => 4)
    exact (((((hRe.spec hsM).spec hFM).spec hRanFM).spec hB).spec hBB).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- Under `∀ m, ∃ g, ∃ d`: `0=d, 1=g, 2=m, 3=k, 4=L`!
  -- Swap `3` and `4` in `hInnerDef` and `hPairAdd` so outer `0=k, 1=L`.
  have hInnerShift : DefinablePred N (fun σ =>
      (∀ a ∈ rndBinSeqs.{u}, dom a = σ 0 → ∀ t ∈ rndBinSeqs.{u}, dom t = σ 2 →
        s ⊆ t → (∃ r ∈ rndBinSeqs.{u}, dom r = σ 4 ∧ r ⊆ t ∧
          ∃ T ∈ ran F, ZFSet.pair (σ 3) T ∈ F ∧ r ∈ T) →
        (∀ T ∈ ran F, ZFSet.pair (σ 3) T ∈ F → t ∉ T) →
        ∃ t₂ ∈ rndBinSeqs.{u}, dom t₂ = σ 2 ∧
          ∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
            p = ZFSet.pair a t ∧ ZFSet.pair p t₂ ∈ σ 1) ∧
      (∀ a₁ ∈ rndBinSeqs.{u}, ∀ a₂ ∈ rndBinSeqs.{u},
        ∀ t₁ ∈ rndBinSeqs.{u}, ∀ t₁' ∈ rndBinSeqs.{u}, ∀ t₂ ∈ rndBinSeqs.{u},
        (∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
          p = ZFSet.pair a₁ t₁ ∧ ZFSet.pair p t₂ ∈ σ 1) →
        (∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
          p = ZFSet.pair a₂ t₁' ∧ ZFSet.pair p t₂ ∈ σ 1) →
        a₁ = a₂ ∧ t₁ = t₁')) :=
    (hInnerDef.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 4 | _ => 3)).of_iff fun _ _ => by
      simp only [Function.comp_apply]
  have hPairAdd : DefinablePred N (fun σ => ZFSet.pair (σ 3) (σ 0) ∈ addN5) :=
    (definablePred_pair_mem_const hAddM).reindex (fun | 0 => 3 | _ => 0)
  have hExD := ((DefinablePred.mem_const hW 0).and (hPairAdd.and hInnerShift)).ex
  have hExG := hExD.ex
  have hSubLM : DefinablePred N (fun σ => σ 2 ⊆ σ 0) :=
    (Delta0Pred.subset hTrans hNe 2 0).toDefinable
  have hAllM := ((DefinablePred.mem_const hW 0).imp (hSubLM.imp hExG)).all
  have hDomSLe : DefinablePred N (fun σ => dom s ⊆ σ 1) :=
    (((Delta0Pred.subset hTrans hNe 0 2).toDefinable).spec hDomSM).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]
  have hKLeL : DefinablePred N (fun σ => σ 0 ⊆ σ 1) :=
    (Delta0Pred.subset hTrans hNe 0 1).toDefinable
  exact (hDomSLe.and (hKLeL.and hAllM)).of_iff fun ρ _ => by
    simp only [exhaustGoodLevel, envCons_zero, envCons_succ]
    refine and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun h m hmW hLm => h m (hTrans hW hmW) hmW hLm |>.imp fun g ⟨hgM, d, _, hdW, hP⟩ =>
        ⟨hgM, d, hdW, hP⟩,
       fun h m _ hmW hLm => h m hmW hLm |>.imp fun g ⟨hgM, d, hdW, hP⟩ =>
        ⟨hgM, d, hTrans hW hdW, hdW, hP⟩⟩

/-- Helper: for each `k : ℕ`, there exists `L : ℕ` satisfying `exhaustGoodLevel`. -/
private theorem exhaust_exists_goodLevel {N : Set ZFSet.{u}} [TransitiveModel N]
    {n : ℕ} {s F : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn N rndBinSeqs.{u}) F)
    (hFTree : ∀ k : ℕ, rndIsTree (apply F (zfNat.{u} k))) (k : ℕ) :
    ∃ L : ℕ, exhaustGoodLevel N s F
      (ZFSet.sep (fun pr => ∃ j : ℕ, pr = ZFSet.pair (zfNat.{u} j) (zfNat.{u} (j + n + 5)))
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (zfNat.{u} k) (zfNat.{u} L) := by
  classical
  have hsF := (mem_rndLevel (zfNat_mem_omega n)).mp hs
  have hsB := mem_rndLevel_mem_binSeqs hs
  have hDomS := dom_eq_of_isFunc hsF
  let Tk := fsRndCylTree s ∩ apply F (zfNat.{u} k)
  have hTkTree : rndIsTree Tk := ⟨fun t ht => (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).1).1,
    fun t ht m hm hSub => ZFSet.mem_inter.mpr
      ⟨(fsRndCylTree_isPrunedTree hsB).1.2 t (ZFSet.mem_inter.mp ht).1 m hm hSub,
       (hFTree k).2 t (ZFSet.mem_inter.mp ht).2 m hm hSub⟩⟩
  obtain ⟨L₀, hL₀⟩ := exists_rndDensity_lt (T := Tk) (r := rndMeas Tk + 1 / (2 : ℝ) ^ (k + n + 5))
    (by
      have hP : (0 : ℝ) < 1 / (2 : ℝ) ^ (k + n + 5) := by positivity
      linarith)
  let L := max (max n k) L₀
  refine ⟨L, hDomS.symm ▸ zfNat_subset_iff.mpr (le_trans (le_max_left n k) (le_max_left _ _)),
    zfNat_subset_iff.mpr (le_trans (le_max_right n k) (le_max_left _ _)), fun mW hmW hLm => ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
  have hLmN : L ≤ m := zfNat_subset_iff.mp hLm
  let Diff : Finset (Fin m → Bool) := Finset.univ.filter fun f =>
    s ⊆ rndOfFinBool.{u} f ∧
    restrict (rndOfFinBool.{u} f) (zfNat.{u} L) ∈ apply F (zfNat.{u} k) ∧
    rndOfFinBool.{u} f ∉ apply F (zfNat.{u} k)
  have hDiffBound : 2 ^ (k + n + 5) * Diff.card ≤ 2 ^ m := by
    let pref : (Fin m → Bool) → (Fin L → Bool) := fun f j => f ⟨j.val, lt_of_lt_of_le j.isLt hLmN⟩
    have hPrefEq : ∀ f : Fin m → Bool,
        rndOfFinBool.{u} (pref f) = restrict (rndOfFinBool.{u} f) (zfNat.{u} L) :=
      fun f => (rndOfFinBool_restrict hLmN f).symm
    have hDisj : Disjoint Diff (rndLevelSet Tk m) := by
      rw [Finset.disjoint_left]; intro f hfD hfT
      exact (Finset.mem_filter.mp hfD).2.2.2 (ZFSet.mem_inter.mp (Finset.mem_filter.mp hfT).2).2
    have hUnionSub : Diff ∪ rndLevelSet Tk m ⊆
        Finset.univ.filter (fun f : Fin m → Bool => pref f ∈ rndLevelSet Tk L) := by
      intro f hf
      simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and,
        rndLevelSet, Diff] at hf ⊢
      rw [hPrefEq]
      rcases hf with ⟨hst, hResF, _⟩ | hfT
      · refine ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hPrefEq f ▸ rndOfFinBool_mem_binSeqs _,
          Or.inr fun z hz => ?_⟩, hResF⟩
        obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
        have haL : a ∈ zfNat.{u} L :=
          zfNat_subset_iff.mpr (le_trans (le_max_left n k) (le_max_left _ _))
            (hDomS ▸ mem_dom.mpr ⟨b, hz⟩)
        exact mem_restrict.mpr ⟨hst hz, a, haL, b, rfl⟩
      · exact hTkTree.2 _ hfT (zfNat L) (zfNat_mem_omega L)
          (dom_eq_of_isFunc (rndOfFinBool_isFunc f) ▸ zfNat_subset_iff.mpr hLmN)
    have hFibCard : (Finset.univ.filter (fun f : Fin m → Bool => pref f ∈ rndLevelSet Tk L)).card
        = (rndLevelSet Tk L).card * 2 ^ (m - L) := by
      let S := Finset.univ.filter (fun f : Fin m → Bool => pref f ∈ rndLevelSet Tk L)
      let split : (Fin m → Bool) → (Fin L → Bool) × (Fin (m - L) → Bool) :=
        fun f => (pref f, fun j => f ⟨L + j.val, by omega⟩)
      let join : (Fin L → Bool) × (Fin (m - L) → Bool) → (Fin m → Bool) := fun p i =>
        if h : i.val < L then p.1 ⟨i.val, h⟩ else p.2 ⟨i.val - L, by omega⟩
      have hCardEq : S.card =
          (rndLevelSet Tk L ×ˢ (Finset.univ : Finset (Fin (m - L) → Bool))).card := by
        refine Finset.card_bij (fun f _ => split f) (fun f hf => ?_) (fun f₁ _ f₂ _ hEq => ?_)
          (fun p hp => ?_)
        · exact Finset.mem_product.mpr ⟨(Finset.mem_filter.mp hf).2, Finset.mem_univ _⟩
        · funext i
          by_cases hi : i.val < L
          · exact congrFun (congrArg Prod.fst hEq) ⟨i.val, hi⟩
          · have := congrFun (congrArg Prod.snd hEq) ⟨i.val - L, by omega⟩
            simpa [split, Nat.add_sub_cancel' (not_lt.mp hi)] using this
        · refine ⟨join p, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, ?_⟩
          · have hP : pref (join p) = p.1 := by funext j; simp [pref, join, j.isLt]
            rw [hP]; exact (Finset.mem_product.mp hp).1
          · apply Prod.ext
            · funext j; simp [split, pref, join, j.isLt]
            · funext j; simp [split, join, show ¬ (L + j.val < L) by omega]
      rw [hCardEq, Finset.card_product]; simp [Fintype.card_pi]
    have hCardSum :
        Diff.card + (rndLevelSet Tk m).card ≤ (rndLevelSet Tk L).card * 2 ^ (m - L) := by
      rw [← Finset.card_union_of_disjoint hDisj, ← hFibCard]
      exact Finset.card_le_card hUnionSub
    have hDensL : rndDensity Tk L < rndMeas Tk + 1 / (2 : ℝ) ^ (k + n + 5) :=
      (rndDensity_antitone hTkTree (le_max_right _ _)).trans_lt hL₀
    have hMeasLeM : rndMeas Tk ≤ rndDensity Tk m := rndMeas_le_density Tk m
    have hPowM : (0 : ℝ) < (2 : ℝ) ^ m := by positivity
    have hPowEq : (2 : ℝ) ^ L * (2 : ℝ) ^ (m - L) = (2 : ℝ) ^ m := by
      rw [← pow_add, Nat.add_sub_cancel' hLmN]
    have hCardR : (Diff.card : ℝ) + ((rndLevelSet Tk m).card : ℝ) ≤
        ((rndLevelSet Tk L).card : ℝ) * (2 : ℝ) ^ (m - L) := by exact_mod_cast hCardSum
    have hDivM : (Diff.card : ℝ) / (2 : ℝ) ^ m ≤ rndDensity Tk L - rndDensity Tk m := by
      unfold rndDensity
      have hEqL : ((rndLevelSet Tk L).card : ℝ) / (2 : ℝ) ^ L =
          (((rndLevelSet Tk L).card : ℝ) * (2 : ℝ) ^ (m - L)) / (2 : ℝ) ^ m := by
        rw [← hPowEq]; field_simp
      rw [hEqL, ← sub_div]
      exact div_le_div_of_nonneg_right (by linarith) hPowM.le
    have hDiffLt : (Diff.card : ℝ) / (2 : ℝ) ^ m < 1 / (2 : ℝ) ^ (k + n + 5) := by linarith
    have hRealLe : (2 : ℝ) ^ (k + n + 5) * (Diff.card : ℝ) ≤ (2 : ℝ) ^ m := by
      rw [div_lt_div_iff₀ hPowM (by positivity)] at hDiffLt; linarith
    exact_mod_cast hRealLe
  obtain ⟨g, hgM, hgTot, hgInj⟩ := exists_level_inj_in_model (N := N) hDiffBound
  refine ⟨g, hgM, zfNat (k + n + 5), zfNat_mem_omega _,
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega _⟩, k, rfl⟩,
    fun a haB haD t htB htD hst ⟨r, hrB, hrD, hrt, T, _, hkT, hrT⟩ hNotIn => ?_,
    fun a₁ _ a₂ _ t₁ _ t₁' _ t₂ _ ⟨_, _, rfl, h1⟩ ⟨_, _, rfl, h2⟩ => hgInj a₁ a₂ t₁ t₁' t₂ h1 h2⟩
  have haL : a ∈ rndLevel (zfNat.{u} (k + n + 5)) := by
    obtain ⟨dW, _, haF⟩ := mem_finSeqs.mp haB
    rw [← dom_eq_of_isFunc haF, haD] at haF
    exact (mem_rndLevel (zfNat_mem_omega _)).mpr haF
  have htL : t ∈ rndLevel (zfNat.{u} m) := by
    obtain ⟨dW, _, htF⟩ := mem_finSeqs.mp htB
    rw [← dom_eq_of_isFunc htF, htD] at htF
    exact (mem_rndLevel (zfNat_mem_omega _)).mpr htF
  obtain ⟨f, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega m)).mp htL)
  have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
    ((dom_eq_of_isFunc hFFunc).symm ▸ zfNat_mem_omega k)
  have hTEq : T = apply F (zfNat k) := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hkT).symm
  have hResEq : r = restrict (rndOfFinBool.{u} f) (zfNat.{u} L) := by
    ext z; rw [mem_restrict]; constructor
    · intro hz
      obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp hrB
      obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hz)
      exact ⟨hrt hz, x, hrD ▸ mem_dom.mpr ⟨y, hz⟩, y, rfl⟩
    · rintro ⟨hzf, x, hxL, y, rfl⟩
      obtain ⟨y', hy'⟩ := mem_dom.mp (hrD.symm ▸ hxL)
      exact ((isFunction_of_isFunc (rndOfFinBool_isFunc f)).2 x y y' hzf (hrt hy')) ▸ hy'
  have hfDiff : f ∈ Diff := Finset.mem_filter.mpr ⟨Finset.mem_univ f, hst,
    hResEq ▸ hTEq ▸ hrT, hNotIn (apply F (zfNat k)) (mem_ran.mpr ⟨_, hPairF⟩) hPairF⟩
  obtain ⟨t₂, ht₂L, hgt₂⟩ := hgTot a haL f hfDiff
  exact ⟨t₂, mem_rndLevel_mem_binSeqs ht₂L, mem_rndLevel_dom ht₂L,
    ZFSet.pair a (rndOfFinBool f), ZFSet.pair_mem_prod.mpr ⟨haB, htB⟩, rfl, hgt₂⟩

/-- Helper: `fsRndMeas Q ≥ (1 / 8) * (1 / 2^n)` for the constructed avoiding tree `Q`. -/
private theorem exhaust_Q_meas_ge {N : Set ZFSet.{u}} [TransitiveModel N]
    {n : ℕ} {s F LFunc Q : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn N rndBinSeqs.{u}) F)
    (hFTree : ∀ k : ℕ, rndIsTree (apply F (zfNat.{u} k)))
    (hNo : ∀ K₀ : ℕ, fsRndMeas (fsRndCylTree s ∩
      ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} K₀, t ∈ apply F j) rndBinSeqs.{u}) ≤
      (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n))
    (Lk : ℕ → ℕ)
    (hLkMem : ∀ k : ℕ, ZFSet.pair (zfNat.{u} k) (zfNat.{u} (Lk k)) ∈ LFunc)
    (hLkGood : ∀ k : ℕ, exhaustGoodLevel N s F
      (ZFSet.sep (fun pr => ∃ j : ℕ, pr = ZFSet.pair (zfNat.{u} j) (zfNat.{u} (j + n + 5)))
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (zfNat.{u} k) (zfNat.{u} (Lk k)))
    (hLkUnique : ∀ k : ℕ, ∀ L : ZFSet.{u},
      ZFSet.pair (zfNat.{u} k) L ∈ LFunc → L = zfNat.{u} (Lk k))
    (hQDef : Q = ZFSet.sep (fun t => t ∈ fsRndCylTree s ∧
      ∀ k ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u}, ZFSet.pair k L ∈ LFunc → L ⊆ dom t →
        ∀ r ∈ rndBinSeqs.{u}, dom r = L → r ⊆ t →
          ∀ T ∈ ran F, ZFSet.pair k T ∈ F → r ∉ T) rndBinSeqs.{u}) :
    (1 / 8 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ fsRndMeas Q := by
  classical
  have hsB := mem_rndLevel_mem_binSeqs hs
  rw [fsRndMeas_eq_rndMeas, le_rndMeas_iff]; intro m
  let Qm := ZFSet.sep (fun t => t ∈ fsRndCylTree s ∧
      ∀ k : ℕ, k ≤ m → zfNat.{u} (Lk k) ⊆ dom t →
        restrict t (zfNat.{u} (Lk k)) ∉ apply F (zfNat.{u} k)) rndBinSeqs.{u}
  have hQmTree : rndIsTree Qm := by
    refine ⟨fun t ht => (ZFSet.mem_sep.mp ht).1, fun t ht d hd hSub => ?_⟩
    obtain ⟨_, htCyl, htAv⟩ := ZFSet.mem_sep.mp ht
    have hResCyl := (fsRndCylTree_isPrunedTree hsB).1.2 t htCyl d hd hSub
    refine ZFSet.mem_sep.mpr ⟨(fsRndCylTree_isPrunedTree hsB).1.1 hResCyl, hResCyl,
      fun k hkm hLkD => ?_⟩
    have hDomRes : dom (restrict t d) = d := by
      ext x; rw [mem_dom]; constructor
      · rintro ⟨y, hy⟩; obtain ⟨_, a, ha, b, hP⟩ := mem_restrict.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact ha
      · intro hx; obtain ⟨y, hy⟩ := mem_dom.mp (hSub hx)
        exact ⟨y, mem_restrict.mpr ⟨hy, x, hx, y, rfl⟩⟩
    have hLkSubD : zfNat.{u} (Lk k) ⊆ d := hDomRes ▸ hLkD
    have hResRes : restrict (restrict t d) (zfNat.{u} (Lk k)) = restrict t (zfNat.{u} (Lk k)) := by
      ext z; simp only [mem_restrict]
      exact ⟨fun ⟨⟨hzt, _⟩, a, ha, b, hE⟩ => ⟨hzt, a, ha, b, hE⟩,
        fun ⟨hzt, a, ha, b, hE⟩ => ⟨⟨hzt, a, hLkSubD ha, b, hE⟩, a, ha, b, hE⟩⟩
    rw [hResRes]; exact htAv k hkm (fun x hx => hSub (hLkSubD hx))
  have hEqLevel : rndLevelSet Q m = rndLevelSet Qm m := by
    ext f; simp only [rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and,
      hQDef, Qm, ZFSet.mem_sep]
    refine ⟨fun ⟨hfB, hfCyl, hfAv⟩ => ⟨hfB, hfCyl, fun k _ hLkD => ?_⟩,
      fun ⟨hfB, hfCyl, hfAv⟩ =>
        ⟨hfB, hfCyl, fun kW hkW LW hLW hkL hLD r hrB hrD hrSub T _ hkT => ?_⟩⟩
    · have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ zfNat_mem_omega k)
      have hResB := (fsRndCylTree_isPrunedTree hsB).1.1
        ((fsRndCylTree_isPrunedTree hsB).1.2 _ hfCyl (zfNat (Lk k)) (zfNat_mem_omega _) hLkD)
      have hResD : dom (restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k))) = zfNat.{u} (Lk k) := by
        ext x; rw [mem_dom]; constructor
        · rintro ⟨y, hy⟩; obtain ⟨_, a, ha, b, hP⟩ := mem_restrict.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact ha
        · intro hx; obtain ⟨y, hy⟩ := mem_dom.mp (hLkD hx)
          exact ⟨y, mem_restrict.mpr ⟨hy, x, hx, y, rfl⟩⟩
      exact hfAv (zfNat k) (zfNat_mem_omega k) (zfNat (Lk k)) (zfNat_mem_omega _) (hLkMem k)
        hLkD _ hResB hResD (fun _ hz => (mem_restrict.mp hz).1)
        (apply F (zfNat k)) (mem_ran.mpr ⟨_, hPairF⟩) hPairF
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
      have hLEq := hLkUnique k LW hkL; subst hLEq
      have hTEq : T = apply F (zfNat k) := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hkT).symm
      have hLkLeM : Lk k ≤ m :=
        zfNat_subset_iff.mp (dom_eq_of_isFunc (rndOfFinBool_isFunc f) ▸ hLD)
      have hKLeLk : k ≤ Lk k := zfNat_subset_iff.mp (hLkGood k).2.1
      have hrEq : r = restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k)) := by
        ext z; rw [mem_restrict]; constructor
        · intro hz
          obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp hrB
          obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hz)
          exact ⟨hrSub hz, x, hrD ▸ mem_dom.mpr ⟨y, hz⟩, y, rfl⟩
        · rintro ⟨hzf, x, hxL, y, rfl⟩
          obtain ⟨y', hy'⟩ := mem_dom.mp (hrD.symm ▸ hxL)
          exact ((isFunction_of_isFunc (rndOfFinBool_isFunc f)).2 x y y' hzf (hrSub hy')) ▸ hy'
      rw [hTEq, hrEq]; exact hfAv k (le_trans hKLeLk hLkLeM) hLD
  let Um := fsRndCylTree s ∩
    ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} (m + 1), t ∈ apply F j) rndBinSeqs.{u}
  have hUmTree : rndIsTree Um := ⟨fun t ht => (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).1).1,
    fun t ht d hd hSub => ZFSet.mem_inter.mpr
      ⟨(fsRndCylTree_isPrunedTree hsB).1.2 t (ZFSet.mem_inter.mp ht).1 d hd hSub,
       let ⟨_, j, hj, htFj⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).2
       let ⟨k, hkEq⟩ := mem_omega_iff.mp
         (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hj)
       ZFSet.mem_sep.mpr ⟨(fsRndCylTree_isPrunedTree hsB).1.1
         ((fsRndCylTree_isPrunedTree hsB).1.2 t (ZFSet.mem_inter.mp ht).1 d hd hSub),
         j, hj, hkEq ▸ (hFTree k).2 t (hkEq ▸ htFj) d hd hSub⟩⟩⟩
  have hUmLe : rndMeas Um ≤ (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) :=
    fsRndMeas_eq_rndMeas Um ▸ hNo (m + 1)
  obtain ⟨M₀, hM₀⟩ := exists_rndDensity_lt (T := Um) (r := (13 / 16 : ℝ) * (1 / (2 : ℝ) ^ n))
    (by have hP : (0 : ℝ) < 1 / (2 : ℝ) ^ n := by positivity
        linarith)
  let M := max (max (max m n) ((Finset.range (m + 1)).sup Lk)) M₀
  have hLeM : m ≤ M := le_trans (le_max_left m n) (le_trans (le_max_left _ _) (le_max_left _ _))
  have hNLeM : n ≤ M := le_trans (le_max_right m n) (le_trans (le_max_left _ _) (le_max_left _ _))
  have hDensGe : rndDensity Qm M ≤ rndDensity Q m := by
    have hEq : rndDensity Q m = rndDensity Qm m := by unfold rndDensity; rw [hEqLevel]
    rw [hEq]; exact rndDensity_antitone hQmTree hLeM
  let DiffK : ℕ → Finset (Fin M → Bool) := fun k => Finset.univ.filter fun f =>
    s ⊆ rndOfFinBool.{u} f ∧
    restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k)) ∈ apply F (zfNat.{u} k) ∧
    rndOfFinBool.{u} f ∉ apply F (zfNat.{u} k)
  have hCoverCyl : rndLevelSet (fsRndCylTree s) M ⊆
      rndLevelSet Qm M ∪ (rndLevelSet Um M ∪ (Finset.range (m + 1)).biUnion DiffK) := by
    intro f hf; simp only [Finset.mem_union, Finset.mem_biUnion, Finset.mem_range]
    by_cases hfQ : f ∈ rndLevelSet Qm M
    · exact Or.inl hfQ
    · right
      have hfCyl : rndOfFinBool.{u} f ∈ fsRndCylTree s := (Finset.mem_filter.mp hf).2
      have hNotAv : ¬ ∀ k : ℕ, k ≤ m → zfNat.{u} (Lk k) ⊆ dom (rndOfFinBool.{u} f) →
          restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k)) ∉ apply F (zfNat.{u} k) :=
        fun hAv => hfQ (Finset.mem_filter.mpr ⟨Finset.mem_univ f,
          ZFSet.mem_sep.mpr ⟨rndOfFinBool_mem_binSeqs f, hfCyl, hAv⟩⟩)
      push Not at hNotAv
      obtain ⟨k, hkm, _, hResIn⟩ := hNotAv
      by_cases hfFk : rndOfFinBool.{u} f ∈ apply F (zfNat.{u} k)
      · exact Or.inl (Finset.mem_filter.mpr ⟨Finset.mem_univ f, ZFSet.mem_inter.mpr ⟨hfCyl,
          ZFSet.mem_sep.mpr ⟨rndOfFinBool_mem_binSeqs f, zfNat k,
            zfNat_mem_iff.mpr (Nat.lt_succ_of_le hkm), hfFk⟩⟩⟩)
      · exact Or.inr ⟨k, Nat.lt_succ_of_le hkm, Finset.mem_filter.mpr
          ⟨Finset.mem_univ f, cyl_sub_of_mem_ge hs hNLeM hfCyl, hResIn, hfFk⟩⟩
  have hDiffKBound : ∀ k ∈ Finset.range (m + 1),
      ((DiffK k).card : ℝ) / (2 : ℝ) ^ M ≤ 1 / (2 : ℝ) ^ (k + n + 5) := by
    intro k hk
    have hLkLeM : Lk k ≤ M :=
      le_trans (Finset.le_sup (f := Lk) hk) (le_trans (le_max_right _ _) (le_max_left _ _))
    obtain ⟨g, _, d, _, hkdAdd, hgTot, hgInj⟩ :=
      (hLkGood k).2.2 (zfNat M) (zfNat_mem_omega M) (zfNat_subset_iff.mpr hLkLeM)
    have hdEq : d = zfNat.{u} (k + n + 5) := by
      obtain ⟨_, k', hEqP⟩ := ZFSet.mem_sep.mp hkdAdd
      obtain ⟨hk', hd'⟩ := ZFSet.pair_inj.mp hEqP
      have hkk' : k = k' := zfNat_injective hk'; subst hkk'; exact hd'
    subst hdEq
    have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ zfNat_mem_omega k)
    have hCardLe := card_le_div_pow_of_level_inj (d := k + n + 5) (m := M) (A := DiffK k) (g := g)
      (fun a ha f hfD => by
        obtain ⟨hst, hResIn, hNotIn⟩ := (Finset.mem_filter.mp hfD).2
        have hResD : dom (restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k))) = zfNat.{u} (Lk k) := by
          ext x; rw [mem_dom]; constructor
          · rintro ⟨y, hy⟩; obtain ⟨_, a, ha, b, hP⟩ := mem_restrict.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact ha
          · intro hx
            obtain ⟨y, hy⟩ := mem_dom.mp
              (dom_eq_of_isFunc (rndOfFinBool_isFunc f) ▸ zfNat_subset_iff.mpr hLkLeM hx)
            exact ⟨y, mem_restrict.mpr ⟨hy, x, hx, y, rfl⟩⟩
        obtain ⟨t₂, ht₂B, ht₂D, _, _, rfl, hgt₂⟩ := hgTot a (mem_rndLevel_mem_binSeqs ha)
          (mem_rndLevel_dom ha) (rndOfFinBool f) (rndOfFinBool_mem_binSeqs f)
          (dom_eq_of_isFunc (rndOfFinBool_isFunc f)) hst
          ⟨_, (hFTree k).1 hResIn, hResD, fun _ hz => (mem_restrict.mp hz).1,
            apply F (zfNat k), mem_ran.mpr ⟨_, hPairF⟩, hPairF, hResIn⟩
          (fun T _ hkT => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hkT).symm ▸ hNotIn)
        obtain ⟨_, _, ht₂F⟩ := mem_finSeqs.mp ht₂B
        rw [← dom_eq_of_isFunc ht₂F, ht₂D] at ht₂F
        exact ⟨t₂, (mem_rndLevel (zfNat_mem_omega M)).mpr ht₂F, hgt₂⟩)
      (fun a₁ ha₁ a₂ ha₂ f₁ f₂ t ht h1 h2 =>
        hgInj a₁ ha₁ a₂ ha₂ (rndOfFinBool f₁) (rndOfFinBool_mem_binSeqs f₁)
          (rndOfFinBool f₂) (rndOfFinBool_mem_binSeqs f₂) t ht
          ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha₁, rndOfFinBool_mem_binSeqs f₁⟩, rfl, h1⟩
          ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha₂, rndOfFinBool_mem_binSeqs f₂⟩, rfl, h2⟩)
    have hPowM : (0 : ℝ) < (2 : ℝ) ^ M := by positivity
    rw [div_le_div_iff₀ hPowM (by positivity)]; linarith
  have hGeom : ∑ k ∈ Finset.range (m + 1), (1 : ℝ) / (2 : ℝ) ^ (k + n + 5) ≤
      (1 / 16 : ℝ) * (1 / (2 : ℝ) ^ n) := by
    have hRewrite : ∀ k : ℕ, (1 : ℝ) / (2 : ℝ) ^ (k + n + 5) =
        ((1 / 32 : ℝ) * (1 / (2 : ℝ) ^ n)) * (1 / 2 : ℝ) ^ k := fun k => by
      rw [show k + n + 5 = k + (n + 5) by omega, pow_add, pow_add, one_div_pow]; ring
    simp_rw [hRewrite, ← Finset.mul_sum]
    have hFacPos : (0 : ℝ) ≤ (1 / 32 : ℝ) * (1 / (2 : ℝ) ^ n) := by positivity
    nlinarith [half_geom_sum_le m]
  have hCylDensGe : 1 / (2 : ℝ) ^ n ≤ rndDensity (fsRndCylTree s) M := by
    have hEq := fsRndMeas_fsRndCylTree hs
    rw [fsRndMeas_eq_rndMeas] at hEq; exact hEq ▸ rndMeas_le_density (fsRndCylTree s) M
  have hUmDens : rndDensity Um M < (13 / 16 : ℝ) * (1 / (2 : ℝ) ^ n) :=
    (rndDensity_antitone hUmTree (le_max_right _ _)).trans_lt hM₀
  have hCardSum : (rndLevelSet (fsRndCylTree s) M).card ≤
      (rndLevelSet Qm M).card + (rndLevelSet Um M).card +
        ∑ k ∈ Finset.range (m + 1), (DiffK k).card := by
    have h1 := Finset.card_le_card hCoverCyl
    have h2 := Finset.card_union_le (rndLevelSet Qm M)
      (rndLevelSet Um M ∪ (Finset.range (m + 1)).biUnion DiffK)
    have h3 := Finset.card_union_le (rndLevelSet Um M) ((Finset.range (m + 1)).biUnion DiffK)
    have h4 := Finset.card_biUnion_le (s := Finset.range (m + 1)) (t := DiffK)
    omega
  have hDensIneq : rndDensity (fsRndCylTree s) M ≤
      rndDensity Qm M + rndDensity Um M +
        ∑ k ∈ Finset.range (m + 1), ((DiffK k).card : ℝ) / (2 : ℝ) ^ M := by
    unfold rndDensity; rw [← Finset.sum_div, ← add_div, ← add_div]
    exact div_le_div_of_nonneg_right (by exact_mod_cast hCardSum) (by positivity)
  have hSumLe := Finset.sum_le_sum hDiffKBound
  linarith

/-- **Random-Algebra Finite Exhaustion (`rnd_predense_exhaust_cyl`)**: in any transitive model `N`,
if `s ∈ rndLevel n` and `F : ω → 𝒫^N(2^{<ω})` is a sequence of binary trees in `N` that is predense
below `fsRndCylTree s`, then there exists `K₀ : ℕ` such that
`(3 / 4) * (1 / 2^n) < fsRndMeas (fsRndCylTree s ∩ ⋃_{k < K₀} F(k))`. -/
theorem rnd_predense_exhaust_cyl {N : Set ZFSet.{u}} [TransitiveModel N]
    {n : ℕ} {s F : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hFM : F ∈ N)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn N rndBinSeqs.{u}) F)
    (hFTree : ∀ k : ℕ, rndIsTree (apply F (zfNat.{u} k)))
    (hPred : ∀ Q ∈ N, rndIsPrunedTree Q → 0 < fsRndMeas Q → Q ⊆ fsRndCylTree s →
      ∃ k : ℕ, 0 < fsRndMeas (Q ∩ apply F (zfNat.{u} k))) :
    ∃ K₀ : ℕ, (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) <
      fsRndMeas (fsRndCylTree s ∩
        ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} K₀, t ∈ apply F j) rndBinSeqs.{u}) := by
  classical
  by_contra hNo; push Not at hNo
  have hTrans := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hsB := mem_rndLevel_mem_binSeqs hs
  have hsM : s ∈ N := hTrans hB hsB
  let addN5 := ZFSet.sep (fun pr => ∃ k : ℕ, pr = ZFSet.pair (zfNat.{u} k) (zfNat.{u} (k + n + 5)))
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hAddM : addN5 ∈ N := exhaust_addN5_mem n
  have hGoodDef := definablePred_exhaustGoodLevel hsM hFM hAddM
  have hExGood : ∀ k : ℕ, ∃ L : ℕ, exhaustGoodLevel N s F addN5 (zfNat.{u} k) (zfNat.{u} L) :=
    exhaust_exists_goodLevel hs hFFunc hFTree
  let LFunc := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ L ∈ ZFSet.omega.{u},
      pr = ZFSet.pair k L ∧ exhaustGoodLevel N s F addN5 k L ∧
      ∀ L' ∈ L, ¬ exhaustGoodLevel N s F addN5 k L')
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hLFuncM : LFunc ∈ N := by
    have hNe := TransitiveModel.nonempty (M := N)
    have hIsP : DefinablePred N (fun ρ => ρ 2 = ZFSet.pair (ρ 1) (ρ 0)) :=
      (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable
    have hG10 : DefinablePred N (fun ρ => exhaustGoodLevel N s F addN5 (ρ 1) (ρ 0)) :=
      hGoodDef.reindex (fun | 0 => 1 | _ => 0)
    have hMemL : DefinablePred N (fun ρ => ρ 0 ∈ ρ 1) :=
      (Delta0Pred.mem hNe 0 1).toDefinable
    have hG20 : DefinablePred N (fun ρ => exhaustGoodLevel N s F addN5 (ρ 2) (ρ 0)) :=
      hGoodDef.reindex (fun | 0 => 2 | _ => 0)
    have hAllL' := (hMemL.imp hG20.not).all
    have hExL := ((DefinablePred.mem_const hW 0).and (hIsP.and (hG10.and hAllL'))).ex
    have hDefKL := ((DefinablePred.mem_const hW 0).and hExL).ex
    exact TransitiveModel.sep_mem_of_definable (hDefKL.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨k, _, hkW, L, _, hLW, hP, hGL, hMin⟩
        exact ⟨k, hkW, L, hLW, hP, hGL, fun L' hL' => hMin L' (hTrans (hTrans hW hLW) hL') hL'⟩
      · rintro ⟨k, hkW, L, hLW, hP, hGL, hMin⟩
        exact ⟨k, hTrans hW hkW, hkW, L, hTrans hW hLW, hLW, hP, hGL, fun L' _ hL' => hMin L' hL'⟩)
      (TransitiveModel.prod_mem hW hW)
  have hExLk : ∀ k : ℕ, ∃ L : ℕ, ZFSet.pair (zfNat.{u} k) (zfNat.{u} L) ∈ LFunc ∧
      exhaustGoodLevel N s F addN5 (zfNat.{u} k) (zfNat.{u} L) := by
    intro k
    let L := Nat.find (hExGood k)
    refine ⟨L, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega L⟩,
      zfNat k, zfNat_mem_omega k, zfNat L, zfNat_mem_omega L, rfl, Nat.find_spec (hExGood k),
      fun L' hL' => ?_⟩, Nat.find_spec (hExGood k)⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega L) hL')
    exact Nat.find_min (hExGood k) (zfNat_mem_iff.mp hL')
  choose Lk hLkMem hLkGood using hExLk
  have hLkUnique : ∀ k : ℕ, ∀ L : ZFSet.{u}, ZFSet.pair (zfNat.{u} k) L ∈ LFunc →
      L = zfNat.{u} (Lk k) := by
    intro k L hMem
    obtain ⟨_, k', _, L', hLW, hP, hGL, hMin⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hLW
    rcases lt_trichotomy j (Lk k) with hlt | rfl | hgt
    · obtain ⟨_, _, _, _, _, hP0, _, hMin0⟩ := ZFSet.mem_sep.mp (hLkMem k)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP0
      exact (hMin0 (zfNat j) (zfNat_mem_iff.mpr hlt) hGL).elim
    · rfl
    · exact (hMin _ (zfNat_mem_iff.mpr hgt) (hLkGood k)).elim
  let Q := ZFSet.sep (fun t => t ∈ fsRndCylTree s ∧
      ∀ k ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u}, ZFSet.pair k L ∈ LFunc → L ⊆ dom t →
        ∀ r ∈ rndBinSeqs.{u}, dom r = L → r ⊆ t →
          ∀ T ∈ ran F, ZFSet.pair k T ∈ F → r ∉ T) rndBinSeqs.{u}
  have hQM : Q ∈ N := by
    have hCylM : fsRndCylTree s ∈ N := fsRndCylTree_mem hsM
    have hRanFM : ran F ∈ N := ran_mem hFM
    have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
        σ 0 ∈ σ 1 ∧
        ∀ k ∈ σ 2, ∀ L ∈ σ 2, ZFSet.pair k L ∈ σ 3 → (∀ i ∈ L, i ∈ dom (σ 0)) →
          ∀ r ∈ σ 4, dom r = L → r ⊆ σ 0 →
            ∀ T ∈ σ 5, ZFSet.pair k T ∈ σ 6 → r ∉ T) :=
      (PureDelta0.mem 0 1).and
        (PureDelta0.ball 2 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 5).imp
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 3)).imp
            (PureDelta0.ball 6 ((rnd_pureDelta0_domEq 0 1).imp ((PureDelta0.subset 0 3).imp
              (PureDelta0.ball 8 ((PureDelta0.pair_mem 3 0 10).imp
                (PureDelta0.mem 1 0).not)))))))))
    have hD1 := hRaw.toDefinable1 (M := N)
      [fsRndCylTree s, ZFSet.omega.{u}, LFunc, rndBinSeqs.{u}, ran F, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun t _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]; rfl) hB
  have hQSub : Q ⊆ fsRndCylTree s := fun t ht => (ZFSet.mem_sep.mp ht).2.1
  have hQTree : rndIsTree Q := by
    refine ⟨fun t ht => (ZFSet.mem_sep.mp ht).1, fun t ht m hm hSub => ?_⟩
    obtain ⟨_, htCyl, htAvoid⟩ := ZFSet.mem_sep.mp ht
    have hResCyl := (fsRndCylTree_isPrunedTree hsB).1.2 t htCyl m hm hSub
    refine ZFSet.mem_sep.mpr ⟨(fsRndCylTree_isPrunedTree hsB).1.1 hResCyl, hResCyl,
      fun k hkW L hLW hkL hLDom r hrB hrD hrSub T hTR hkT hrT => ?_⟩
    have hDomRes : dom (restrict t m) = m := by
      ext x; rw [mem_dom]; constructor
      · rintro ⟨y, hy⟩; obtain ⟨_, a, ha, b, hP⟩ := mem_restrict.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact ha
      · intro hx; obtain ⟨y, hy⟩ := mem_dom.mp (hSub hx)
        exact ⟨y, mem_restrict.mpr ⟨hy, x, hx, y, rfl⟩⟩
    exact htAvoid k hkW L hLW hkL (fun x hx => hSub (hDomRes ▸ hLDom hx))
      r hrB hrD (fun z hz => (mem_restrict.mp (hrSub hz)).1) T hTR hkT hrT
  have hQDisj : ∀ k : ℕ, fsRndMeas (Q ∩ apply F (zfNat.{u} k)) = 0 := by
    intro k; rw [fsRndMeas_eq_rndMeas]
    refine le_antisymm ?_ (rndMeas_nonneg _)
    have hD := rndMeas_le_density (Q ∩ apply F (zfNat.{u} k)) (Lk k)
    have hC0 : (rndLevelSet (Q ∩ apply F (zfNat.{u} k)) (Lk k)).card = 0 := by
      rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
      intro f hf
      simp only [rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and, ZFSet.mem_inter] at hf
      have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ zfNat_mem_omega k)
      exact (ZFSet.mem_sep.mp hf.1).2.2 (zfNat k) (zfNat_mem_omega k) (zfNat (Lk k))
        (zfNat_mem_omega (Lk k)) (hLkMem k)
        (dom_eq_of_isFunc (rndOfFinBool_isFunc f) ▸ fun _ h => h)
        (rndOfFinBool f) (rndOfFinBool_mem_binSeqs f)
        (dom_eq_of_isFunc (rndOfFinBool_isFunc f)) (fun _ h => h)
        (apply F (zfNat k)) (mem_ran.mpr ⟨_, hPairF⟩) hPairF hf.2
    unfold rndDensity at hD; rw [hC0] at hD; norm_num at hD; exact hD
  have hQPos := exhaust_Q_meas_ge hs hFFunc hFTree hNo Lk hLkMem hLkGood hLkUnique rfl
  let Q' := rndPrune Q
  have hQ'M : Q' ∈ N := rndPrune_mem hQM
  have hQ'Meas : fsRndMeas Q' = fsRndMeas Q := by
    rw [fsRndMeas_eq_rndMeas, fsRndMeas_eq_rndMeas]; exact rndMeas_rndPrune hQTree
  have hQ'Pos : 0 < fsRndMeas Q' := by
    rw [hQ'Meas]; have h8 : (0 : ℝ) < (1 / 8 : ℝ) * (1 / (2 : ℝ) ^ n) := by positivity
    linarith
  have hQ'Pruned : rndIsPrunedTree Q' :=
    rndPrune_isPrunedTree_of_pos hQTree (by rw [← fsRndMeas_eq_rndMeas, ← hQ'Meas]; exact hQ'Pos)
  have hQ'SubQ : Q' ⊆ Q := ZFSet.sep_subset
  obtain ⟨k, hkPos⟩ := hPred Q' hQ'M hQ'Pruned hQ'Pos (fun t ht => hQSub (hQ'SubQ ht))
  have hLe : fsRndMeas (Q' ∩ apply F (zfNat.{u} k)) ≤ fsRndMeas (Q ∩ apply F (zfNat.{u} k)) :=
    fsRndMeas_mono (fun t ht => ZFSet.mem_inter.mpr ⟨hQ'SubQ (ZFSet.mem_inter.mp ht).1,
      (ZFSet.mem_inter.mp ht).2⟩)
  rw [hQDisj k] at hLe; linarith

/-! ## Section 3: Syntactic Cylinder Covering (`fsRndUnionCovers`) -/

/-- Ground-model container for finite partial injections `(3 × 2^{<ω}) ⇀ (4 × 2^{<ω})`. -/
noncomputable def fsRndCylInjSet (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  b3FinSubsetsIn M (ZFSet.prod
    (ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u})
    (ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u}))

theorem fsRndCylInjSet_mem : fsRndCylInjSet M ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h3M : zfNat.{u} 3 ∈ M := hTrans hW (zfNat_mem_omega 3)
  have h4M : zfNat.{u} 4 ∈ M := hTrans hW (zfNat_mem_omega 4)
  exact b3FinSubsetsIn_mem (TransitiveModel.prod_mem
    (TransitiveModel.prod_mem h3M rndBinSeqs_mem)
    (TransitiveModel.prod_mem h4M rndBinSeqs_mem))

/-- Purely bounded predicate: `f` is an injection from `3 × { x ∈ rndLevel L | s ⊆ x }` into
`4 × { y ∈ rndLevel L | s ⊆ y }`. -/
def fsRndIsCylInj (s L f : ZFSet.{u}) : Prop :=
  let D := ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u}
  let C := ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u}
  (∀ pr ∈ f, ∃ a ∈ D, ∃ b ∈ C, pr = ZFSet.pair a b ∧
    (∃ i ∈ zfNat.{u} 3, ∃ x ∈ rndBinSeqs.{u}, a = ZFSet.pair i x ∧ dom x = L ∧ s ⊆ x) ∧
    (∃ j ∈ zfNat.{u} 4, ∃ y ∈ rndBinSeqs.{u}, b = ZFSet.pair j y ∧ dom y = L ∧ s ⊆ y)) ∧
  (∀ i ∈ zfNat.{u} 3, ∀ x ∈ rndBinSeqs.{u}, dom x = L → s ⊆ x →
    ∃ b ∈ C, ZFSet.pair (ZFSet.pair i x) b ∈ f) ∧
  (∀ a ∈ D, ∀ b₁ ∈ C, ∀ b₂ ∈ C, ZFSet.pair a b₁ ∈ f → ZFSet.pair a b₂ ∈ f → b₁ = b₂) ∧
  (∀ a₁ ∈ D, ∀ a₂ ∈ D, ∀ b ∈ C, ZFSet.pair a₁ b ∈ f → ZFSet.pair a₂ b ∈ f → a₁ = a₂)

/-- `u ∈ P_β` forces every target string `y` in the range of `f` to lie in `⋃_{ξ ∈ S} effTree ξ`. -/
def fsRndCylInjInUnion (M : Set ZFSet.{u}) [TransitiveModel M]
    (β le₂ eBook S u f : ZFSet.{u}) : Prop :=
  ∀ pr ∈ f, ∃ a ∈ ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u},
    ∃ j ∈ zfNat.{u} 4, ∃ y ∈ rndBinSeqs.{u},
      pr = ZFSet.pair a (ZFSet.pair j y) ∧
      ∃ ξ ∈ S, fsRndEffMem M β le₂ (apply eBook β) u ξ y

/-- Ground-model syntactic condition: `w ∈ P_β` forces
`(3 / 4) / 2^n ≤ fsRndMeas (fsRndCylTree s ∩ ⋃_{ξ ∈ S} fsRndEffTree (eBook β) G_β ξ)`.
Here `le₂ = fsIterLe M book ω₂^M` (which agrees with `fsIterLe M book β` on `fsDomain M β`). -/
def fsRndUnionCovers (M : Set ZFSet.{u}) [TransitiveModel M]
    (β le₂ eBook w s S : ZFSet.{u}) : Prop :=
  let Pβ := fsDomain M β
  ∀ L ∈ ZFSet.omega.{u}, dom s ⊆ L →
    ∀ q ∈ Pβ, ZFSet.pair q w ∈ le₂ →
      ∃ u ∈ Pβ, ZFSet.pair u q ∈ le₂ ∧ ∃ f ∈ fsRndCylInjSet M,
        fsRndIsCylInj s L f ∧ fsRndCylInjInUnion M β le₂ eBook S u f

/-- Helper: `fsIterLe M book β` equals `fsIterLe M book α` restricted to `fsDomain M β`,
for any `β ⊆ α ⊆ ω₂^M`. -/
theorem mem_fsIterLe_iff_aleph2 {book β p q : ZFSet.{u}}
    (hβSub : β ⊆ aleph2In M) (hβM : β ∈ M)
    (hpβ : p ∈ fsDomain M β) (hqβ : q ∈ fsDomain M β) :
    ZFSet.pair p q ∈ fsIterLe M book β ↔ ZFSet.pair p q ∈ fsIterLe M book (aleph2In M) := by
  rw [mem_fsIterLe_iff hβSub hβM, mem_fsIterLe_iff (fun _ h => h) aleph2In_mem]
  have hp2 := fsDomain_mono hβM aleph2In_mem hβSub hpβ
  have hq2 := fsDomain_mono hβM aleph2In_mem hβSub hqβ
  exact ⟨fun ⟨_, _, h1, h2⟩ => ⟨hp2, hq2, h1, h2⟩, fun ⟨_, _, h1, h2⟩ => ⟨hpβ, hqβ, h1, h2⟩⟩

/-- Helper: `fsRndEffMem` uses only `le₂` restricted to `fsDomain M β`, so `fsRndEffMem M β le₂`
agrees with `fsRndEffMem M β (fsIterLe M book β)`. -/
theorem fsRndEffMem_le2_iff {book β e p ξ s : ZFSet.{u}}
    (hβSub : β ⊆ aleph2In M) (hβM : β ∈ M) (hpβ : p ∈ fsDomain M β) :
    fsRndEffMem M β (fsIterLe M book (aleph2In M)) e p ξ s ↔
    fsRndEffMem M β (fsIterLe M book β) e p ξ s := by
  have hLeIff : ∀ a ∈ fsDomain M β, ∀ b ∈ fsDomain M β,
      ZFSet.pair a b ∈ fsIterLe M book (aleph2In M) ↔
      ZFSet.pair a b ∈ fsIterLe M book β := fun a ha b hb =>
    (mem_fsIterLe_iff_aleph2 hβSub hβM ha hb).symm
  have hTM : ∀ τ q t, q ∈ fsDomain M β →
      (fsRndTreeMem (fsDomain M β) (fsIterLe M book (aleph2In M)) τ q t ↔
       fsRndTreeMem (fsDomain M β) (fsIterLe M book β) τ q t) := fun τ q t hq => by
    unfold fsRndTreeMem
    refine ⟨fun h a ha haq => ?_, fun h a ha haq => ?_⟩
    · obtain ⟨r, hr, hra, z, hz, hzP, hrz⟩ := h a ha ((hLeIff a ha q hq).mpr haq)
      exact ⟨r, hr, (hLeIff r hr a ha).mp hra, z, hz, hzP, (hLeIff r hr z hzP).mp hrz⟩
    · obtain ⟨r, hr, hra, z, hz, hzP, hrz⟩ := h a ha ((hLeIff a ha q hq).mp haq)
      exact ⟨r, hr, (hLeIff r hr a ha).mpr hra, z, hz, hzP, (hLeIff r hr z hzP).mpr hrz⟩
  have hGood : ∀ τ q, q ∈ fsDomain M β →
      (fsRndTreeGood M β (fsIterLe M book (aleph2In M)) τ q ↔
       fsRndTreeGood M β (fsIterLe M book β) τ q) := fun τ q hq => by
    unfold fsRndTreeGood; dsimp only
    constructor
    · rintro ⟨c1, c2, c3, c4⟩
      refine ⟨(hTM τ q ∅ hq).mp c1, fun s hs m hm hSub a ha haq hMem => ?_,
        fun s hs n hn hD a ha haq hMem => ?_, fun a ha haq => ?_⟩
      · obtain ⟨r, hr, hrD, hrs, hrM⟩ := c2 s hs m hm hSub a ha ((hLeIff a ha q hq).mpr haq)
          ((hTM τ a s ha).mpr hMem)
        exact ⟨r, hr, hrD, hrs, (hTM τ a r ha).mp hrM⟩
      · obtain ⟨u, hu, hua, t, ht, h1, h2, h3, h4, htM⟩ :=
          c3 s hs n hn hD a ha ((hLeIff a ha q hq).mpr haq) ((hTM τ a s ha).mpr hMem)
        exact ⟨u, hu, (hLeIff u hu a ha).mp hua, t, ht, h1, h2, h3, h4, (hTM τ u t hu).mp htM⟩
      · obtain ⟨r, hr, hra, k, hk, hAll⟩ := c4 a ha ((hLeIff a ha q hq).mpr haq)
        refine ⟨r, hr, (hLeIff r hr a ha).mp hra, k, hk, fun n hn w hw hwr => ?_⟩
        obtain ⟨u, hu, huw, f, hf, hL, hI⟩ := hAll n hn w hw ((hLeIff w hw r hr).mpr hwr)
        exact ⟨u, hu, (hLeIff u hu w hw).mp huw, f, hf, hL, fun pr hpr =>
          let ⟨s', hs', a', ha', t', ht', hE, htM⟩ := hI pr hpr
          ⟨s', hs', a', ha', t', ht', hE, (hTM τ u t' hu).mp htM⟩⟩
    · rintro ⟨c1, c2, c3, c4⟩
      refine ⟨(hTM τ q ∅ hq).mpr c1, fun s hs m hm hSub a ha haq hMem => ?_,
        fun s hs n hn hD a ha haq hMem => ?_, fun a ha haq => ?_⟩
      · obtain ⟨r, hr, hrD, hrs, hrM⟩ := c2 s hs m hm hSub a ha ((hLeIff a ha q hq).mp haq)
          ((hTM τ a s ha).mp hMem)
        exact ⟨r, hr, hrD, hrs, (hTM τ a r ha).mpr hrM⟩
      · obtain ⟨u, hu, hua, t, ht, h1, h2, h3, h4, htM⟩ :=
          c3 s hs n hn hD a ha ((hLeIff a ha q hq).mp haq) ((hTM τ a s ha).mp hMem)
        exact ⟨u, hu, (hLeIff u hu a ha).mpr hua, t, ht, h1, h2, h3, h4, (hTM τ u t hu).mpr htM⟩
      · obtain ⟨r, hr, hra, k, hk, hAll⟩ := c4 a ha ((hLeIff a ha q hq).mp haq)
        refine ⟨r, hr, (hLeIff r hr a ha).mpr hra, k, hk, fun n hn w hw hwr => ?_⟩
        obtain ⟨u, hu, huw, f, hf, hL, hI⟩ := hAll n hn w hw ((hLeIff w hw r hr).mp hwr)
        exact ⟨u, hu, (hLeIff u hu w hw).mpr huw, f, hf, hL, fun pr hpr =>
          let ⟨s', hs', a', ha', t', ht', hE, htM⟩ := hI pr hpr
          ⟨s', hs', a', ha', t', ht', hE, (hTM τ u t' hu).mpr htM⟩⟩
  unfold fsRndEffMem; dsimp only
  constructor
  · intro h q hq hqp
    obtain ⟨r, hr, hrq, hCase⟩ := h q hq ((hLeIff q hq p hpβ).mpr hqp)
    refine ⟨r, hr, (hLeIff r hr q hq).mp hrq, ?_⟩
    rcases hCase with h0 | hBad | ⟨hG, hM⟩
    · exact Or.inl h0
    · exact Or.inr (Or.inl fun u hu hur hGu =>
        hBad u hu ((hLeIff u hu r hr).mpr hur) ((hGood _ u hu).mpr hGu))
    · exact Or.inr (Or.inr ⟨(hGood _ r hr).mp hG, (hTM _ r s hr).mp hM⟩)
  · intro h q hq hqp
    obtain ⟨r, hr, hrq, hCase⟩ := h q hq ((hLeIff q hq p hpβ).mp hqp)
    refine ⟨r, hr, (hLeIff r hr q hq).mpr hrq, ?_⟩
    rcases hCase with h0 | hBad | ⟨hG, hM⟩
    · exact Or.inl h0
    · exact Or.inr (Or.inl fun u hu hur hGu =>
        hBad u hu ((hLeIff u hu r hr).mp hur) ((hGood _ u hu).mp hGu))
    · exact Or.inr (Or.inr ⟨(hGood _ r hr).mpr hG, (hTM _ r s hr).mpr hM⟩)

/-- `DefinablePred` for `fsRndIsCylInj (ρ 0) (ρ 1) (ρ 2)`. -/
theorem definablePred_fsRndIsCylInj :
    DefinablePred M (fun ρ => fsRndIsCylInj (ρ 0) (ρ 1) (ρ 2)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h3M : zfNat.{u} 3 ∈ M := hTrans hW (zfNat_mem_omega 3)
  have h4M : zfNat.{u} 4 ∈ M := hTrans hW (zfNat_mem_omega 4)
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hD : ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u} ∈ M := TransitiveModel.prod_mem h3M hB
  have hC : ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u} ∈ M := TransitiveModel.prod_mem h4M hB
  -- Env: `0=s, 1=L, 2=f, 3=zfNat 3, 4=zfNat 4, 5=B, 6=D, 7=C`.
  have hRaw : PureDelta0 (fun σ : ℕ → ZFSet.{u} =>
      (∀ pr ∈ σ 2, ∃ a ∈ σ 6, ∃ b ∈ σ 7, pr = ZFSet.pair a b ∧
        (∃ i ∈ σ 3, ∃ x ∈ σ 5, a = ZFSet.pair i x ∧ dom x = σ 1 ∧ σ 0 ⊆ x) ∧
        (∃ j ∈ σ 4, ∃ y ∈ σ 5, b = ZFSet.pair j y ∧ dom y = σ 1 ∧ σ 0 ⊆ y)) ∧
      (∀ i ∈ σ 3, ∀ x ∈ σ 5, dom x = σ 1 → σ 0 ⊆ x →
        ∃ a ∈ σ 6, a = ZFSet.pair i x ∧ ∃ b ∈ σ 7, ZFSet.pair a b ∈ σ 2) ∧
      (∀ a ∈ σ 6, ∀ b₁ ∈ σ 7, ∀ b₂ ∈ σ 7, ZFSet.pair a b₁ ∈ σ 2 → ZFSet.pair a b₂ ∈ σ 2 → b₁ = b₂) ∧
      (∀ a₁ ∈ σ 6, ∀ a₂ ∈ σ 6, ∀ b ∈ σ 7,
        ZFSet.pair a₁ b ∈ σ 2 → ZFSet.pair a₂ b ∈ σ 2 → a₁ = a₂)) := by
    let c1 := PureDelta0.ball 2 (PureDelta0.bex 7 (PureDelta0.bex 9
      ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 6 (PureDelta0.bex 9 ((PureDelta0.isPair 1 0 3).and
          ((rnd_pureDelta0_domEq 0 6).and (PureDelta0.subset 5 0))))).and
         (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 1 0 2).and
          ((rnd_pureDelta0_domEq 0 6).and (PureDelta0.subset 5 0)))))))))
    let c2 := PureDelta0.ball 3 (PureDelta0.ball 6 ((rnd_pureDelta0_domEq 0 3).imp
      ((PureDelta0.subset 2 0).imp (PureDelta0.bex 8 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.bex 10 (PureDelta0.pair_mem 1 0 6)))))))
    let c3 := PureDelta0.ball 6 (PureDelta0.ball 8 (PureDelta0.ball 9
      ((PureDelta0.pair_mem 2 1 5).imp ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.eq 1 0)))))
    let c4 := PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 9
      ((PureDelta0.pair_mem 2 0 5).imp ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.eq 2 1)))))
    exact c1.and (c2.and (c3.and c4))
  have hD0 := PureDelta0.toDefinablePred (M := M) hRaw
  have hRe := hD0.reindex (fun
    | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 0 | 4 => 1 | 5 => 2 | 6 => 3 | _ => 4)
  exact (((((hRe.spec h3M).spec h4M).spec hB).spec hD).spec hC).of_iff fun ρ _ => by
    simp only [fsRndIsCylInj, Function.comp_apply, envCons_zero, envCons_succ]
    refine and_congr_right fun _ => and_congr_left fun _ => ?_
    refine forall_congr' fun i => imp_congr_right fun hi => forall_congr' fun x =>
      imp_congr_right fun hx => imp_congr_right fun _ => imp_congr_right fun _ => ?_
    exact ⟨fun ⟨a, _, hEq, b, hb, h⟩ => ⟨b, hb, hEq ▸ h⟩,
      fun ⟨b, hb, h⟩ =>
        ⟨ZFSet.pair i x, ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩, rfl, b, hb, h⟩⟩

/-- `DefinablePred` for `fsRndUnionCovers M (ρ 0) le₂ eBook (ρ 1) (ρ 2) (ρ 3)` where `le₂` and
`eBook` are fixed constants in `M` and `β = ρ 0` is a variable! -/
theorem definablePred_fsRndUnionCovers {le₂ eBook : ZFSet.{u}}
    (hle₂M : le₂ ∈ M) (heBookM : eBook ∈ M)
    (heBookSpec : ∀ α ∈ aleph2In M,
      apply eBook α ∈ TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M α)) :
    DefinablePred M (fun ρ =>
      ρ 0 ∈ aleph2In M → ρ 3 ⊆ aleph1In M →
        fsRndUnionCovers M (ρ 0) le₂ eBook (ρ 1) (ρ 2) (ρ 3)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h3M : zfNat.{u} 3 ∈ M := hTrans hW (zfNat_mem_omega 3)
  have h4M : zfNat.{u} 4 ∈ M := hTrans hW (zfNat_mem_omega 4)
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hD : ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u} ∈ M := TransitiveModel.prod_mem h3M hB
  have hC : ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u} ∈ M := TransitiveModel.prod_mem h4M hB
  have hInjM : fsRndCylInjSet M ∈ M := fsRndCylInjSet_mem
  have hRanE : ran eBook ∈ M := ran_mem heBookM
  -- First, `DefinablePred` for `fsRndEffMemRaw M (ρ 0) le₂ (ρ 1) (ρ 2) (ρ 3) (ρ 4)`.
  have hEffRaw : DefinablePred M (fun σ => fsRndEffMemRaw M (σ 0) le₂ (σ 1) (σ 2) (σ 3) (σ 4)) := by
    have hD := (definablePred_fsRndEffMemRaw (M := M)).reindex (fun
      | 0 => 1 | 1 => 0 | 2 => 2 | 3 => 3 | 4 => 4 | _ => 5)
    exact (hD.spec hle₂M).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- Vars: `0=y, 1=f, 2=u, 3=S, 4=β, 5=e`. Under `∃ ξ`: `0=ξ, 1=y, 2=f, 3=u, 4=S, 5=β, 6=e`.
  have hExXi : DefinablePred M (fun σ =>
      ∃ ξ ∈ σ 3, fsRndEffMemRaw M (σ 4) le₂ (σ 5) (σ 2) ξ (σ 0)) := by
    have hMem : DefinablePred M (fun σ => σ 0 ∈ σ 4) := (Delta0Pred.mem hNe 0 4).toDefinable
    have hEff := hEffRaw.reindex (fun | 0 => 5 | 1 => 6 | 2 => 3 | 3 => 0 | _ => 1)
    exact (hMem.and hEff).ex.of_iff fun σ hσM => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨ξ, _, h1, h2⟩ => ⟨ξ, h1, h2⟩,
        fun ⟨ξ, h1, h2⟩ => ⟨ξ, hTrans (hσM 3) h1, h1, h2⟩⟩
  have hInjInU : DefinablePred M (fun σ =>
      ∀ pr ∈ σ 0, ∃ a ∈ ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u},
        ∃ j ∈ zfNat.{u} 4, ∃ y ∈ rndBinSeqs.{u},
          pr = ZFSet.pair a (ZFSet.pair j y) ∧
          ∃ ξ ∈ σ 2, fsRndEffMemRaw M (σ 3) le₂ (σ 4) (σ 1) ξ y) := by
    have hIsB : DefinablePred M (fun σ => σ 0 = ZFSet.pair (σ 2) (σ 1)) :=
      (Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable
    have hIsPr : DefinablePred M (fun σ => σ 4 = ZFSet.pair (σ 3) (σ 0)) :=
      (Delta0Pred.isPair hTrans hNe 3 0 4).toDefinable
    have hXiShift := hExXi.reindex (fun | 0 => 1 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | _ => 9)
    have hExB := ((DefinablePred.mem_const hC 0).and (hIsB.and (hIsPr.and hXiShift))).ex
    have hExY := ((DefinablePred.mem_const hB 0).and hExB).ex
    have hExJ := ((DefinablePred.mem_const h4M 0).and hExY).ex
    have hExA := ((DefinablePred.mem_const hD 0).and hExJ).ex
    have hMemPr : DefinablePred M (fun σ => σ 0 ∈ σ 1) := (Delta0Pred.mem hNe 0 1).toDefinable
    exact (hMemPr.imp hExA).all.of_iff fun σ hσM => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · intro h pr hpr
        obtain ⟨a, _, haD, j, _, hj4, y, _, hyB, b, _, _, rfl, hEq, hXi⟩ :=
          h pr (hTrans (hσM 0) hpr) hpr
        exact ⟨a, haD, j, hj4, y, hyB, hEq, hXi⟩
      · intro h pr _ hpr
        obtain ⟨a, haD, j, hj4, y, hyB, hEq, hXi⟩ := h pr hpr
        have hbC : ZFSet.pair j y ∈ ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u} :=
          ZFSet.pair_mem_prod.mpr ⟨hj4, hyB⟩
        exact ⟨a, hTrans hD haD, haD, j, hTrans h4M hj4, hj4, y, hTrans hB hyB, hyB,
          ZFSet.pair j y, hTrans hC hbC, hbC, rfl, hEq, hXi⟩
  have hCylI : DefinablePred M (fun σ => fsRndIsCylInj (σ 7) (σ 3) (σ 0)) :=
    (definablePred_fsRndIsCylInj (M := M)).reindex (fun | 0 => 7 | 1 => 3 | _ => 0)
  have hInjU : DefinablePred M (fun σ =>
      ∀ pr ∈ σ 0, ∃ a ∈ ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u},
        ∃ j ∈ zfNat.{u} 4, ∃ y ∈ rndBinSeqs.{u},
          pr = ZFSet.pair a (ZFSet.pair j y) ∧
          ∃ ξ ∈ σ 8, fsRndEffMemRaw M (σ 5) le₂ (σ 4) (σ 1) ξ y) :=
    hInjInU.reindex (fun | 0 => 0 | 1 => 1 | 2 => 8 | 3 => 5 | _ => 4)
  have hExF := ((DefinablePred.mem_const hInjM 0).and (hCylI.and hInjU)).ex
  have hUMem : DefinablePred M (fun σ => σ 0 ∈ fsDomain M (aleph2In M) ∧ dom (σ 0) ⊆ σ 4) :=
    (definablePred_mem_fsDomain_raw (M := M)).reindex (fun | 0 => 0 | _ => 4)
  have hULeQ : DefinablePred M (fun σ => ZFSet.pair (σ 0) (σ 1) ∈ le₂) :=
    (definablePred_pair_mem_const hle₂M).reindex (fun | 0 => 0 | _ => 1)
  have hExU := (hUMem.and (hULeQ.and hExF)).ex
  have hQMem : DefinablePred M (fun σ => σ 0 ∈ fsDomain M (aleph2In M) ∧ dom (σ 0) ⊆ σ 3) :=
    (definablePred_mem_fsDomain_raw (M := M)).reindex (fun | 0 => 0 | _ => 3)
  have hQLeW : DefinablePred M (fun σ => ZFSet.pair (σ 0) (σ 4) ∈ le₂) :=
    (definablePred_pair_mem_const hle₂M).reindex (fun | 0 => 0 | _ => 4)
  have hAllQ := (hQMem.imp (hQLeW.imp hExU)).all
  have hDomSubL : DefinablePred M (fun σ => dom (σ 4) ⊆ σ 0) :=
    PureDelta0.toDefinablePred (M := M) (PureDelta0.ball_dom 4 (PureDelta0.mem 0 1))
  have hAllL := ((DefinablePred.mem_const hW 0).imp (hDomSubL.imp hAllQ)).all
  have hIsApp : DefinablePred M (fun σ => σ 0 = apply eBook (σ 1)) := by
    have hRaw : PureDelta0 (fun τ : ℕ → ZFSet.{u} =>
        (∀ z ∈ τ 0, ∃ y ∈ τ 2, ZFSet.pair (τ 1) y ∈ τ 3 ∧ z ∈ y) ∧
        (∀ y ∈ τ 2, ZFSet.pair (τ 1) y ∈ τ 3 → y ⊆ τ 0)) :=
      (PureDelta0.ball 0 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 3 0 5).and (PureDelta0.mem 1 0)))).and
        (PureDelta0.ball 2 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.subset 0 1)))
    have hD0 := PureDelta0.toDefinablePred (M := M) hRaw
    have hRe := hD0.reindex (fun | 0 => 2 | 1 => 3 | 2 => 0 | _ => 1)
    exact ((hRe.spec hRanE).spec heBookM).of_iff fun σ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩
        apply ZFSet.ext; intro z; constructor
        · intro hz; obtain ⟨y, _, hβy, hzy⟩ := h1 z hz
          exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hβy⟩, hβy⟩, hzy⟩
        · intro hz; obtain ⟨y, hyS, hzy⟩ := ZFSet.mem_sUnion.mp hz
          obtain ⟨hyR, hβy⟩ := ZFSet.mem_sep.mp hyS
          exact h2 y hyR hβy hzy
      · intro hEq
        rw [hEq]
        refine ⟨fun z hz => ?_, fun y hyR hβy z hzy => ?_⟩
        · obtain ⟨y, hyS, hzy⟩ := ZFSet.mem_sUnion.mp hz
          obtain ⟨hyR, hβy⟩ := ZFSet.mem_sep.mp hyS
          exact ⟨y, hyR, hβy, hzy⟩
        · exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyR, hβy⟩, hzy⟩
  have hExE := (hIsApp.and hAllL).ex
  have hβ2 : DefinablePred M (fun ρ => ρ 0 ∈ aleph2In M) :=
    DefinablePred.mem_const aleph2In_mem 0
  have hSSub1 : DefinablePred M (fun ρ => ρ 3 ⊆ aleph1In M) :=
    (((Delta0Pred.subset hTrans hNe 1 0).toDefinable).spec aleph1In_mem).reindex (fun _ => 3)
      |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine (hβ2.imp (hSSub1.imp hExE)).of_iff fun ρ _ => ?_
  simp only [envCons_zero, envCons_succ]
  refine imp_congr_right fun hβ => imp_congr_right fun hSSub => ?_
  have hβM : ρ 0 ∈ M := hTrans aleph2In_mem hβ
  have hβSub : ρ 0 ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hβ
  have hDomIff :
      ∀ x, (x ∈ fsDomain M (aleph2In M) ∧ dom x ⊆ ρ 0) ↔ x ∈ fsDomain M (ρ 0) := fun x =>
    (mem_fsDomain_iff_dom_subset (M := M) hβM aleph2In_mem hβSub).symm
  have heFuns := (TransitiveModel.mem_funsIn aleph1In_mem (fsRndTreeNames_mem hβM)).mp
    (heBookSpec (ρ 0) hβ)
  have heM : apply eBook (ρ 0) ∈ M := heFuns.1
  have hEffEq : ∀ u ξ y, ξ ∈ ρ 3 → y ∈ rndBinSeqs.{u} →
      (fsRndEffMemRaw M (ρ 0) le₂ (apply eBook (ρ 0)) u ξ y ↔
       fsRndEffMem M (ρ 0) le₂ (apply eBook (ρ 0)) u ξ y) := fun u ξ y hξ hy =>
    (fsRndEffMem_iff_raw hβ heFuns.2 (hSSub hξ) hy).symm
  constructor
  · rintro ⟨e, _, rfl, hCov⟩ L hLW hDomS q hq hqw
    have hqM : q ∈ M := hTrans (fsDomain_mem hβM) hq
    obtain ⟨u, _, hu, huq, f, _, hf, hCyl, hInj⟩ :=
      hCov L (hTrans hW hLW) hLW hDomS q hqM ((hDomIff q).mpr hq) hqw
    exact ⟨u, (hDomIff u).mp hu, huq, f, hf, hCyl, fun pr hpr =>
      let ⟨a, ha, j, hj, y, hy, hE, ξ, hξ, hEff⟩ := hInj pr hpr
      ⟨a, ha, j, hj, y, hy, hE, ξ, hξ, (hEffEq u ξ y hξ hy).mp hEff⟩⟩
  · intro hCov
    refine ⟨apply eBook (ρ 0), heM, rfl, fun L _ hLW hDomS q _ hq hqw => ?_⟩
    obtain ⟨u, hu, huq, f, hf, hCyl, hInj⟩ := hCov L hLW hDomS q ((hDomIff q).mp hq) hqw
    exact ⟨u, hTrans (fsDomain_mem hβM) hu, (hDomIff u).mpr hu, huq, f, hTrans hInjM hf, hf, hCyl,
      fun pr hpr =>
        let ⟨a, ha, j, hj, y, hy, hE, ξ, hξ, hEff⟩ := hInj pr hpr
        ⟨a, ha, j, hj, y, hy, hE, ξ, hξ, (hEffEq u ξ y hξ hy).mpr hEff⟩⟩

/-- **Soundness of `fsRndUnionCovers`**: if `w ∈ K` satisfies `fsRndUnionCovers`, then in `M[K]`,
`(3 / 4) * (1 / 2^n) ≤ fsRndMeas (fsRndCylTree s ∩ ⋃_{ξ ∈ S} fsRndEffTree (eBook β) G_β ξ)`. -/
theorem fsRndUnionCovers_sound (M : CTM.{u}) {book eBook β w s S : ZFSet.{u}} {n : ℕ}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α))
    (hβ2 : β ∈ aleph2In M.carrier) (hs : s ∈ rndLevel (zfNat.{u} n))
    (hSM : S ∈ M.carrier) (hSSub : S ⊆ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) K)
    (hwK : w ∈ K)
    (hCov : fsRndUnionCovers M.carrier β (fsIterLe M.carrier book (aleph2In M.carrier))
      eBook w s S) :
    let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hβ2
    let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
    let GSet := genericSet Pβ K
    (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤
      fsRndMeas (fsRndCylTree s ∩
        ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u}) := by
  classical
  dsimp only
  let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let GSet := genericSet Pβ K
  let U := fsRndCylTree s ∩
    ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u}
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
  have hsB := mem_rndLevel_mem_binSeqs hs
  have hDomS := mem_rndLevel_dom hs
  have hUTree : rndIsTree U := by
    refine ⟨fun t ht => (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).1).1, fun t ht d hd hSub => ?_⟩
    obtain ⟨htCyl, _, ξ, hξS, htEff⟩ := ZFSet.mem_inter.mp ht |>.imp id ZFSet.mem_sep.mp
    have hResCyl := (fsRndCylTree_isPrunedTree hsB).1.2 t htCyl d hd hSub
    exact ZFSet.mem_inter.mpr ⟨hResCyl, ZFSet.mem_sep.mpr
      ⟨(fsRndCylTree_isPrunedTree hsB).1.1 hResCyl, ξ, hξS,
       (fsRndEffTree_isPrunedTree (apply eBook β) GSet ξ).1.2 t htEff d hd hSub⟩⟩
  rw [fsRndMeas_eq_rndMeas, le_rndMeas_iff]; intro L
  -- It suffices to prove `(3/4) / 2^n ≤ rndDensity U L'` for `L' = max L n` (since `U` is a tree!).
  let L' := max L n
  suffices hL' : (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ rndDensity U L' from
    hL'.trans (rndDensity_antitone hUTree (le_max_left L n))
  have hnL' : n ≤ L' := le_max_right L n
  -- The set of `u ∈ Pβ` witnessing a cylinder injection at level `L'` is dense below `w` in `M`.
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have hle₂M : le₂ ∈ M.carrier := (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)).le_mem
  let DL := ZFSet.sep (fun u => ∃ f ∈ fsRndCylInjSet M.carrier,
      fsRndIsCylInj s (zfNat.{u} L') f ∧
      fsRndCylInjInUnion M.carrier β le₂ eBook S u f) Pβ.P
  have hDLM : DL ∈ M.carrier := by
    have hTrans := TransitiveModel.trans (M := M.carrier)
    have hNe := TransitiveModel.nonempty (M := M.carrier)
    have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have h3M : zfNat.{u} 3 ∈ M.carrier := hTrans hW (zfNat_mem_omega 3)
    have h4M : zfNat.{u} 4 ∈ M.carrier := hTrans hW (zfNat_mem_omega 4)
    have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
    have hD : ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u} ∈ M.carrier := TransitiveModel.prod_mem h3M hB
    have hC : ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u} ∈ M.carrier := TransitiveModel.prod_mem h4M hB
    have hsM : s ∈ M.carrier := hTrans hB hsB
    have hL'M : zfNat.{u} L' ∈ M.carrier := hTrans hW (zfNat_mem_omega L')
    have heFuns := (TransitiveModel.mem_funsIn aleph1In_mem (fsRndTreeNames_mem hβM)).mp
      (heBookSpec β hβ2)
    have heβM : apply eBook β ∈ M.carrier := heFuns.1
    have hEffFixed : DefinablePred M.carrier (fun σ =>
        fsRndEffMemRaw M.carrier β le₂ (apply eBook β) (σ 0) (σ 1) (σ 2)) :=
      ((((definablePred_fsRndEffMemRaw (M := M.carrier)).spec hβM).spec hle₂M).spec heβM)
        |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hExXi : DefinablePred M.carrier (fun σ =>
        ∃ ξ ∈ S, fsRndEffMemRaw M.carrier β le₂ (apply eBook β) (σ 1) ξ (σ 0)) :=
      ((DefinablePred.mem_const hSM 0).and
        (hEffFixed.reindex (fun | 0 => 2 | 1 => 0 | _ => 1))).ex.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨ξ, _, h1, h2⟩ => ⟨ξ, h1, h2⟩, fun ⟨ξ, h1, h2⟩ => ⟨ξ, hTrans hSM h1, h1, h2⟩⟩
    have hInjU : DefinablePred M.carrier (fun σ =>
        ∀ pr ∈ σ 0, ∃ a ∈ ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u},
          ∃ j ∈ zfNat.{u} 4, ∃ y ∈ rndBinSeqs.{u},
            pr = ZFSet.pair a (ZFSet.pair j y) ∧
            ∃ ξ ∈ S, fsRndEffMemRaw M.carrier β le₂ (apply eBook β) (σ 1) ξ y) := by
      have hIsB := (Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable
      have hIsPr := (Delta0Pred.isPair hTrans hNe 3 0 4).toDefinable
      have hXiSh := hExXi.reindex (fun | 0 => 1 | _ => 6)
      have hExB := ((DefinablePred.mem_const hC 0).and (hIsB.and (hIsPr.and hXiSh))).ex
      have hExY := ((DefinablePred.mem_const hB 0).and hExB).ex
      have hExJ := ((DefinablePred.mem_const h4M 0).and hExY).ex
      have hExA := ((DefinablePred.mem_const hD 0).and hExJ).ex
      have hMemPr := (Delta0Pred.mem hNe 0 1).toDefinable
      exact (hMemPr.imp hExA).all.of_iff fun σ hσM => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        constructor
        · intro h pr hpr
          obtain ⟨a, _, haD, j, _, hj4, y, _, hyB, b, _, _, rfl, hEq, hXi⟩ :=
            h pr (hTrans (hσM 0) hpr) hpr
          exact ⟨a, haD, j, hj4, y, hyB, hEq, hXi⟩
        · intro h pr _ hpr
          obtain ⟨a, haD, j, hj4, y, hyB, hEq, hXi⟩ := h pr hpr
          have hbC : ZFSet.pair j y ∈ ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u} :=
            ZFSet.pair_mem_prod.mpr ⟨hj4, hyB⟩
          exact ⟨a, hTrans hD haD, haD, j, hTrans h4M hj4, hj4, y, hTrans hB hyB, hyB,
            ZFSet.pair j y, hTrans hC hbC, hbC, rfl, hEq, hXi⟩
    have hCylF : DefinablePred M.carrier (fun σ => fsRndIsCylInj s (zfNat.{u} L') (σ 0)) :=
      (((definablePred_fsRndIsCylInj (M := M.carrier)).spec hsM).spec hL'M).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hExF := ((DefinablePred.mem_const fsRndCylInjSet_mem 0).and (hCylF.and hInjU)).ex
    exact TransitiveModel.sep_mem_of_definable (hExF.of_iff fun u _ => by
      simp only [envCons_zero, envCons_succ, fsRndCylInjInUnion]
      constructor
      · rintro ⟨f, _, hfM, hCyl, hInj⟩
        refine ⟨f, hfM, hCyl, fun pr hpr =>
          let ⟨a, ha, j, hj, y, hy, hE, ξ, hξ, hEff⟩ := hInj pr hpr
          ⟨a, ha, j, hj, y, hy, hE, ξ, hξ,
            (fsRndEffMem_iff_raw hβ2 heFuns.2 (hSSub hξ) hy).mpr hEff⟩⟩
      · rintro ⟨f, hfM, hCyl, hInj⟩
        refine ⟨f, hTrans fsRndCylInjSet_mem hfM, hfM, hCyl, fun pr hpr =>
          let ⟨a, ha, j, hj, y, hy, hE, ξ, hξ, hEff⟩ := hInj pr hpr
          ⟨a, ha, j, hj, y, hy, hE, ξ, hξ,
            (fsRndEffMem_iff_raw hβ2 heFuns.2 (hSSub hξ) hy).mp hEff⟩⟩)
      Pβ.P_mem
  have hDLDense : Pβ.IsDenseBelow w DL := fun q hq hqw => by
    have hqw2 : ZFSet.pair q w ∈ le₂ :=
      (mem_fsIterLe_iff_aleph2 hβSub hβM hq (hK.subset hwK)).mp hqw
    obtain ⟨u, hu, huq2, f, hf, hCyl, hInj⟩ :=
      hCov (zfNat L') (zfNat_mem_omega L') (hDomS.symm ▸ zfNat_subset_iff.mpr hnL') q hq hqw2
    exact ⟨u, ZFSet.mem_sep.mpr ⟨hu, f, hf, hCyl, hInj⟩,
      (mem_fsIterLe_iff_aleph2 hβSub hβM hu hq).mpr huq2⟩
  obtain ⟨u, huK, huDL, _⟩ := hK.meets_denseBelow hwK hDLM hDLDense
  obtain ⟨huP, f, _, hCyl, hInj⟩ := ZFSet.mem_sep.mp huDL
  -- Now `f` injects `Fin 3 × rndLevelSet (fsRndCylTree s) L'` into `Fin 4 × rndLevelSet U L'`!
  let AL := rndLevelSet (fsRndCylTree s) L'
  let BL := rndLevelSet U L'
  have hMap : ∀ p : Fin 3 × (Fin L' → Bool), p ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL →
      ∃ q : Fin 4 × (Fin L' → Bool), q ∈ (Finset.univ : Finset (Fin 4)) ×ˢ BL ∧
        ZFSet.pair (ZFSet.pair (zfNat.{u} p.1.val) (rndOfFinBool.{u} p.2))
          (ZFSet.pair (zfNat.{u} q.1.val) (rndOfFinBool.{u} q.2)) ∈ f := by
    intro p hp
    have hpAL : p.2 ∈ AL := (Finset.mem_product.mp hp).2
    have hSubS := cyl_sub_of_mem_ge hs hnL' (Finset.mem_filter.mp hpAL).2
    obtain ⟨b, _, hPairf⟩ := hCyl.2.1 (zfNat p.1.val) (zfNat_mem_iff.mpr p.1.isLt)
      (rndOfFinBool p.2) (rndOfFinBool_mem_binSeqs p.2)
      (dom_eq_of_isFunc (rndOfFinBool_isFunc p.2)) hSubS
    obtain ⟨_, _, _, _, hEq1, _, j, hj4, y, hyB, hEq2, hyD, hsy⟩ := hCyl.1 _ hPairf
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, j', hj4', y', hyB', hEq3, ξ, hξS, hEff2⟩ := hInj _ hPairf
    obtain ⟨_, hP3⟩ := ZFSet.pair_inj.mp hEq3
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq2.symm.trans hP3)
    obtain ⟨jn, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 4) hj4)
    have hjn : jn < 4 := zfNat_mem_iff.mp hj4
    obtain ⟨_, _, hyF⟩ := mem_finSeqs.mp hyB
    rw [← dom_eq_of_isFunc hyF, hyD] at hyF
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool hyF
    -- Use `fsRndEffMem_iff_forall_generic` to get `rndOfFinBool v ∈ fsRndEffTree (eBook β) GSet ξ`!
    have hEffβ : fsRndEffMem M.carrier β (fsIterLe M.carrier book β) (apply eBook β) u ξ
        (rndOfFinBool.{u} v) := (fsRndEffMem_le2_iff hβSub hβM huP).mp hEff2
    have heFuns' := (TransitiveModel.mem_funsIn aleph1In_mem (fsRndTreeNames_mem hβM)).mp
      (heBookSpec β hβ2)
    have hvEff : rndOfFinBool.{u} v ∈ fsRndEffTree (apply eBook β) GSet ξ :=
      (fsRndEffMem_iff_forall_generic M hBookM hBookFunc hβ2 heFuns'.2 huP
        (hSSub hξS) hyB).mp hEffβ K hK huK
    have hvU : rndOfFinBool.{u} v ∈ U := ZFSet.mem_inter.mpr
      ⟨ZFSet.mem_sep.mpr ⟨hyB, Or.inr hsy⟩, ZFSet.mem_sep.mpr ⟨hyB, ξ, hξS, hvEff⟩⟩
    exact ⟨(⟨jn, hjn⟩, v), Finset.mem_product.mpr ⟨Finset.mem_univ _,
      Finset.mem_filter.mpr ⟨Finset.mem_univ v, hvU⟩⟩, hEq2 ▸ hPairf⟩
  let φ : Fin 3 × (Fin L' → Bool) → Fin 4 × (Fin L' → Bool) := fun p =>
    if h : p ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL then (hMap p h).choose
    else (⟨0, by omega⟩, fun _ => false)
  have hφMem : ∀ p ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL,
      φ p ∈ (Finset.univ : Finset (Fin 4)) ×ˢ BL :=
    fun p hp => by simp only [φ, hp, ↓reduceDIte]; exact (hMap p hp).choose_spec.1
  have hφInj : Set.InjOn φ (((Finset.univ : Finset (Fin 3)) ×ˢ AL : Finset _) : Set _) := by
    intro p₁ hp₁ p₂ hp₂ hEq
    have h1 := (hMap p₁ hp₁).choose_spec.2
    have h2 := (hMap p₂ hp₂).choose_spec.2
    have hEq' : (hMap p₁ hp₁).choose = (hMap p₂ hp₂).choose := by
      have hp₁' : p₁ ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL := hp₁
      have hp₂' : p₂ ∈ (Finset.univ : Finset (Fin 3)) ×ˢ AL := hp₂
      simpa only [φ, hp₁', hp₂', ↓reduceDIte] using hEq
    rw [hEq'] at h1
    have hAEq := hCyl.2.2.2
      _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p₁.1.isLt, rndOfFinBool_mem_binSeqs p₁.2⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p₂.1.isLt, rndOfFinBool_mem_binSeqs p₂.2⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (hMap p₂ hp₂).choose.1.isLt,
        rndOfFinBool_mem_binSeqs (hMap p₂ hp₂).choose.2⟩) h1 h2
    obtain ⟨hF, hS⟩ := ZFSet.pair_inj.mp hAEq
    exact Prod.ext (Fin.ext (zfNat_injective hF)) (rndOfFinBool_injective hS)
  have hCard := Finset.card_le_card_of_injOn φ (fun p hp => hφMem p hp) hφInj
  rw [Finset.card_product, Finset.card_product, Finset.card_univ, Finset.card_univ,
    Fintype.card_fin, Fintype.card_fin] at hCard
  have hALGe : 1 / (2 : ℝ) ^ n ≤ rndDensity (fsRndCylTree s) L' := by
    have hEq := fsRndMeas_fsRndCylTree hs; rw [fsRndMeas_eq_rndMeas] at hEq
    exact hEq ▸ rndMeas_le_density (fsRndCylTree s) L'
  have hPowPos : (0 : ℝ) < (2 : ℝ) ^ L' := by positivity
  have hCardR : (3 : ℝ) * (AL.card : ℝ) ≤ (4 : ℝ) * (BL.card : ℝ) := by exact_mod_cast hCard
  unfold rndDensity at hALGe ⊢
  have hDiv := div_le_div_of_nonneg_right hCardR hPowPos.le
  rw [mul_div_assoc, mul_div_assoc] at hDiv
  linarith

/-- Helper: given `3 * |AL| ≤ 4 * |BL|` for `AL = rndLevelSet (cyl s) L` and `BL ⊆ AL`, build a
finite injection `f ∈ fsRndCylInjSet M` witnessing `fsRndIsCylInj s (zfNat L) f` into `BL`. -/
private theorem exists_cyl_inj_in_model {n L : ℕ} {s U : ZFSet.{u}}
    (hs : s ∈ rndLevel (zfNat.{u} n)) (hnL : n ≤ L)
    (hUSub : U ⊆ fsRndCylTree s)
    (hBound : 3 * (rndLevelSet (fsRndCylTree s) L).card ≤ 4 * (rndLevelSet U L).card) :
    ∃ f ∈ fsRndCylInjSet M, fsRndIsCylInj s (zfNat.{u} L) f ∧
      ∀ pr ∈ f, ∃ a ∈ ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u},
        ∃ j ∈ zfNat.{u} 4, ∃ y ∈ U, pr = ZFSet.pair a (ZFSet.pair j y) := by
  classical
  let AL := rndLevelSet (fsRndCylTree s) L
  let BL := rndLevelSet U L
  let Dom : Finset (Fin 3 × (Fin L → Bool)) := Finset.univ ×ˢ AL
  let Cod : Finset (Fin 4 × (Fin L → Bool)) := Finset.univ ×ˢ BL
  have hCardLe : Dom.card ≤ Cod.card := by
    simp only [Dom, Cod, Finset.card_product, Finset.card_univ, Fintype.card_fin]
    exact hBound
  let eDom := Dom.equivFin
  let eCod := Cod.equivFin
  let embed : (Fin 3 × (Fin L → Bool)) → (Fin 4 × (Fin L → Bool)) := fun p =>
    if h : p ∈ Dom then
      (eCod.symm ⟨(eDom ⟨p, h⟩).val, lt_of_lt_of_le (eDom ⟨p, h⟩).isLt hCardLe⟩).val
    else (⟨0, by omega⟩, fun _ => false)
  have hEmbedMem : ∀ p ∈ Dom, embed p ∈ Cod := fun p hp => by
    simp only [embed, hp, ↓reduceDIte]; exact (eCod.symm _).property
  have hEmbedInj : ∀ p₁ ∈ Dom, ∀ p₂ ∈ Dom, embed p₁ = embed p₂ → p₁ = p₂ := by
    intro p₁ h1 p₂ h2 hEq
    simp only [embed, h1, h2, ↓reduceDIte] at hEq
    have hEqFin :
        (⟨(eDom ⟨p₁, h1⟩).val, lt_of_lt_of_le (eDom ⟨p₁, h1⟩).isLt hCardLe⟩ : Fin Cod.card) =
        ⟨(eDom ⟨p₂, h2⟩).val, lt_of_lt_of_le (eDom ⟨p₂, h2⟩).isLt hCardLe⟩ :=
      eCod.symm.injective (Subtype.ext hEq)
    have hVal : (eDom ⟨p₁, h1⟩).val = (eDom ⟨p₂, h2⟩).val :=
      congrArg (fun x : Fin Cod.card => x.val) hEqFin
    exact congrArg Subtype.val (eDom.injective (Fin.ext hVal))
  let pairOf : (Fin 3 × (Fin L → Bool)) → ZFSet.{u} := fun p =>
    ZFSet.pair (ZFSet.pair (zfNat.{u} p.1.val) (rndOfFinBool.{u} p.2))
      (ZFSet.pair (zfNat.{u} (embed p).1.val) (rndOfFinBool.{u} (embed p).2))
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let Cont := ZFSet.prod (ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u})
    (ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u})
  have hContM : Cont ∈ M := TransitiveModel.prod_mem
    (TransitiveModel.prod_mem (hTrans hW (zfNat_mem_omega 3)) rndBinSeqs_mem)
    (TransitiveModel.prod_mem (hTrans hW (zfNat_mem_omega 4)) rndBinSeqs_mem)
  have hPairInC : ∀ p ∈ Dom, pairOf p ∈ Cont := fun p _ =>
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_iff.mpr p.1.isLt, rndOfFinBool_mem_binSeqs p.2⟩,
      ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_iff.mpr (embed p).1.isLt, rndOfFinBool_mem_binSeqs (embed p).2⟩⟩
  let f := ZFSet.sep (fun z => ∃ p ∈ Dom, z = pairOf p) Cont
  have hfM : f ∈ fsRndCylInjSet M :=
    finset_image_mem_b3FinSubsetsIn hContM Dom pairOf hPairInC (fun z => by
      simp only [f, ZFSet.mem_sep]
      exact ⟨fun ⟨_, p, hp, h⟩ => ⟨p, hp, h.symm⟩,
        fun ⟨p, hp, h⟩ => ⟨h ▸ hPairInC p hp, p, hp, h.symm⟩⟩)
  refine ⟨f, hfM, ?_, ?_⟩
  · refine ⟨fun pr hpr => ?_, fun i hi x hxB hxD hsx => ?_,
      fun a _ b₁ _ b₂ _ h1 h2 => ?_, fun a₁ _ a₂ _ b _ h1 h2 => ?_⟩
    · obtain ⟨_, p, hpD, rfl⟩ := ZFSet.mem_sep.mp hpr
      have hpAL := (Finset.mem_product.mp hpD).2
      have hEmbBL := (Finset.mem_product.mp (hEmbedMem p hpD)).2
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p.1.isLt, rndOfFinBool_mem_binSeqs p.2⟩,
        _, ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_iff.mpr (embed p).1.isLt, rndOfFinBool_mem_binSeqs (embed p).2⟩, rfl,
        ⟨zfNat p.1.val, zfNat_mem_iff.mpr p.1.isLt, rndOfFinBool p.2, rndOfFinBool_mem_binSeqs p.2,
          rfl, dom_eq_of_isFunc (rndOfFinBool_isFunc p.2),
          cyl_sub_of_mem_ge hs hnL (Finset.mem_filter.mp hpAL).2⟩,
        ⟨zfNat (embed p).1.val, zfNat_mem_iff.mpr (embed p).1.isLt, rndOfFinBool (embed p).2,
          rndOfFinBool_mem_binSeqs (embed p).2, rfl,
          dom_eq_of_isFunc (rndOfFinBool_isFunc (embed p).2),
          cyl_sub_of_mem_ge hs hnL (hUSub (Finset.mem_filter.mp hEmbBL).2)⟩⟩
    · obtain ⟨in_, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 3) hi)
      have hin : in_ < 3 := zfNat_mem_iff.mp hi
      obtain ⟨_, _, hxF⟩ := mem_finSeqs.mp hxB
      rw [← dom_eq_of_isFunc hxF, hxD] at hxF
      obtain ⟨v, rfl⟩ := exists_rndOfFinBool hxF
      have hvAL : v ∈ AL := Finset.mem_filter.mpr
        ⟨Finset.mem_univ v, ZFSet.mem_sep.mpr ⟨hxB, Or.inr hsx⟩⟩
      have hpD : (⟨in_, hin⟩, v) ∈ Dom := Finset.mem_product.mpr ⟨Finset.mem_univ _, hvAL⟩
      exact ⟨_, ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_iff.mpr (embed (⟨in_, hin⟩, v)).1.isLt,
          rndOfFinBool_mem_binSeqs (embed (⟨in_, hin⟩, v)).2⟩,
        ZFSet.mem_sep.mpr ⟨hPairInC _ hpD, (⟨in_, hin⟩, v), hpD, rfl⟩⟩
    · obtain ⟨_, p₁, _, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, p₂, _, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨hA1, hB1⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨hA2, hB2⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨hI, hV⟩ := ZFSet.pair_inj.mp (hA1.symm.trans hA2)
      have hpEq : p₁ = p₂ := Prod.ext (Fin.ext (zfNat_injective hI)) (rndOfFinBool_injective hV)
      rw [hB1, hB2, hpEq]
    · obtain ⟨_, p₁, hp₁, hE1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, p₂, hp₂, hE2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨hA1, hB1⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨hA2, hB2⟩ := ZFSet.pair_inj.mp hE2
      obtain ⟨hJ, hW'⟩ := ZFSet.pair_inj.mp (hB1.symm.trans hB2)
      have hEmbEq : embed p₁ = embed p₂ :=
        Prod.ext (Fin.ext (zfNat_injective hJ)) (rndOfFinBool_injective hW')
      have hpEq := hEmbedInj p₁ hp₁ p₂ hp₂ hEmbEq
      rw [hA1, hA2, hpEq]
  · intro pr hpr
    obtain ⟨_, p, hpD, rfl⟩ := ZFSet.mem_sep.mp hpr
    have hEmbBL := (Finset.mem_product.mp (hEmbedMem p hpD)).2
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr p.1.isLt, rndOfFinBool_mem_binSeqs p.2⟩,
      zfNat (embed p).1.val, zfNat_mem_iff.mpr (embed p).1.isLt,
      rndOfFinBool (embed p).2, (Finset.mem_filter.mp hEmbBL).2, rfl⟩

/-- Helper for `exists_cond_fsRndUnionCovers`: at each level `L ≥ n`, some `u ∈ K` witnesses
a finite cylinder injection `f ∈ fsRndCylInjSet M` into `⋃_{ξ ∈ S} effTree ξ`. -/
private theorem exists_cond_fsRndUnionCovers_at_level (M : CTM.{u})
    {book eBook β s S : ZFSet.{u}} {n L : ℕ}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α))
    (hβ2 : β ∈ aleph2In M.carrier) (hs : s ∈ rndLevel (zfNat.{u} n)) (hnL : n ≤ L)
    (hSSub : S ⊆ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) K)
    (hGe : let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
        ZFSet.mem_insert_of_mem _ hβ2
      let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
      let GSet := genericSet Pβ K
      (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤
        fsRndMeas (fsRndCylTree s ∩
          ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u})) :
    ∃ u ∈ K, ∃ f ∈ fsRndCylInjSet M.carrier,
      fsRndIsCylInj s (zfNat.{u} L) f ∧
      fsRndCylInjInUnion M.carrier β
        (fsIterLe M.carrier book (aleph2In M.carrier)) eBook S u f := by
  classical
  let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let GSet := genericSet Pβ K
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  let U := fsRndCylTree s ∩
    ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u}
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
  have hDomS := mem_rndLevel_dom hs
  have hGe' : (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ fsRndMeas U := hGe
  have hALCard : ((rndLevelSet (fsRndCylTree s) L).card : ℝ) / (2 : ℝ) ^ L = 1 / (2 : ℝ) ^ n := by
    have hGe1 : 1 / (2 : ℝ) ^ n ≤ rndDensity (fsRndCylTree s) L := by
      have hEq := fsRndMeas_fsRndCylTree hs; rw [fsRndMeas_eq_rndMeas] at hEq
      exact hEq ▸ rndMeas_le_density (fsRndCylTree s) L
    have hSubCard : (rndLevelSet (fsRndCylTree s) L).card ≤ 2 ^ (L - n) := by
      let tail : (Fin L → Bool) → (Fin (L - n) → Bool) := fun f j => f ⟨n + j.val, by omega⟩
      have hInj : Set.InjOn tail (rndLevelSet (fsRndCylTree s) L : Set (Fin L → Bool)) := by
        intro f₁ hf₁ f₂ hf₂ hEq
        simp only [Finset.mem_coe, rndLevelSet, Finset.mem_filter, Finset.mem_univ,
          true_and] at hf₁ hf₂
        have h1s := cyl_sub_of_mem_ge hs hnL hf₁; have h2s := cyl_sub_of_mem_ge hs hnL hf₂
        funext i
        by_cases hi : i.val < n
        · obtain ⟨b, hb⟩ := mem_dom.mp (hDomS.symm ▸ zfNat_mem_iff.mpr hi)
          obtain ⟨j₁, hj₁, hfb₁⟩ := (pair_mem_rndOfFinBool_iff f₁ _ _).mp (h1s hb)
          obtain ⟨j₂, hj₂, hfb₂⟩ := (pair_mem_rndOfFinBool_iff f₂ _ _).mp (h2s hb)
          have h1e : i = j₁ := Fin.ext (zfNat_injective hj₁)
          have h2e : i = j₂ := Fin.ext (zfNat_injective hj₂)
          subst h1e; subst h2e; exact rnd_bool_eq_of_zf (hfb₁.symm.trans hfb₂)
        · have hEq' := congrFun hEq ⟨i.val - n, by omega⟩
          simpa [tail, Nat.add_sub_cancel' (not_lt.mp hi)] using hEq'
      have hC := Finset.card_le_card_of_injOn tail (fun _ _ => Finset.mem_univ _) hInj
      simpa [Fintype.card_pi] using hC
    have hPowL : (0 : ℝ) < (2 : ℝ) ^ L := by positivity
    have hMul : ((2 : ℝ) ^ (L - n)) * (2 : ℝ) ^ n = (2 : ℝ) ^ L := by
      rw [← pow_add, Nat.sub_add_cancel hnL]
    have hLe1 : rndDensity (fsRndCylTree s) L ≤ 1 / (2 : ℝ) ^ n := by
      unfold rndDensity
      have hR : ((rndLevelSet (fsRndCylTree s) L).card : ℝ) ≤ (2 : ℝ) ^ (L - n) := by
        exact_mod_cast hSubCard
      rw [div_le_div_iff₀ hPowL (by positivity)]
      have hProdLe := mul_le_mul_of_nonneg_right hR (by positivity : (0 : ℝ) ≤ (2 : ℝ) ^ n)
      linarith
    unfold rndDensity at hGe1 hLe1; linarith
  have hBLGe : (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ ((rndLevelSet U L).card : ℝ) / (2 : ℝ) ^ L := by
    have hD := rndMeas_le_density U L
    rw [← fsRndMeas_eq_rndMeas] at hD; exact hGe'.trans hD
  have hBoundR : (3 : ℝ) * ((rndLevelSet (fsRndCylTree s) L).card : ℝ) ≤
      (4 : ℝ) * ((rndLevelSet U L).card : ℝ) := by
    have hPowL : (0 : ℝ) < (2 : ℝ) ^ L := by positivity
    have h1 : (3 : ℝ) * (((rndLevelSet (fsRndCylTree s) L).card : ℝ) / (2 : ℝ) ^ L) ≤
        (4 : ℝ) * (((rndLevelSet U L).card : ℝ) / (2 : ℝ) ^ L) := by linarith
    rw [← mul_div_assoc, ← mul_div_assoc, div_le_div_iff_of_pos_right hPowL] at h1
    exact h1
  have hBound : 3 * (rndLevelSet (fsRndCylTree s) L).card ≤ 4 * (rndLevelSet U L).card := by
    exact_mod_cast hBoundR
  obtain ⟨f, hfM, hCyl, hfRange⟩ :=
    exists_cyl_inj_in_model (M := M.carrier) hs hnL (fun _ ht => (ZFSet.mem_inter.mp ht).1) hBound
  have hForOne : ∀ v ∈ rndLevelSet U L, ∃ u ∈ K, ∃ ξ ∈ S,
      fsRndEffMem M.carrier β le₂ (apply eBook β) u ξ (rndOfFinBool.{u} v) := by
      intro v hv
      have hvU := (Finset.mem_filter.mp hv).2
      obtain ⟨_, ξ, hξS, hvEff⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hvU).2
      suffices hExK : ∃ r ∈ K,
          fsRndEffMem M.carrier β Pβ.le (apply eBook β) r ξ (rndOfFinBool.{u} v) by
        obtain ⟨r, hrK, hrEff⟩ := hExK
        exact ⟨r, hrK, ξ, hξS, (fsRndEffMem_le2_iff hβSub hβM (hK.subset hrK)).mpr hrEff⟩
      unfold fsRndEffTree at hvEff; split_ifs at hvEff with hCond
      · obtain ⟨_, hPruned, hPosM⟩ := hCond
        have hτMem : apply (apply eBook β) ξ ∈ fsRndTreeNames M.carrier β :=
          apply_mem_codomain ((TransitiveModel.mem_funsIn aleph1In_mem
            (fsRndTreeNames_mem hβM)).mp (heBookSpec β hβ2)).2 (hSSub hξS)
        obtain ⟨r₁, hr₁K, hr₁Good⟩ := exists_cond_forcing_treeGood M hBookM hBookFunc hβ2
          hτMem hK hPruned (fsRndMeas_eq_rndMeas _ ▸ hPosM)
        obtain ⟨_, t, htMem, htG⟩ := mem_fsRndEvalTree.mp hvEff
        have htK : t ∈ K := (mem_genericSet hK.subset).mp htG
        obtain ⟨r, hrK, hrr₁, hrt⟩ := hK.directed hr₁K htK
        refine ⟨r, hrK, fun q hq hqr => ⟨q, hq, Pβ.le_refl q hq, Or.inr (Or.inr
          ⟨fsRndTreeGood_mono (fun _ _ _ h1 h2 => Pβ.le_trans h1 h2) (Pβ.le_trans hqr hrr₁) hr₁Good,
           fun a ha haq => ⟨a, ha, Pβ.le_refl a ha, t, htMem, hK.subset htK,
             Pβ.le_trans (Pβ.le_trans haq hqr) hrt⟩⟩)⟩⟩
      · by_cases h0 : ξ = ∅
        · exact ⟨Pβ.one, hK.one_mem, fun q hq _ => ⟨q, hq, Pβ.le_refl q hq, Or.inl h0⟩⟩
        · have hNotGood : ¬ (rndIsPrunedTree (fsRndEvalTree (apply (apply eBook β) ξ) GSet) ∧
              0 < fsRndMeas (fsRndEvalTree (apply (apply eBook β) ξ) GSet)) :=
            fun ⟨h1, h2⟩ => hCond ⟨h0, h1, h2⟩
          let EBad := ZFSet.sep (fun r =>
              fsRndTreeGood M.carrier β Pβ.le (apply (apply eBook β) ξ) r ∨
              ∀ a ∈ Pβ.P, ZFSet.pair a r ∈ Pβ.le →
                ¬ fsRndTreeGood M.carrier β Pβ.le (apply (apply eBook β) ξ) a) Pβ.P
          have hτMem : apply (apply eBook β) ξ ∈ fsRndTreeNames M.carrier β :=
            apply_mem_codomain ((TransitiveModel.mem_funsIn aleph1In_mem
              (fsRndTreeNames_mem hβM)).mp (heBookSpec β hβ2)).2 (hSSub hξS)
          have hτM : apply (apply eBook β) ξ ∈ M.carrier :=
            hTrans (fsRndTreeNames_mem hβM) hτMem
          have hEBadM : EBad ∈ M.carrier := by
            have hGFix : DefinablePred M.carrier (fun σ =>
                fsRndTreeGoodRaw M.carrier β Pβ.le (apply (apply eBook β) ξ) (σ 0)) :=
              ((((definablePred_fsRndTreeGoodRaw (M := M.carrier)).spec hβM).spec
                Pβ.le_mem).spec hτM).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
            have hALe := definablePred_pair_mem_const Pβ.le_mem
            have hRight := ((DefinablePred.mem_const Pβ.P_mem 0).imp (hALe.imp hGFix.not)).all
            exact TransitiveModel.sep_mem_of_definable ((hGFix.or hRight).of_iff fun r _ => by
              simp only [envCons_zero, envCons_succ]
              have hIff : ∀ x, fsRndTreeGood M.carrier β Pβ.le (apply (apply eBook β) ξ) x ↔
                  fsRndTreeGoodRaw M.carrier β Pβ.le (apply (apply eBook β) ξ) x := fun x =>
                fsRndTreeGood_iff_raw hβ2 hτMem
              refine or_congr (hIff _).symm ⟨fun h a haP har hG =>
                h a (hTrans Pβ.P_mem haP) haP har ((hIff a).mp hG),
                fun h a _ haP har hG => h a haP har ((hIff a).mpr hG)⟩) Pβ.P_mem
          have hEBadDense : Pβ.IsDense EBad := fun q hq => by
            by_cases hEx : ∃ a ∈ Pβ.P, ZFSet.pair a q ∈ Pβ.le ∧
                fsRndTreeGood M.carrier β Pβ.le (apply (apply eBook β) ξ) a
            · obtain ⟨a, ha, haq, hGa⟩ := hEx; exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, Or.inl hGa⟩, haq⟩
            · push Not at hEx; exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hEx⟩, Pβ.le_refl q hq⟩
          obtain ⟨r, hrK, hrE⟩ := hK.meets_dense EBad hEBadM hEBadDense
          rcases (ZFSet.mem_sep.mp hrE).2 with hGr | hNoG
          · exfalso
            have hEv := (fsRndTreeGood_iff_forall_generic M hBookM hBookFunc hβ2 hτMem
              (hK.subset hrK)).mp hGr K hK hrK
            exact hNotGood ⟨hEv.1, fsRndMeas_eq_rndMeas _ ▸ hEv.2⟩
          · exact ⟨r, hrK, fun q hq hqr => ⟨q, hq, Pβ.le_refl q hq, Or.inr (Or.inl fun a ha haq =>
              hNoG a ha (Pβ.le_trans haq hqr))⟩⟩
  have hFold : ∀ T : Finset (Fin L → Bool), T ⊆ rndLevelSet U L →
      ∃ u ∈ K, ∀ v ∈ T, ∃ ξ ∈ S,
        fsRndEffMem M.carrier β le₂ (apply eBook β) u ξ (rndOfFinBool.{u} v) := by
    intro T; induction T using Finset.induction_on with
    | empty => intro _; exact ⟨Pβ.one, hK.one_mem, fun _ h => (Finset.notMem_empty _ h).elim⟩
    | @insert v T hv ih =>
      intro hSub
      obtain ⟨u₁, hu₁K, hu₁All⟩ := ih (fun x hx => hSub (Finset.mem_insert_of_mem hx))
      obtain ⟨u₂, hu₂K, ξ₀, hξ₀S, hEff₀⟩ := hForOne v (hSub (Finset.mem_insert_self v T))
      obtain ⟨u, huK, hu1, hu2⟩ := hK.directed hu₁K hu₂K
      have hu1' := (mem_fsIterLe_iff_aleph2 hβSub hβM (hK.subset huK) (hK.subset hu₁K)).mp hu1
      have hu2' := (mem_fsIterLe_iff_aleph2 hβSub hβM (hK.subset huK) (hK.subset hu₂K)).mp hu2
      have hLeTrans2 : ∀ a b c, a ∈ fsDomain M.carrier β → b ∈ fsDomain M.carrier β →
          c ∈ fsDomain M.carrier β → ZFSet.pair a b ∈ le₂ → ZFSet.pair b c ∈ le₂ →
          ZFSet.pair a c ∈ le₂ := fun a b c ha hb hc hab hbc =>
        (mem_fsIterLe_iff_aleph2 hβSub hβM ha hc).mp (Pβ.le_trans
          ((mem_fsIterLe_iff_aleph2 hβSub hβM ha hb).mpr hab)
          ((mem_fsIterLe_iff_aleph2 hβSub hβM hb hc).mpr hbc))
      refine ⟨u, huK, fun x hx => ?_⟩
      rcases Finset.mem_insert.mp hx with rfl | hxT
      · exact ⟨ξ₀, hξ₀S, fun q hq hqu => hEff₀ q hq
          (hLeTrans2 q u u₂ hq (hK.subset huK) (hK.subset hu₂K) hqu hu2')⟩
      · obtain ⟨ξ, hξS, hEff⟩ := hu₁All x hxT
        exact ⟨ξ, hξS, fun q hq hqu => hEff q hq
          (hLeTrans2 q u u₁ hq (hK.subset huK) (hK.subset hu₁K) hqu hu1')⟩
  obtain ⟨u, huK, huAll⟩ := hFold (rndLevelSet U L) (fun _ h => h)
  exact ⟨u, huK, f, hfM, hCyl, fun pr hpr => by
    obtain ⟨a, ha, j, hj, y, hyU, hEq⟩ := hfRange pr hpr
    obtain ⟨_, _, _, _, hEq1, _, _, _, y', hy'B, hEq2, hy'D, _⟩ := hCyl.1 pr hpr
    obtain ⟨_, hP⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hEq1)
    obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hP.trans hEq2)
    obtain ⟨_, _, hyF⟩ := mem_finSeqs.mp hy'B
    rw [← dom_eq_of_isFunc hyF, hy'D] at hyF
    obtain ⟨v, rfl⟩ := exists_rndOfFinBool hyF
    obtain ⟨ξ, hξS, hEff⟩ := huAll v (Finset.mem_filter.mpr ⟨Finset.mem_univ v, hyU⟩)
    exact ⟨a, ha, j, hj, rndOfFinBool v, hy'B, hEq, ξ, hξS, hEff⟩⟩

/-- **Completeness of `fsRndUnionCovers`**: if
`(3 / 4) * (1 / 2^n) ≤ fsRndMeas (cyl s ∩ ⋃_{ξ ∈ S} effTree ξ)` holds in `M[K]`, then some
`w ∈ K` satisfies `fsRndUnionCovers`. -/
theorem exists_cond_fsRndUnionCovers (M : CTM.{u}) {book eBook β s S : ZFSet.{u}} {n : ℕ}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (heBookM : eBook ∈ M.carrier)
    (heBookSpec : ∀ α ∈ aleph2In M.carrier,
      apply eBook α ∈
        TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (fsRndTreeNames M.carrier α))
    (hβ2 : β ∈ aleph2In M.carrier) (hs : s ∈ rndLevel (zfNat.{u} n))
    (hSM : S ∈ M.carrier) (hSSub : S ⊆ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) K)
    (hGe : let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
        ZFSet.mem_insert_of_mem _ hβ2
      let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
      let GSet := genericSet Pβ K
      (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) ≤
        fsRndMeas (fsRndCylTree s ∩
          ZFSet.sep (fun t => ∃ ξ ∈ S, t ∈ fsRndEffTree (apply eBook β) GSet ξ) rndBinSeqs.{u})) :
    ∃ w ∈ K, fsRndUnionCovers M.carrier β (fsIterLe M.carrier book (aleph2In M.carrier))
      eBook w s S := by
  classical
  let hβIns : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hβ2
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβIns
  let le₂ := fsIterLe M.carrier book (aleph2In M.carrier)
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hβM : β ∈ M.carrier := hTrans aleph2In_mem hβ2
  have hβSub : β ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hβ2
  have hsB := mem_rndLevel_mem_binSeqs hs
  have hsM : s ∈ M.carrier := hTrans rndBinSeqs_mem hsB
  have hDomS := mem_rndLevel_dom hs
  have hle₂M : le₂ ∈ M.carrier := (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
    (ZFSet.mem_insert _ _)).le_mem
  have hExAtL : ∀ L : ℕ, n ≤ L → ∃ u ∈ K, ∃ f ∈ fsRndCylInjSet M.carrier,
      fsRndIsCylInj s (zfNat.{u} L) f ∧ fsRndCylInjInUnion M.carrier β le₂ eBook S u f :=
    fun L hnL => exists_cond_fsRndUnionCovers_at_level M hBookM hBookFunc heBookSpec hβ2 hs hnL
      hSSub hK hGe
  let E := ZFSet.sep (fun w =>
      fsRndUnionCovers M.carrier β le₂ eBook w s S ∨
      ∃ L ∈ ZFSet.omega.{u}, dom s ⊆ L ∧
        ∀ u ∈ Pβ.P, ZFSet.pair u w ∈ le₂ →
          ∀ f ∈ fsRndCylInjSet M.carrier, fsRndIsCylInj s L f →
            ¬ fsRndCylInjInUnion M.carrier β le₂ eBook S u f) Pβ.P
  have hEM : E ∈ M.carrier := by
    have hCovDef : DefinablePred M.carrier (fun σ =>
        fsRndUnionCovers M.carrier β le₂ eBook (σ 0) s S) := by
      have hD := (definablePred_fsRndUnionCovers (M := M.carrier) hle₂M heBookM heBookSpec).spec hβM
      have hD' := ((hD.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hsM).spec hSM
      exact hD'.of_iff fun σ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun h => h hβ2 hSSub, fun h _ _ => h⟩
    have hDomSM : dom s ∈ M.carrier := dom_mem hsM
    have heFuns := (TransitiveModel.mem_funsIn aleph1In_mem (fsRndTreeNames_mem hβM)).mp
      (heBookSpec β hβ2)
    have heβM : apply eBook β ∈ M.carrier := heFuns.1
    have h3M : zfNat.{u} 3 ∈ M.carrier := hTrans hW (zfNat_mem_omega 3)
    have h4M : zfNat.{u} 4 ∈ M.carrier := hTrans hW (zfNat_mem_omega 4)
    have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
    have hD : ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u} ∈ M.carrier := TransitiveModel.prod_mem h3M hB
    have hC : ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u} ∈ M.carrier := TransitiveModel.prod_mem h4M hB
    have hEffFix : DefinablePred M.carrier (fun σ =>
        fsRndEffMemRaw M.carrier β le₂ (apply eBook β) (σ 0) (σ 1) (σ 2)) :=
      ((((definablePred_fsRndEffMemRaw (M := M.carrier)).spec hβM).spec hle₂M).spec heβM)
        |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hExXi : DefinablePred M.carrier (fun σ =>
        ∃ ξ ∈ S, fsRndEffMemRaw M.carrier β le₂ (apply eBook β) (σ 1) ξ (σ 0)) :=
      ((DefinablePred.mem_const hSM 0).and
        (hEffFix.reindex (fun | 0 => 2 | 1 => 0 | _ => 1))).ex.of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact ⟨fun ⟨ξ, _, h1, h2⟩ => ⟨ξ, h1, h2⟩, fun ⟨ξ, h1, h2⟩ => ⟨ξ, hTrans hSM h1, h1, h2⟩⟩
    have hInjU : DefinablePred M.carrier (fun σ =>
        ∀ pr ∈ σ 0, ∃ a ∈ ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u},
          ∃ j ∈ zfNat.{u} 4, ∃ y ∈ rndBinSeqs.{u},
            pr = ZFSet.pair a (ZFSet.pair j y) ∧
            ∃ ξ ∈ S, fsRndEffMemRaw M.carrier β le₂ (apply eBook β) (σ 1) ξ y) := by
      have hIsB := (Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable
      have hIsPr := (Delta0Pred.isPair hTrans hNe 3 0 4).toDefinable
      have hXiSh := hExXi.reindex (fun | 0 => 1 | _ => 6)
      have hExB := ((DefinablePred.mem_const hC 0).and (hIsB.and (hIsPr.and hXiSh))).ex
      have hExY := ((DefinablePred.mem_const hB 0).and hExB).ex
      have hExJ := ((DefinablePred.mem_const h4M 0).and hExY).ex
      have hExA := ((DefinablePred.mem_const hD 0).and hExJ).ex
      have hMemPr := (Delta0Pred.mem hNe 0 1).toDefinable
      exact (hMemPr.imp hExA).all.of_iff fun σ hσM => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        constructor
        · intro h pr hpr
          obtain ⟨a, _, haD, j, _, hj4, y, _, hyB, b, _, _, rfl, hEq, hXi⟩ :=
            h pr (hTrans (hσM 0) hpr) hpr
          exact ⟨a, haD, j, hj4, y, hyB, hEq, hXi⟩
        · intro h pr _ hpr
          obtain ⟨a, haD, j, hj4, y, hyB, hEq, hXi⟩ := h pr hpr
          have hbC : ZFSet.pair j y ∈ ZFSet.prod (zfNat.{u} 4) rndBinSeqs.{u} :=
            ZFSet.pair_mem_prod.mpr ⟨hj4, hyB⟩
          exact ⟨a, hTrans hD haD, haD, j, hTrans h4M hj4, hj4, y, hTrans hB hyB, hyB,
            ZFSet.pair j y, hTrans hC hbC, hbC, rfl, hEq, hXi⟩
    have hCylFL : DefinablePred M.carrier (fun σ => fsRndIsCylInj s (σ 2) (σ 0)) :=
      ((definablePred_fsRndIsCylInj (M := M.carrier)).spec hsM).reindex (fun | 0 => 2 | _ => 0)
        |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hAllF := ((DefinablePred.mem_const fsRndCylInjSet_mem 0).imp (hCylFL.imp hInjU.not)).all
    have hULeW : DefinablePred M.carrier (fun σ => ZFSet.pair (σ 0) (σ 2) ∈ le₂) :=
      (definablePred_pair_mem_const hle₂M).reindex (fun | 0 => 0 | _ => 2)
    have hAllU := ((DefinablePred.mem_const Pβ.P_mem 0).imp (hULeW.imp hAllF)).all
    have hDomLe : DefinablePred M.carrier (fun σ => dom s ⊆ σ 0) :=
      (((Delta0Pred.subset hTrans hNe 0 1).toDefinable).spec hDomSM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hRight := ((DefinablePred.mem_const hW 0).and (hDomLe.and hAllU)).ex
    exact TransitiveModel.sep_mem_of_definable ((hCovDef.or hRight).of_iff fun w _ => by
      simp only [envCons_zero, envCons_succ]
      have hInjIff : ∀ u f,
          (∀ pr ∈ f, ∃ a ∈ ZFSet.prod (zfNat.{u} 3) rndBinSeqs.{u},
            ∃ j ∈ zfNat.{u} 4, ∃ y ∈ rndBinSeqs.{u}, pr = ZFSet.pair a (ZFSet.pair j y) ∧
            ∃ ξ ∈ S, fsRndEffMemRaw M.carrier β le₂ (apply eBook β) u ξ y) ↔
          fsRndCylInjInUnion M.carrier β le₂ eBook S u f := fun u f => by
        simp only [fsRndCylInjInUnion]
        exact forall_congr' fun pr => imp_congr_right fun _ =>
          exists_congr fun a => and_congr_right fun _ =>
          exists_congr fun j => and_congr_right fun _ =>
          exists_congr fun y => and_congr_right fun hy => and_congr_right fun _ =>
          exists_congr fun ξ => and_congr_right fun hξ =>
            (fsRndEffMem_iff_raw hβ2 heFuns.2 (hSSub hξ) hy).symm
      refine or_congr_right ⟨fun ⟨L, _, hLW, hDomL, hAll⟩ =>
          ⟨L, hLW, hDomL, fun u huP huw f hf hCyl hIn =>
            hAll u (hTrans Pβ.P_mem huP) huP huw f (hTrans fsRndCylInjSet_mem hf) hf hCyl
              ((hInjIff u f).mpr hIn)⟩,
        fun ⟨L, hLW, hDomL, hAll⟩ =>
          ⟨L, hTrans hW hLW, hLW, hDomL, fun u _ huP huw f _ hf hCyl hIn =>
            hAll u huP huw f hf hCyl ((hInjIff u f).mp hIn)⟩⟩) Pβ.P_mem
  have hEDense : Pβ.IsDense E := fun q hq => by
    by_cases hC : fsRndUnionCovers M.carrier β le₂ eBook q s S
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inl hC⟩, Pβ.le_refl q hq⟩
    · unfold fsRndUnionCovers at hC; dsimp only at hC; push Not at hC
      obtain ⟨L, hLW, hDomL, w, hwP, hwq2, hNoU⟩ := hC
      refine ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inr ⟨L, hLW, hDomL, fun u hu huw2 f hf hCyl => ?_⟩⟩,
        (mem_fsIterLe_iff_aleph2 hβSub hβM hwP hq).mpr hwq2⟩
      exact hNoU u hu huw2 f hf hCyl
  obtain ⟨w, hwK, hwE⟩ := hK.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp hwE).2 with hCov | ⟨LW, hLW, hDomL, hNoU⟩
  · exact ⟨w, hwK, hCov⟩
  · exfalso
    obtain ⟨L, rfl⟩ := mem_omega_iff.mp hLW
    have hnL : n ≤ L := zfNat_subset_iff.mp (hDomS ▸ hDomL)
    obtain ⟨u₁, hu₁K, f, hf, hCyl, hInj⟩ := hExAtL L hnL
    obtain ⟨u, huK, huw, hu1⟩ := hK.directed hwK hu₁K
    have huw2 := (mem_fsIterLe_iff_aleph2 hβSub hβM (hK.subset huK) (hK.subset hwK)).mp huw
    have hu12 := (mem_fsIterLe_iff_aleph2 hβSub hβM (hK.subset huK) (hK.subset hu₁K)).mp hu1
    refine hNoU u (hK.subset huK) huw2 f hf hCyl (fun pr hpr => ?_)
    obtain ⟨a, ha, j, hj, y, hy, hEq, ξ, hξ, hEff⟩ := hInj pr hpr
    refine ⟨a, ha, j, hj, y, hy, hEq, ξ, hξ, fun q hq hqu => hEff q hq ?_⟩
    exact (mem_fsIterLe_iff_aleph2 hβSub hβM hq (hK.subset hu₁K)).mp (Pβ.le_trans
      ((mem_fsIterLe_iff_aleph2 hβSub hβM hq (hK.subset huK)).mpr hqu) hu1)

end ExhaustMeasure

end TopologyByExample.Forcing
