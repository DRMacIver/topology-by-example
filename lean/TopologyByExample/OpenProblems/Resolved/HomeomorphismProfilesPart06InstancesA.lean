/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Defs
public import Mathlib.Data.ZMod.Basic
import Mathlib.Order.Filter.AtTopBot.Finset
public import TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06Engine

/-!
# `TopologyByExample.OpenProblems.Resolved.HomeomorphismProfilesPart06InstancesA`

Concrete `BiHyperData` instances for `ℤ`, `⨁ ℤ/2`, and `⨁ ℤ/3`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov, and refactored for parallel compilation by Antigravity (Google's AI model)
working under the direction of David R. MacIver.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups

open TopologyByExample.Spaces TopologyByExample.OpenProblems.HomeomorphismProfiles

/-! #### Instance 1: `ℤ` (`Multiplicative ℤ`) -/

/-- Internal helper `zTouch` for `AgyHomeoContactGroups`. -/
@[expose] public def zTouch (a b c : Multiplicative ℤ) : Prop :=
  let x := Multiplicative.toAdd a
  let y := Multiplicative.toAdd b
  let z := Multiplicative.toAdd c
  x ≠ y ∧ x ≠ z ∧ y ≠ z ∧ ∃ k : ℤ, ({x, y, z} : Finset ℤ) = {k, k + 1, k + 3}

private theorem zTouch_pair_iff (x y : ℤ) :
    (∃ z : ℤ, zTouch (Multiplicative.ofAdd x) (Multiplicative.ofAdd y)
      (Multiplicative.ofAdd z)) ↔ (x ≠ y ∧ |y - x| ≤ 3) := by
  simp only [zTouch, toAdd_ofAdd]
  constructor
  · rintro ⟨z, hxy, _, _, k, heq⟩
    have hx : x ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp only [Finset.mem_insert,
        Finset.mem_singleton, true_or]
    have hy : y ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp only [Finset.mem_insert,
        Finset.mem_singleton, true_or, or_true]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx hy
    refine ⟨hxy, abs_le.mpr ?_⟩
    rcases hx with rfl | rfl | rfl <;> rcases hy with rfl | rfl | rfl <;> omega
  · rintro ⟨hxy, hle⟩
    have habs := abs_le.mp hle
    have hcases : y - x = 1 ∨ y - x = 2 ∨ y - x = 3 ∨
        y - x = -1 ∨ y - x = -2 ∨ y - x = -3 := by omega
    rcases hcases with h | h | h | h | h | h
    · refine ⟨x + 3, hxy, by omega, by omega, x, ?_⟩
      have hy : y = x + 1 := by omega
      subst hy; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]
    · refine ⟨x - 1, hxy, by omega, by omega, x - 1, ?_⟩
      have hy : y = x + 2 := by omega
      subst hy; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · refine ⟨x + 1, hxy, by omega, by omega, x, ?_⟩
      have hy : y = x + 3 := by omega
      subst hy; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · refine ⟨y + 3, hxy, by omega, by omega, y, ?_⟩
      have hx : x = y + 1 := by omega
      subst hx; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · refine ⟨y - 1, hxy, by omega, by omega, y - 1, ?_⟩
      have hx : x = y + 2 := by omega
      subst hx; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega
    · refine ⟨y + 1, hxy, by omega, by omega, y, ?_⟩
      have hx : x = y + 3 := by omega
      subst hx; ext w; simp only [Finset.mem_insert, Finset.mem_singleton]; omega

private theorem int_line_iso (g : ℤ ≃ ℤ) (hg0 : g 0 = 0)
    (hg_adj : ∀ x y : ℤ, |g y - g x| = 1 ↔ |y - x| = 1) :
    (∀ n : ℤ, g n = n) ∨ (∀ n : ℤ, g n = -n) := by
  have hbase : ∀ (φ : ℤ ≃ ℤ), φ 0 = 0 → φ 1 = 1 →
      (∀ x y : ℤ, |φ y - φ x| = 1 ↔ |y - x| = 1) → ∀ n : ℤ, φ n = n := by
    intro φ h0 h1 hadj
    have hstep_pos : ∀ n : ℤ, φ n = n → φ (n - 1) = n - 1 → φ (n + 1) = n + 1 := by
      intro n hn hnm1
      have ha : |φ (n + 1) - φ n| = 1 := (hadj n (n + 1)).mpr (by
        rw [add_sub_cancel_left]; decide)
      rw [hn, abs_eq (by omega : (0 : ℤ) ≤ 1)] at ha
      have hne : φ (n + 1) ≠ φ (n - 1) := φ.injective.ne (by omega)
      omega
    have hstep_neg : ∀ n : ℤ, φ n = n → φ (n + 1) = n + 1 → φ (n - 1) = n - 1 := by
      intro n hn hnp1
      have ha : |φ (n - 1) - φ n| = 1 := (hadj n (n - 1)).mpr (by
        rw [sub_sub_cancel_left]; decide)
      rw [hn, abs_eq (by omega : (0 : ℤ) ≤ 1)] at ha
      have hne : φ (n - 1) ≠ φ (n + 1) := φ.injective.ne (by omega)
      omega
    have hpos : ∀ k : ℕ, φ (k : ℤ) = (k : ℤ) ∧ φ ((k + 1 : ℕ) : ℤ) = ((k + 1 : ℕ) : ℤ) := by
      intro k
      induction k with
      | zero => exact ⟨h0, by simpa only [zero_add, Nat.cast_one] using h1⟩
      | succ k ih =>
        refine ⟨ih.2, ?_⟩
        have := hstep_pos ((k + 1 : ℕ) : ℤ) ih.2 (by simpa using ih.1)
        push_cast at this ⊢; exact this
    have hm1 : φ (-1) = -1 := hstep_neg 0 h0 h1
    have hneg : ∀ k : ℕ, φ (-(k : ℤ)) = -(k : ℤ) ∧
        φ (-((k + 1 : ℕ) : ℤ)) = -((k + 1 : ℕ) : ℤ) := by
      intro k
      induction k with
      | zero => exact ⟨by simpa using h0, by simpa using hm1⟩
      | succ k ih =>
        refine ⟨ih.2, ?_⟩
        have := hstep_neg (-((k + 1 : ℕ) : ℤ)) ih.2 (by
          have heq : -((k + 1 : ℕ) : ℤ) + 1 = -(k : ℤ) := by omega
          rw [heq]; exact ih.1)
        have heq : -((k + 1 : ℕ) : ℤ) - 1 = -((k + 2 : ℕ) : ℤ) := by omega
        rwa [heq] at this
    intro n
    cases n with
    | ofNat k => exact (hpos k).1
    | negSucc k =>
      have heq : Int.negSucc k = -((k + 1 : ℕ) : ℤ) := by omega
      rw [heq]; exact (hneg k).2
  have hg1 : g 1 = 1 ∨ g 1 = -1 := by
    have := (hg_adj 0 1).mpr (by decide)
    rw [hg0, sub_zero, abs_eq (by omega : (0 : ℤ) ≤ 1)] at this
    exact this
  rcases hg1 with h1 | h1
  · exact Or.inl (hbase g hg0 h1 hg_adj)
  · right
    let g' : ℤ ≃ ℤ := g.trans (Equiv.neg ℤ)
    have hg' : ∀ n : ℤ, g' n = n := hbase g' (by simp [g', hg0]) (by simp [g', h1])
      fun x y ↦ by
        simp only [g', Equiv.trans_apply, Equiv.neg_apply]
        have habs : |-g y - -g x| = |g y - g x| := by
          rw [sub_neg_eq_add, add_comm, ← sub_eq_add_neg, abs_sub_comm]
        rw [habs]
        exact hg_adj x y
    intro n
    have := hg' n
    change -g n = n at this
    omega

public theorem zTouch_rigid (f : Multiplicative ℤ ≃ Multiplicative ℤ)
    (hf : ∀ a b c, zTouch (f a) (f b) (f c) ↔ zTouch a b c)
    (hf1 : f 1 = 1) : f = Equiv.refl (Multiplicative ℤ) := by
  let g : ℤ ≃ ℤ :=
    { toFun := fun n ↦ Multiplicative.toAdd (f (Multiplicative.ofAdd n))
      invFun := fun n ↦ Multiplicative.toAdd (f.symm (Multiplicative.ofAdd n))
      left_inv := fun n ↦ by simp only [ofAdd_toAdd, Equiv.symm_apply_apply, toAdd_ofAdd]
      right_inv := fun n ↦ by simp only [ofAdd_toAdd, Equiv.apply_symm_apply, toAdd_ofAdd] }
  have hg0 : g 0 = 0 := by simpa [g] using congrArg Multiplicative.toAdd hf1
  have hg_touch : ∀ x y z : ℤ,
      zTouch (Multiplicative.ofAdd (g x)) (Multiplicative.ofAdd (g y))
        (Multiplicative.ofAdd (g z)) ↔
      zTouch (Multiplicative.ofAdd x) (Multiplicative.ofAdd y) (Multiplicative.ofAdd z) :=
    fun x y z ↦ by
      simpa [g] using hf (Multiplicative.ofAdd x) (Multiplicative.ofAdd y)
        (Multiplicative.ofAdd z)
  have hg_pair : ∀ x y : ℤ, (g x ≠ g y ∧ |g y - g x| ≤ 3) ↔ (x ≠ y ∧ |y - x| ≤ 3) := by
    intro x y
    rw [← zTouch_pair_iff, ← zTouch_pair_iff]
    constructor
    · rintro ⟨w, hw⟩
      refine ⟨g.symm w, (hg_touch x y (g.symm w)).mp ?_⟩
      simpa only [Equiv.apply_symm_apply] using hw
    · rintro ⟨z, hz⟩
      exact ⟨g z, (hg_touch x y z).mpr hz⟩
  have hcard : ∀ x y : ℤ, x ≠ y → |y - x| ≤ 3 →
      (((Finset.Icc (x - 3) (x + 3)).filter
        fun w ↦ w ≠ x ∧ w ≠ y ∧ |w - x| ≤ 3 ∧ |w - y| ≤ 3).card = 4 ↔ |y - x| = 1) := by
    intro x y hne hle
    let S (d : ℤ) : Finset ℤ :=
      (Finset.Icc (-3 : ℤ) 3).filter fun u ↦ u ≠ 0 ∧ u ≠ d ∧ |u| ≤ 3 ∧ |u - d| ≤ 3
    have hbij : ((Finset.Icc (x - 3) (x + 3)).filter
        fun w ↦ w ≠ x ∧ w ≠ y ∧ |w - x| ≤ 3 ∧ |w - y| ≤ 3).card = (S (y - x)).card := by
      refine Finset.card_bij (fun w _ ↦ w - x) ?_ ?_ ?_
      · intro w hw
        simp only [Finset.mem_filter, Finset.mem_Icc, S] at hw ⊢
        refine ⟨⟨by omega, by omega⟩, by omega, by omega, hw.2.2.2.1, ?_⟩
        simpa only [sub_sub_sub_cancel_right] using hw.2.2.2.2
      · intro a _ b _ hab; omega
      · intro u hu
        simp only [Finset.mem_filter, Finset.mem_Icc, S] at hu
        refine ⟨u + x, ?_, by omega⟩
        simp only [Finset.mem_filter, Finset.mem_Icc]
        refine ⟨⟨by omega, by omega⟩, by omega, by omega, ?_, ?_⟩
        · simpa only [add_sub_cancel_right] using hu.2.2.2.1
        · have : u + x - y = u - (y - x) := by omega
          rw [this]; exact hu.2.2.2.2
    rw [hbij]
    have habs := abs_le.mp hle
    have hcases : y - x = 1 ∨ y - x = 2 ∨ y - x = 3 ∨
        y - x = -1 ∨ y - x = -2 ∨ y - x = -3 := by omega
    rcases hcases with h | h | h | h | h | h <;> rw [h] <;> decide
  have hg_adj : ∀ x y : ℤ, |g y - g x| = 1 ↔ |y - x| = 1 := by
    have fwd : ∀ (φ : ℤ ≃ ℤ),
        (∀ x y, (φ x ≠ φ y ∧ |φ y - φ x| ≤ 3) ↔ (x ≠ y ∧ |y - x| ≤ 3)) →
        ∀ x y : ℤ, |y - x| = 1 → |φ y - φ x| = 1 := by
      intro φ hφ x y hxy
      have habs := (abs_eq (by omega : (0 : ℤ) ≤ 1)).mp hxy
      have hne : x ≠ y := by omega
      have hle : |y - x| ≤ 3 := by rw [hxy]; decide
      have hφxy := (hφ x y).mpr ⟨hne, hle⟩
      rw [← hcard (φ x) (φ y) hφxy.1 hφxy.2]
      have h4 := (hcard x y hne hle).mpr hxy
      rw [← h4]
      refine Finset.card_bij (fun w _ ↦ φ.symm w) ?_ (fun _ _ _ _ h ↦ φ.symm.injective h) ?_
      · intro w hw
        simp only [Finset.mem_filter, Finset.mem_Icc] at hw ⊢
        have hwx := (hφ x (φ.symm w)).mp
          (by simpa only [Equiv.apply_symm_apply, ne_eq] using ⟨hw.2.1.symm, hw.2.2.2.1⟩)
        have hwy := (hφ y (φ.symm w)).mp
          (by simpa only [Equiv.apply_symm_apply, ne_eq] using ⟨hw.2.2.1.symm, hw.2.2.2.2⟩)
        have hwx_le := abs_le.mp hwx.2
        exact ⟨⟨by omega, by omega⟩, hwx.1.symm, hwy.1.symm, hwx.2, hwy.2⟩
      · intro u hu
        simp only [Finset.mem_filter, Finset.mem_Icc] at hu
        refine ⟨φ u, ?_, φ.symm_apply_apply u⟩
        simp only [Finset.mem_filter, Finset.mem_Icc]
        have hux := (hφ x u).mpr ⟨hu.2.1.symm, hu.2.2.2.1⟩
        have huy := (hφ y u).mpr ⟨hu.2.2.1.symm, hu.2.2.2.2⟩
        have hux_le := abs_le.mp hux.2
        exact ⟨⟨by omega, by omega⟩, hux.1.symm, huy.1.symm, hux.2, huy.2⟩
    intro x y
    refine ⟨fun h ↦ ?_, fwd g hg_pair x y⟩
    have hinv : ∀ a b, (g.symm a ≠ g.symm b ∧ |g.symm b - g.symm a| ≤ 3) ↔
        (a ≠ b ∧ |b - a| ≤ 3) :=
      fun a b ↦ by simpa using (hg_pair (g.symm a) (g.symm b)).symm
    simpa only [Equiv.symm_apply_apply] using fwd g.symm hinv (g x) (g y) h
  rcases int_line_iso g hg0 hg_adj with hid | hneg
  · ext x
    simpa [g] using hid (Multiplicative.toAdd x)
  · exfalso
    have h013 : zTouch (Multiplicative.ofAdd (0 : ℤ)) (Multiplicative.ofAdd 1)
        (Multiplicative.ofAdd 3) := by
      simp only [zTouch, toAdd_ofAdd]
      exact ⟨by omega, by omega, by omega, 0, by decide⟩
    have himg := (hg_touch 0 1 3).mpr h013
    rw [hneg 0, hneg 1, hneg 3] at himg
    simp only [zTouch, toAdd_ofAdd] at himg
    obtain ⟨_, _, _, k, heq⟩ := himg
    have h0 : (0 : ℤ) ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp only [neg_zero,
        Int.reduceNeg, Finset.mem_insert, zero_eq_neg, one_ne_zero, Finset.mem_singleton,
        OfNat.ofNat_ne_zero, or_self, or_false]
    have h1 : (-1 : ℤ) ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp only [neg_zero,
        Int.reduceNeg, Finset.mem_insert, neg_eq_zero, one_ne_zero, Finset.mem_singleton, neg_inj,
        OfNat.one_ne_ofNat, or_false, or_true]
    have h3 : (-3 : ℤ) ∈ ({k, k + 1, k + 3} : Finset ℤ) := heq ▸ by simp only [neg_zero,
        Int.reduceNeg, Finset.mem_insert, neg_eq_zero, OfNat.ofNat_ne_zero, neg_inj,
        OfNat.ofNat_ne_one, Finset.mem_singleton, or_true]
    simp only [Finset.mem_insert, Finset.mem_singleton] at h0 h1 h3
    omega

/-- Internal helper `ZData` for `AgyHomeoContactGroups`. -/
@[expose] public def ZData : BiHyperData where
  G := Multiplicative ℤ
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := Countable.of_equiv ℤ Multiplicative.ofAdd
  instInf := inferInstance
  Touch := zTouch
  touch_ne a b c h := by
    refine ⟨fun heq ↦ h.1 (congrArg Multiplicative.toAdd heq),
      fun heq ↦ h.2.1 (congrArg Multiplicative.toAdd heq),
      fun heq ↦ h.2.2.1 (congrArg Multiplicative.toAdd heq)⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, k, heq⟩ := h
    refine ⟨h1.symm, h3, h2, k, ?_⟩
    rw [← heq]; ext w; simp only [Finset.mem_insert, Finset.mem_singleton, or_left_comm]
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, k, heq⟩ := h
    refine ⟨h2, h1, h3.symm, k, ?_⟩
    rw [← heq]; ext w; simp only [Finset.mem_insert, Finset.mem_singleton, or_comm]
  touch_left g a b c := by
    simp only [zTouch, toAdd_mul, ne_eq, add_right_inj]
    constructor
    · rintro ⟨h1, h2, h3, k, heq⟩
      refine ⟨h1, h2, h3, k - Multiplicative.toAdd g, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (Multiplicative.toAdd g + w)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
    · rintro ⟨h1, h2, h3, k, heq⟩
      refine ⟨h1, h2, h3, Multiplicative.toAdd g + k, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w - Multiplicative.toAdd g)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
  touch_right g a b c := by
    simp only [zTouch, toAdd_mul, ne_eq, add_left_inj]
    constructor
    · rintro ⟨h1, h2, h3, k, heq⟩
      refine ⟨h1, h2, h3, k - Multiplicative.toAdd g, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w + Multiplicative.toAdd g)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
    · rintro ⟨h1, h2, h3, k, heq⟩
      refine ⟨h1, h2, h3, k + Multiplicative.toAdd g, ?_⟩
      ext w
      have hw := Finset.ext_iff.mp heq (w - Multiplicative.toAdd g)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hw ⊢
      omega
  connected P hP a b := by
    have hstep : ∀ n : ℤ, P (Multiplicative.ofAdd n) ↔ P (Multiplicative.ofAdd (n + 1)) := fun n ↦
      hP _ _ ⟨Multiplicative.ofAdd (n + 3), by
        simp only [zTouch, toAdd_ofAdd]
        exact ⟨by omega, by omega, by omega, n, rfl⟩⟩
    have h0 : ∀ n : ℤ, P (Multiplicative.ofAdd n) ↔ P (Multiplicative.ofAdd 0) := by
      intro n
      induction n using Int.induction_on with
      | zero => rfl
      | succ k ih => exact (hstep k).symm.trans ih
      | pred k ih =>
        have := hstep (-↑k - 1)
        have heq : (-↑k - 1 : ℤ) + 1 = -↑k := by omega
        rw [heq] at this
        exact this.trans ih
    exact (h0 (Multiplicative.toAdd a)).trans (h0 (Multiplicative.toAdd b)).symm
  Reserved := ∅
  one_not_mem_reserved := notMem_empty _
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x).natAbs) +
      T.sup (fun x ↦ (Multiplicative.toAdd x).natAbs) + 10
    let w : Multiplicative ℤ := Multiplicative.ofAdd (M : ℤ)
    have hfar : ∀ t ∈ T, ∀ d ∈ D, 4 ≤ Multiplicative.toAdd (t * w) - Multiplicative.toAdd d := by
      intro t ht d hd
      have ht_le : (Multiplicative.toAdd t).natAbs ≤
          T.sup (fun x ↦ (Multiplicative.toAdd x).natAbs) :=
        Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).natAbs) ht
      have hd_le : (Multiplicative.toAdd d).natAbs ≤
          D.sup (fun x ↦ (Multiplicative.toAdd x).natAbs) :=
        Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).natAbs) hd
      simp only [toAdd_mul, toAdd_ofAdd, w]
      omega
    refine ⟨w, fun _ _ ↦ mul_comm _ _, fun t ht hm ↦ by linarith [hfar t ht (t * w) hm],
      fun _ _ h ↦ h, fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ d₂ _ htouch ↦ ?_⟩
    · have hswap : zTouch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, k, heq⟩ := htouch
        exact ⟨h2, h1, h3.symm, k, by rw [← heq]; ext u; simp [or_comm]⟩
      have hpair := (zTouch_pair_iff (Multiplicative.toAdd (t₁ * w)) (Multiplicative.toAdd d)).mp
        ⟨Multiplicative.toAdd (t₂ * w), by simpa using hswap⟩
      have habs := abs_le.mp hpair.2
      have := hfar t₁ ht₁ d hd
      omega
    · have hpair := (zTouch_pair_iff (Multiplicative.toAdd (t * w)) (Multiplicative.toAdd d₁)).mp
        ⟨Multiplicative.toAdd d₂, by simpa only [toAdd_mul, ofAdd_add, ofAdd_toAdd] using htouch⟩
      have habs := abs_le.mp hpair.2
      have := hfar t ht d₁ hd₁
      omega
  KillIdx := Empty
  instCountKill := inferInstance
  Kills i _ := i.elim
  catch_all f hf hf1 hne := (hne (zTouch_rigid f hf hf1)).elim
  kill_step i _ _ := i.elim


/-! #### Instance 2: `⨁ ℤ/2` (`Multiplicative (ℕ →₀ ZMod 2)`) -/

/-- Internal helper `B2` for `AgyHomeoContactGroups`. -/
public abbrev B2 := ℕ →₀ ZMod 2

/-- Internal helper `e2` for `AgyHomeoContactGroups`. -/
@[expose] public def e2 (n : ℕ) : B2 := Finsupp.single n (1 : ZMod 2)

public theorem b2_add_self (x : B2) : x + x = 0 := by
  ext n; simp only [Finsupp.coe_add, Pi.add_apply, Finsupp.coe_zero, Pi.zero_apply]
  generalize x n = a; fin_cases a <;> decide

private theorem zmod2_eq_one {a : ZMod 2} (h : a ≠ 0) : a = 1 := by
  fin_cases a
  · exact (h rfl).elim
  · rfl

private theorem b2_eq_e2_of_card_one {v : B2} (h : v.support.card = 1) : ∃ n, v = e2 n := by
  obtain ⟨n, hn⟩ := Finset.card_eq_one.mp h
  refine ⟨n, ?_⟩
  ext k
  by_cases hkn : k = n
  · subst hkn
    have hmem : k ∈ v.support := by rw [hn]; simp only [Finset.mem_singleton]
    simp only [zmod2_eq_one (Finsupp.mem_support_iff.mp hmem), e2, Finsupp.single_eq_same]
  · have hnot : k ∉ v.support := by rw [hn]; simp only [Finset.mem_singleton, hkn,
      not_false_eq_true]
    simp only [Finsupp.mem_support_iff, not_not] at hnot
    simp only [hnot, e2, ne_eq, Ne.symm hkn, not_false_eq_true, Finsupp.single_eq_of_ne']

/-- Internal helper `b2Edge` for `AgyHomeoContactGroups`. -/
@[expose] public def b2Edge (u v w : B2) : Prop :=
  ∃ (g : B2) (n j : ℕ), j < n + 3 ∧
    ({u, v, w} : Finset B2) = {g, g + e2 n, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)}

/-- Internal helper `b2Touch` for `AgyHomeoContactGroups`. -/
@[expose] public def b2Touch (a b c : Multiplicative B2) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ b2Edge (Multiplicative.toAdd a) (Multiplicative.toAdd b)
    (Multiplicative.toAdd c)

private theorem b2_triple_supp {n j : ℕ} :
    (e2 n).support = {n} ∧
    (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support = {2 * kIdx n j, 2 * kIdx n j + 1} ∧
    (e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
  have hlt := lt_two_mul_kIdx n j
  have h1 : (e2 n).support = {n} := Finsupp.support_single n (by decide)
  have h2 : (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support =
      {2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [Finsupp.mem_support_iff, Finsupp.coe_add, Pi.add_apply, e2, Finsupp.single_apply,
      Finset.mem_insert, Finset.mem_singleton]
    by_cases hm1 : 2 * kIdx n j = m <;> by_cases hm2 : 2 * kIdx n j + 1 = m <;>
      simp_all; omega
  have h3 : (e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [Finsupp.mem_support_iff, Finsupp.coe_add, Pi.add_apply, e2, Finsupp.single_apply,
      Finset.mem_insert, Finset.mem_singleton]
    by_cases hm0 : n = m <;> by_cases hm1 : 2 * kIdx n j = m <;>
      by_cases hm2 : 2 * kIdx n j + 1 = m <;> simp_all <;> omega
  exact ⟨h1, h2, h3⟩

private theorem b2_triple_cards {n j : ℕ} :
    (e2 n).support.card = 1 ∧
    (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support.card = 2 ∧
    (e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)).support.card = 3 := by
  have hlt := lt_two_mul_kIdx n j
  obtain ⟨h1, h2, h3⟩ := @b2_triple_supp n j
  rw [h1, h2, h3]
  refine ⟨by simp only [Finset.card_singleton], ?_, ?_⟩
  · rw [Finset.card_pair (by omega)]
  · rw [Finset.card_insert_of_notMem (by simp; omega), Finset.card_pair (by omega)]

private theorem b2_pair_cases {g u v w : B2} {n j : ℕ}
    (hne : u ≠ v)
    (heq : ({u, v, w} : Finset B2) =
      {g, g + e2 n, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)}) :
    (u + v = e2 n ∧ ({u, v} : Finset B2) = {g, g + e2 n} ∧
      w = g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) ∨
    (u + v = e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) ∧
      ({u, v} : Finset B2) = {g, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)} ∧
      w = g + e2 n) ∨
    (u + v = e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) ∧
      ({u, v} : Finset B2) = {g + e2 n, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)} ∧
      w = g) := by
  set A := g
  set B := g + e2 n
  set C := g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)
  have hlt := lt_two_mul_kIdx n j
  have hAB : A + B = e2 n := by simp only [← add_assoc, b2_add_self, zero_add, A, B]
  have hAC : A + C = e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
    simp only [← add_assoc, b2_add_self, zero_add, A, C]
  have hBC : B + C = e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
    have : (g + e2 n) + (g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) =
        (g + g) + e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by abel
    rw [this, b2_add_self, zero_add]
  have hu : u ∈ ({A, B, C} : Finset B2) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hv : v ∈ ({A, B, C} : Finset B2) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hw : w ∈ ({A, B, C} : Finset B2) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, or_true]
  have hA : A ∈ ({u, v, w} : Finset B2) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hB : B ∈ ({u, v, w} : Finset B2) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hC : C ∈ ({u, v, w} : Finset B2) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, or_true]
  simp only [Finset.mem_insert, Finset.mem_singleton] at hu hv hw hA hB hC
  have hneAB : A ≠ B := fun h ↦ by
    have := congrArg (fun x ↦ A + x) h; rw [b2_add_self, hAB] at this
    have hc := congrArg (fun x : B2 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).1, zero_ne_one] at hc
  have hneAC : A ≠ C := fun h ↦ by
    have := congrArg (fun x ↦ A + x) h; rw [b2_add_self, hAC] at this
    have hc := congrArg (fun x : B2 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).2.1,
        OfNat.zero_ne_ofNat] at hc
  have hneBC : B ≠ C := fun h ↦ by
    have := congrArg (fun x ↦ B + x) h; rw [b2_add_self, hBC] at this
    have hc := congrArg (fun x : B2 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).2.2,
        OfNat.zero_ne_ofNat] at hc
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl
  · exact (hne rfl).elim
  · left; refine ⟨hAB, rfl, ?_⟩
    rcases hC with h | h | h
    · exact (hneAC h.symm).elim
    · exact (hneBC h.symm).elim
    · exact h.symm
  · right; left; refine ⟨hAC, rfl, ?_⟩
    rcases hB with h | h | h
    · exact (hneAB h.symm).elim
    · exact (hneBC h).elim
    · exact h.symm
  · left; refine ⟨by rw [add_comm, hAB], by rw [Finset.pair_comm], ?_⟩
    rcases hC with h | h | h
    · exact (hneBC h.symm).elim
    · exact (hneAC h.symm).elim
    · exact h.symm
  · exact (hne rfl).elim
  · right; right; refine ⟨hBC, rfl, ?_⟩
    rcases hA with h | h | h
    · exact (hneAB h).elim
    · exact (hneAC h).elim
    · exact h.symm
  · right; left; refine ⟨by rw [add_comm, hAC], by rw [Finset.pair_comm], ?_⟩
    rcases hB with h | h | h
    · exact (hneBC h).elim
    · exact (hneAB h.symm).elim
    · exact h.symm
  · right; right; refine ⟨by rw [add_comm, hBC], by rw [Finset.pair_comm], ?_⟩
    rcases hA with h | h | h
    · exact (hneAC h).elim
    · exact (hneAB h).elim
    · exact h.symm
  · exact (hne rfl).elim

private theorem b2_deg_en (n : ℕ) :
    let S : Finset B2 :=
      ((Finset.range (n + 3)).image fun j ↦ e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) ∪
      ((Finset.range (n + 3)).image fun j ↦ e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1))
    (∀ w, w ∈ S ↔ b2Edge 0 (e2 n) w) ∧ S.card = 2 * (n + 3) := by
  intro S
  set S₁ := (Finset.range (n + 3)).image fun j ↦ e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)
  set S₂ := (Finset.range (n + 3)).image fun j ↦ e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)
  have hne : (0 : B2) ≠ e2 n := fun h ↦ by
    have := congrArg (fun x : B2 ↦ x.support.card) h
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n 0).1,
        zero_ne_one] at this
  constructor
  · intro w
    constructor
    · intro hw
      rcases Finset.mem_union.mp hw with h1 | h2
      · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp h1
        exact ⟨0, n, j, Finset.mem_range.mp hj, by simp only [zero_add]⟩
      · obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp h2
        refine ⟨e2 n, n, j, Finset.mem_range.mp hj, ?_⟩
        rw [b2_add_self, Finset.insert_comm]
    · rintro ⟨g, m, j, hj, heq⟩
      rcases b2_pair_cases hne heq with ⟨hsum, hpair, rfl⟩ | ⟨hsum, _, _⟩ | ⟨hsum, _, _⟩
      · rw [zero_add] at hsum
        have hm : n = m := by
          have := congrArg (fun x : B2 ↦ x.support) hsum
          rw [(@b2_triple_supp n 0).1, (@b2_triple_supp m 0).1] at this
          exact Finset.singleton_injective this
        subst hm
        have hg : g = 0 ∨ g = e2 n := by
          have := Finset.ext_iff.mp hpair g
          simp only [Finset.mem_insert, Finset.mem_singleton, true_or, iff_true] at this
          exact this
        rcases hg with rfl | rfl
        · exact Finset.mem_union_left _ (Finset.mem_image.mpr
            ⟨j, Finset.mem_range.mpr hj, by simp only [zero_add]⟩)
        · exact Finset.mem_union_right _ (Finset.mem_image.mpr
            ⟨j, Finset.mem_range.mpr hj, rfl⟩)
      · exfalso
        rw [zero_add] at hsum
        have := congrArg (fun x : B2 ↦ x.support.card) hsum
        rw [(@b2_triple_cards n 0).1, (@b2_triple_cards m j).2.1] at this
        omega
      · exfalso
        rw [zero_add] at hsum
        have := congrArg (fun x : B2 ↦ x.support.card) hsum
        rw [(@b2_triple_cards n 0).1, (@b2_triple_cards m j).2.2] at this
        omega
  · have hdisj : Disjoint S₁ S₂ := by
      rw [Finset.disjoint_left]
      intro x hx1 hx2
      obtain ⟨j₁, _, rfl⟩ := Finset.mem_image.mp hx1
      obtain ⟨j₂, _, h2⟩ := Finset.mem_image.mp hx2
      have := congrArg (fun y : B2 ↦ y.support.card) h2
      rw [(@b2_triple_cards n j₁).2.1, (@b2_triple_cards n j₂).2.2] at this
      omega
    have hcard1 : S₁.card = n + 3 := by
      rw [Finset.card_image_of_injOn, Finset.card_range]
      intro j₁ hj₁ j₂ hj₂ heq
      have hsupp := congrArg (fun y : B2 ↦ y.support) heq
      rw [(@b2_triple_supp n j₁).2.1, (@b2_triple_supp n j₂).2.1] at hsupp
      have hmem : 2 * kIdx n j₁ ∈ ({2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
        hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
            one_ne_zero, or_false]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      have hk : kIdx n j₁ = kIdx n j₂ := by omega
      exact (kIdx_inj (Finset.mem_range.mp hj₁) (Finset.mem_range.mp hj₂) hk).2
    have hcard2 : S₂.card = n + 3 := by
      rw [Finset.card_image_of_injOn, Finset.card_range]
      intro j₁ hj₁ j₂ hj₂ heq
      have hsupp := congrArg (fun y : B2 ↦ y.support) heq
      rw [(@b2_triple_supp n j₁).2.2, (@b2_triple_supp n j₂).2.2] at hsupp
      have hlt₁ := lt_two_mul_kIdx n j₁
      have hlt₂ := lt_two_mul_kIdx n j₂
      have hmem : 2 * kIdx n j₁ ∈ ({n, 2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
        hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
            one_ne_zero, or_false, or_true]
      simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
      have hk : kIdx n j₁ = kIdx n j₂ := by omega
      exact (kIdx_inj (Finset.mem_range.mp hj₁) (Finset.mem_range.mp hj₂) hk).2
    rw [Finset.card_union_of_disjoint hdisj, hcard1, hcard2]
    omega

private theorem b2_deg_other {v : B2} (hv0 : v ≠ 0) (hv1 : v.support.card ≠ 1) :
    ∃ T : Finset B2, (∀ w, b2Edge 0 v w → w ∈ T) ∧ T.card ≤ 2 := by
  by_cases hex : ∃ w, b2Edge 0 v w
  · obtain ⟨w₀, g₀, n₀, j₀, hj₀, heq₀⟩ := hex
    rcases b2_pair_cases hv0.symm heq₀ with ⟨hsum₀, _, _⟩ | ⟨hsum₀, _, _⟩ | ⟨hsum₀, _, _⟩
    · exfalso; rw [zero_add] at hsum₀
      exact hv1 (by rw [hsum₀]; exact (@b2_triple_cards n₀ j₀).1)
    · refine ⟨{e2 n₀, v + e2 n₀}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b2_pair_cases hv0.symm heq with ⟨hsum, _, _⟩ | ⟨hsum, hpair, rfl⟩ | ⟨hsum, _, _⟩
      · exfalso; rw [zero_add] at hsum
        exact hv1 (by rw [hsum]; exact (@b2_triple_cards n j).1)
      · rw [zero_add] at hsum hsum₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b2_triple_supp n j).2.1, ← (@b2_triple_supp n₀ j₀).2.1, ← hsum, hsum₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        have hg : g = 0 ∨ g = v := by
          have := Finset.ext_iff.mp hpair g
          simp only [Finset.mem_insert, Finset.mem_singleton, true_or, iff_true] at this
          exact this
        rcases hg with rfl | rfl <;> simp
      · exfalso; rw [zero_add] at hsum hsum₀
        have := congrArg (fun x : B2 ↦ x.support.card) (hsum₀.symm.trans hsum)
        rw [(@b2_triple_cards n₀ j₀).2.1, (@b2_triple_cards n j).2.2] at this
        omega
    · refine ⟨{e2 n₀, e2 (2 * kIdx n₀ j₀) + e2 (2 * kIdx n₀ j₀ + 1)}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b2_pair_cases hv0.symm heq with ⟨hsum, _, _⟩ | ⟨hsum, _, _⟩ | ⟨hsum, hpair, hw⟩
      · exfalso; rw [zero_add] at hsum
        exact hv1 (by rw [hsum]; exact (@b2_triple_cards n j).1)
      · exfalso; rw [zero_add] at hsum hsum₀
        have := congrArg (fun x : B2 ↦ x.support.card) (hsum₀.symm.trans hsum)
        rw [(@b2_triple_cards n₀ j₀).2.2, (@b2_triple_cards n j).2.1] at this
        omega
      · rw [zero_add] at hsum hsum₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b2_triple_supp n j).2.2, ← (@b2_triple_supp n₀ j₀).2.2, ← hsum, hsum₀]
        have hlt := lt_two_mul_kIdx n j
        have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have hmin1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]
        have hmin2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) :=
          hsupp.symm ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmin1 hmin2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        have hk : kIdx n j = kIdx n j₀ := by omega
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ hk
        have h0mem : (0 : B2) ∈
            ({g + e2 n, g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)} : Finset B2) :=
          hpair ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, true_or]
        simp only [Finset.mem_insert, Finset.mem_singleton] at h0mem
        rcases h0mem with h | h
        · have hg : g = e2 n := by
            have := congrArg (fun x ↦ x + e2 n) h
            simpa only [add_assoc, b2_add_self, add_zero, zero_add] using this.symm
          simp only [hw, hg, Finset.mem_insert, Finset.mem_singleton, true_or]
        · have hg : g = e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
            have := congrArg (fun x ↦ x + (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1))) h
            have hlhs : g + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) +
                (e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) = g := by
              rw [add_assoc g, add_assoc g, b2_add_self, add_zero]
            rw [hlhs, zero_add] at this
            exact this.symm
          simp only [hw, hg, Finset.mem_insert, Finset.mem_singleton, or_true]
  · refine ⟨∅, fun w hw ↦ (hex ⟨w, hw⟩).elim, by simp only [Finset.card_empty, zero_le]⟩

private theorem b2Edge_ne {u v w : B2} (h : b2Edge u v w) : u ≠ v ∧ u ≠ w ∧ v ≠ w := by
  obtain ⟨a, n, j, _, heq⟩ := h
  have hne1 : a ≠ a + e2 n := fun he ↦ by
    have := congrArg (fun z ↦ a + z) he
    rw [b2_add_self, ← add_assoc, b2_add_self, zero_add] at this
    have := congrArg (fun z : B2 ↦ z.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).1,
        zero_ne_one] at this
  have hne2 : a ≠ a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := fun he ↦ by
    have := congrArg (fun z ↦ a + z) he
    have hlhs : a + (a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) =
        e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
      rw [← add_assoc, ← add_assoc, b2_add_self, zero_add]
    rw [b2_add_self, hlhs] at this
    have := congrArg (fun z : B2 ↦ z.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).2.1,
        OfNat.zero_ne_ofNat] at this
  have hne3 : a + e2 n ≠ a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := fun he ↦ by
    have := congrArg (fun z ↦ (a + e2 n) + z) he
    have hlhs : (a + e2 n) + (a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) =
        e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by
      have : (a + e2 n) + (a + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1)) =
          (a + a) + e2 n + e2 (2 * kIdx n j) + e2 (2 * kIdx n j + 1) := by abel
      rw [this, b2_add_self, zero_add]
    rw [b2_add_self, hlhs] at this
    have := congrArg (fun z : B2 ↦ z.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n j).2.2,
        OfNat.zero_ne_ofNat] at this
  have h3 : ({u, v, w} : Finset B2).card = 3 := by
    rw [heq, Finset.card_insert_of_notMem (by simp [hne1, hne2]), Finset.card_pair hne3]
  refine ⟨fun he ↦ ?_, fun he ↦ ?_, fun he ↦ ?_⟩
  · subst he; have : ({u, u, w} : Finset B2).card ≤ 2 := by
      rw [Finset.insert_eq_of_mem (by simp)]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, u} : Finset B2).card ≤ 2 := by
      have he' : ({u, v, u} : Finset B2) = {v, u} := by ext z; simp only [Finset.mem_insert,
          Finset.mem_singleton, or_comm, true_or, Finset.insert_eq_of_mem]
      rw [he']; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, v} : Finset B2).card ≤ 2 := by
      have he' : ({u, v, v} : Finset B2) = {u, v} := by ext z; simp only [Finset.mem_singleton,
          Finset.insert_eq_of_mem, Finset.mem_insert]
      rw [he']; exact Finset.card_le_two
    omega

public theorem b2Touch_rigid (f : Multiplicative B2 ≃ Multiplicative B2)
    (hf : ∀ a b c, b2Touch (f a) (f b) (f c) ↔ b2Touch a b c)
    (hf1 : f 1 = 1) : f = Equiv.refl (Multiplicative B2) := by
  let g : B2 ≃ B2 :=
    { toFun := fun x ↦ Multiplicative.toAdd (f (Multiplicative.ofAdd x))
      invFun := fun x ↦ Multiplicative.toAdd (f.symm (Multiplicative.ofAdd x))
      left_inv := fun x ↦ by simp only [ofAdd_toAdd, Equiv.symm_apply_apply, toAdd_ofAdd]
      right_inv := fun x ↦ by simp only [ofAdd_toAdd, Equiv.apply_symm_apply, toAdd_ofAdd] }
  have hg0 : g 0 = 0 := by simpa [g] using congrArg Multiplicative.toAdd hf1
  have hEdge_trans : ∀ d u v w : B2, b2Edge (d + u) (d + v) (d + w) ↔ b2Edge u v w := by
    intro d u v w
    have hdd : ∀ p : B2, d + (d + p) = p := fun p ↦ by rw [← add_assoc, b2_add_self, zero_add]
    have hinj : ∀ p q : B2, d + p = q ↔ p = d + q := fun p q ↦
      ⟨fun h ↦ by rw [← h, hdd], fun h ↦ by rw [h, hdd]⟩
    constructor <;> rintro ⟨a, n, j, hj, heq⟩ <;> refine ⟨d + a, n, j, hj, ?_⟩ <;>
      (ext x; have hx := Finset.ext_iff.mp heq (d + x)
       simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
       simpa [add_assoc, hinj, hdd] using hx)
  have hg_edge : ∀ u v w : B2, b2Edge (g u) (g v) (g w) ↔ b2Edge u v w := by
    intro u v w
    constructor
    · intro h
      obtain ⟨h1, h2, h3⟩ := b2Edge_ne h
      exact ((hf _ _ _).mp ⟨fun he ↦ h1 (congrArg Multiplicative.toAdd he),
        fun he ↦ h2 (congrArg Multiplicative.toAdd he),
        fun he ↦ h3 (congrArg Multiplicative.toAdd he), h⟩).2.2.2
    · intro h
      obtain ⟨h1, h2, h3⟩ := b2Edge_ne h
      exact ((hf _ _ _).mpr ⟨fun he ↦ h1 (congrArg Multiplicative.toAdd he),
        fun he ↦ h2 (congrArg Multiplicative.toAdd he),
        fun he ↦ h3 (congrArg Multiplicative.toAdd he), h⟩).2.2.2
  have hstep : ∀ x : B2, ∀ n : ℕ, g (x + e2 n) = g x + e2 n := by
    intro x n
    let φ : B2 ≃ B2 := (Equiv.addLeft x).trans (g.trans (Equiv.addLeft (g x)))
    have hφ_edge : ∀ a b c, b2Edge (φ a) (φ b) (φ c) ↔ b2Edge a b c := fun a b c ↦ by
      change b2Edge (g x + g (x + a)) (g x + g (x + b)) (g x + g (x + c)) ↔ b2Edge a b c
      rw [hEdge_trans, hg_edge, hEdge_trans]
    have hφ0 : φ 0 = 0 := by simp only [Equiv.trans_apply, Equiv.coe_addLeft, add_zero,
        b2_add_self, φ]
    set v := φ (e2 n)
    have hv0 : v ≠ 0 := by
      rw [← hφ0]
      exact φ.injective.ne fun h ↦ by
        have := congrArg (fun z : B2 ↦ z.support.card) h
        simp only [(@b2_triple_cards n 0).1, Finsupp.support_zero, Finset.card_empty,
            one_ne_zero] at this
    have hv1 : v.support.card = 1 := by
      by_contra hne1
      obtain ⟨T, hT, hTle⟩ := b2_deg_other hv0 hne1
      obtain ⟨hS, hScard⟩ := b2_deg_en n
      exact not_card_witness_le φ hφ_edge (fun w hw ↦ (hS w).mp hw)
        (fun w hw ↦ hT w (by simpa only [hφ0, v] using hw)) (by omega)
    obtain ⟨m, hm⟩ := b2_eq_e2_of_card_one hv1
    have hcard_eq : 2 * (n + 3) = 2 * (m + 3) := by
      obtain ⟨hSn, hcn⟩ := b2_deg_en n
      obtain ⟨hSm, hcm⟩ := b2_deg_en m
      rw [← hcn, ← hcm]
      exact card_witness_eq φ hφ_edge hSn (fun w ↦ by simpa [hφ0, v, hm] using hSm w)
    have hnm : n = m := by omega
    subst hnm
    have hgx : g x + g (x + e2 n) = e2 n := hm
    have := congrArg (fun z ↦ g x + z) hgx
    simpa only [← add_assoc, b2_add_self, zero_add] using this
  have hgid : ∀ x : B2, g x = x := by
    intro x
    induction x using Finsupp.induction with
    | zero => exact hg0
    | single_add a b f ha hb ih =>
      have hb1 : b = 1 := zmod2_eq_one hb
      subst hb1
      rw [add_comm]
      change g (f + e2 a) = f + e2 a
      rw [hstep f a, ih]
  exact Equiv.ext fun x ↦ by simpa only [Equiv.refl_apply, Equiv.coe_fn_mk, ofAdd_toAdd,
      EmbeddingLike.apply_eq_iff_eq, g] using hgid (Multiplicative.toAdd x)

/-- Internal helper `BoolSumData` for `AgyHomeoContactGroups`. -/
@[expose] public def BoolSumData : BiHyperData where
  G := Multiplicative B2
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := @Countable.of_equiv B2 _ countable_finsupp_nat Multiplicative.ofAdd
  instInf := Infinite.of_injective (fun n ↦ Multiplicative.ofAdd (e2 n)) fun m n h ↦ by
    have := congrArg (fun x ↦ (Multiplicative.toAdd x).support) h
    simp only [toAdd_ofAdd, (@b2_triple_supp m 0).1, (@b2_triple_supp n 0).1] at this
    exact Finset.singleton_injective this
  Touch := b2Touch
  touch_ne _ _ _ h := ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := h
    exact ⟨h1.symm, h3, h2, g, n, j, hj, by rw [← heq]; ext x; simp [or_left_comm]⟩
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := h
    exact ⟨h2, h1, h3.symm, g, n, j, hj, by rw [← heq]; ext x; simp [or_comm]⟩
  touch_left g a b c := by
    simp only [b2Touch, toAdd_mul, ne_eq, mul_right_inj]
    have hdd : ∀ p : B2, Multiplicative.toAdd g + (Multiplicative.toAdd g + p) = p :=
      fun p ↦ by rw [← add_assoc, b2_add_self, zero_add]
    have hinj : ∀ p q : B2, Multiplicative.toAdd g + p = q ↔ p = Multiplicative.toAdd g + q :=
      fun p q ↦ ⟨fun h ↦ by rw [← h, hdd], fun h ↦ by rw [h, hdd]⟩
    constructor
    · rintro ⟨h1, h2, h3, u, n, j, hj, heq⟩
      refine ⟨h1, h2, h3, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      simpa only [add_assoc, hinj, hdd] using hx
    · rintro ⟨h1, h2, h3, u, n, j, hj, heq⟩
      refine ⟨h1, h2, h3, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      simpa only [add_assoc, hinj] using hx
  touch_right g a b c := by
    have h1 : a * g = g * a := mul_comm a g
    have h2 : b * g = g * b := mul_comm b g
    have h3 : c * g = g * c := mul_comm c g
    rw [h1, h2, h3]
    simp only [b2Touch, toAdd_mul, ne_eq, mul_right_inj]
    have hdd : ∀ p : B2, Multiplicative.toAdd g + (Multiplicative.toAdd g + p) = p :=
      fun p ↦ by rw [← add_assoc, b2_add_self, zero_add]
    have hinj : ∀ p q : B2, Multiplicative.toAdd g + p = q ↔ p = Multiplicative.toAdd g + q :=
      fun p q ↦ ⟨fun h ↦ by rw [← h, hdd], fun h ↦ by rw [h, hdd]⟩
    constructor
    · rintro ⟨ha, hb, hc, u, n, j, hj, heq⟩
      refine ⟨ha, hb, hc, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      simpa only [add_assoc, hinj, hdd] using hx
    · rintro ⟨ha, hb, hc, u, n, j, hj, heq⟩
      refine ⟨ha, hb, hc, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      simpa only [add_assoc, hinj] using hx
  connected P hP a b := by
    have hstep : ∀ x : B2, ∀ n : ℕ,
        P (Multiplicative.ofAdd x) ↔ P (Multiplicative.ofAdd (x + e2 n)) := by
      intro x n
      refine hP _ _ ⟨Multiplicative.ofAdd (x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1)), ?_⟩
      have hne1 : x ≠ x + e2 n := fun h ↦ by
        have := congrArg (fun z ↦ x + z) h
        rw [b2_add_self, ← add_assoc, b2_add_self, zero_add] at this
        have := congrArg (fun z : B2 ↦ z.support.card) this
        simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n 0).1,
            zero_ne_one] at this
      have hne2 : x ≠ x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := fun h ↦ by
        have := congrArg (fun z ↦ x + z) h
        have hlhs : x + (x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1)) =
            e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := by
          rw [← add_assoc, ← add_assoc, b2_add_self, zero_add]
        rw [b2_add_self, hlhs] at this
        have := congrArg (fun z : B2 ↦ z.support.card) this
        simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n 0).2.1,
            OfNat.zero_ne_ofNat] at this
      have hne3 : x + e2 n ≠ x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := fun h ↦ by
        have := congrArg (fun z ↦ (x + e2 n) + z) h
        have hlhs : (x + e2 n) + (x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1)) =
            e2 n + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := by
          have : (x + e2 n) + (x + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1)) =
              (x + x) + e2 n + e2 (2 * kIdx n 0) + e2 (2 * kIdx n 0 + 1) := by abel
          rw [this, b2_add_self, zero_add]
        rw [b2_add_self, hlhs] at this
        have := congrArg (fun z : B2 ↦ z.support.card) this
        simp only [Finsupp.support_zero, Finset.card_empty, (@b2_triple_cards n 0).2.2,
            OfNat.zero_ne_ofNat] at this
      exact ⟨fun h ↦ hne1 (congrArg Multiplicative.toAdd h),
        fun h ↦ hne2 (congrArg Multiplicative.toAdd h),
        fun h ↦ hne3 (congrArg Multiplicative.toAdd h),
        x, n, 0, by omega, rfl⟩
    have h0 : ∀ x : B2, P (Multiplicative.ofAdd x) ↔ P (Multiplicative.ofAdd 0) := by
      intro x
      induction x using Finsupp.induction with
      | zero => rfl
      | single_add n b f _ hb ih =>
        have hb1 : b = 1 := zmod2_eq_one hb
        subst hb1
        rw [add_comm]
        exact (hstep f n).symm.trans ih
    exact (h0 (Multiplicative.toAdd a)).trans (h0 (Multiplicative.toAdd b)).symm
  Reserved := ∅
  one_not_mem_reserved := notMem_empty _
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) +
      T.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) + 1
    let w0 : B2 := e2 M + e2 (M + 1) + e2 (M + 2) + e2 (M + 3)
    let w : Multiplicative B2 := Multiplicative.ofAdd w0
    have hcard4 : ∀ t ∈ T, ∀ d ∈ D,
        4 ≤ (Multiplicative.toAdd (t * w) + Multiplicative.toAdd d).support.card := by
      intro t ht d hd
      have ht_lt : ∀ k ∈ (Multiplicative.toAdd t).support, k < M := fun k hk ↦ by
        have h1 : k ≤ (Multiplicative.toAdd t).support.sup id := Finset.le_sup (f := id) hk
        have h2 : (Multiplicative.toAdd t).support.sup id + 1 ≤
            T.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) :=
          Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) ht
        omega
      have hd_lt : ∀ k ∈ (Multiplicative.toAdd d).support, k < M := fun k hk ↦ by
        have h1 : k ≤ (Multiplicative.toAdd d).support.sup id := Finset.le_sup (f := id) hk
        have h2 : (Multiplicative.toAdd d).support.sup id + 1 ≤
            D.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) :=
          Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) hd
        omega
      have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆
          (Multiplicative.toAdd (t * w) + Multiplicative.toAdd d).support := by
        intro k hk
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk
        have htk : Multiplicative.toAdd t k = 0 := by
          by_contra h; exact absurd (ht_lt k (Finsupp.mem_support_iff.mpr h)) (by omega)
        have hdk : Multiplicative.toAdd d k = 0 := by
          by_contra h; exact absurd (hd_lt k (Finsupp.mem_support_iff.mpr h)) (by omega)
        rw [Finsupp.mem_support_iff]
        simp only [toAdd_mul, toAdd_ofAdd, w, w0, Finsupp.coe_add, Pi.add_apply, htk, hdk,
          zero_add, add_zero, e2, Finsupp.single_apply]
        rcases hk with rfl | rfl | rfl | rfl <;> split_ifs <;> first | omega | decide
      have h4 : ({M, M + 1, M + 2, M + 3} : Finset ℕ).card = 4 := by
        rw [Finset.card_insert_of_notMem (by simp),
          Finset.card_insert_of_notMem (by simp), Finset.card_pair (by omega)]
      exact h4 ▸ Finset.card_le_card hsub
    have hdiff_le3 : ∀ a b c : Multiplicative B2, b2Touch a b c →
        (Multiplicative.toAdd a + Multiplicative.toAdd b).support.card ≤ 3 := by
      intro a b c ⟨hab, _, _, g, n, j, _, heq⟩
      have hne : Multiplicative.toAdd a ≠ Multiplicative.toAdd b :=
        fun h ↦ hab (Multiplicative.toAdd.injective h)
      rcases b2_pair_cases hne heq with ⟨hsum, _, _⟩ | ⟨hsum, _, _⟩ | ⟨hsum, _, _⟩
      · rw [hsum, (@b2_triple_cards n j).1]; omega
      · rw [hsum, (@b2_triple_cards n j).2.1]; omega
      · rw [hsum, (@b2_triple_cards n j).2.2]
    refine ⟨w, fun _ _ ↦ mul_comm _ _, fun t ht hm ↦ ?_, fun _ _ h ↦ h,
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_⟩
    · have := hcard4 t ht (t * w) hm
      rw [b2_add_self, Finsupp.support_zero, Finset.card_empty] at this
      omega
    · have hswap : b2Touch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := htouch
        refine ⟨h2, h1, h3.symm, g, n, j, hj, ?_⟩
        rw [← heq]; congr 1; exact Finset.pair_comm _ _
      have := hdiff_le3 _ _ _ hswap
      have := hcard4 t₁ ht₁ d hd
      omega
    · have := hdiff_le3 _ _ _ htouch
      have := hcard4 t ht d₁ hd₁
      omega
  KillIdx := Empty
  instCountKill := inferInstance
  Kills i _ := i.elim
  catch_all f hf hf1 hne := (hne (b2Touch_rigid f hf hf1)).elim
  kill_step i _ _ := i.elim

/-! #### Instance 3: `⨁ ℤ/3` (`Multiplicative (ℕ →₀ ZMod 3)`) -/

/-- Internal helper `B3` for `AgyHomeoContactGroups`. -/
public abbrev B3 := ℕ →₀ ZMod 3

/-- Internal helper `e3` for `AgyHomeoContactGroups`. -/
@[expose] public def e3 (n : ℕ) : B3 := Finsupp.single n (1 : ZMod 3)

private theorem zmod3_cases {a : ZMod 3} (h : a ≠ 0) : a = 1 ∨ a = 2 := by
  fin_cases a
  · exact (h rfl).elim
  · exact Or.inl rfl
  · exact Or.inr rfl

private theorem b3_eq_single_of_card_one {v : B3} (h : v.support.card = 1) :
    ∃ n, v = e3 n ∨ v = -e3 n := by
  obtain ⟨n, hn⟩ := Finset.card_eq_one.mp h
  refine ⟨n, ?_⟩
  have hmem : n ∈ v.support := by rw [hn]; simp only [Finset.mem_singleton]
  rcases zmod3_cases (Finsupp.mem_support_iff.mp hmem) with h1 | h2
  · left; ext k
    by_cases hkn : k = n
    · subst hkn; simp only [h1, e3, Finsupp.single_eq_same]
    · have hnot : k ∉ v.support := by rw [hn]; simp only [Finset.mem_singleton, hkn,
        not_false_eq_true]
      simp only [Finsupp.mem_support_iff, not_not] at hnot
      simp only [hnot, e3, ne_eq, Ne.symm hkn, not_false_eq_true, Finsupp.single_eq_of_ne']
  · right; ext k
    by_cases hkn : k = n
    · subst hkn
      simp only [Finsupp.coe_neg, Pi.neg_apply, e3, Finsupp.single_eq_same, h2]
      decide
    · have hnot : k ∉ v.support := by rw [hn]; simp only [Finset.mem_singleton, hkn,
        not_false_eq_true]
      simp only [Finsupp.mem_support_iff, not_not] at hnot
      simp only [hnot, e3, Finsupp.coe_neg, Pi.neg_apply, ne_eq, Ne.symm hkn, not_false_eq_true,
          Finsupp.single_eq_of_ne', neg_zero]

/-- Internal helper `b3Edge` for `AgyHomeoContactGroups`. -/
@[expose] public def b3Edge (u v w : B3) : Prop :=
  ∃ (g : B3) (n j : ℕ), j < n + 3 ∧
    ({u, v, w} : Finset B3) = {g, g + e3 n, g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)}

/-- Internal helper `b3Touch` for `AgyHomeoContactGroups`. -/
@[expose] public def b3Touch (a b c : Multiplicative B3) : Prop :=
  a ≠ b ∧ a ≠ c ∧ b ≠ c ∧ b3Edge (Multiplicative.toAdd a) (Multiplicative.toAdd b)
    (Multiplicative.toAdd c)

private theorem b3_triple_supp {n j : ℕ} :
    (e3 n).support = {n} ∧
    (-e3 n).support = {n} ∧
    (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)).support = {2 * kIdx n j, 2 * kIdx n j + 1} ∧
    (-(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support = {2 * kIdx n j, 2 * kIdx n j + 1} ∧
    (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} ∧
    (e3 n - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
  have hlt := lt_two_mul_kIdx n j
  have h1 : (e3 n).support = {n} := Finsupp.support_single n (by decide)
  have h1' : (-e3 n).support = {n} := by simp only [Finsupp.support_neg, h1]
  have h2 : (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)).support =
      {2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [Finsupp.mem_support_iff, Finsupp.coe_add, Pi.add_apply, e3, Finsupp.single_apply,
      Finset.mem_insert, Finset.mem_singleton]
    by_cases hm1 : 2 * kIdx n j = m <;> by_cases hm2 : 2 * kIdx n j + 1 = m <;>
      simp_all; omega
  have h2' : (-(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support =
      {2 * kIdx n j, 2 * kIdx n j + 1} := by rw [Finsupp.support_neg, h2]
  have h3 : (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
    ext m
    simp only [Finsupp.mem_support_iff, Finsupp.coe_sub, Finsupp.coe_add, Pi.sub_apply,
      Pi.add_apply, e3, Finsupp.single_apply, Finset.mem_insert, Finset.mem_singleton]
    by_cases hm0 : n = m <;> by_cases hm1 : 2 * kIdx n j = m <;>
      by_cases hm2 : 2 * kIdx n j + 1 = m <;> simp_all <;> omega
  have h3' : (e3 n - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support =
      {n, 2 * kIdx n j, 2 * kIdx n j + 1} := by
    rw [← neg_sub, Finsupp.support_neg, h3]
  exact ⟨h1, h1', h2, h2', h3, h3'⟩

private theorem b3_triple_cards {n j : ℕ} :
    (e3 n).support.card = 1 ∧
    (-e3 n).support.card = 1 ∧
    (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)).support.card = 2 ∧
    (-(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support.card = 2 ∧
    (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n).support.card = 3 ∧
    (e3 n - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))).support.card = 3 := by
  have hlt := lt_two_mul_kIdx n j
  obtain ⟨h1, h1', h2, h2', h3, h3'⟩ := @b3_triple_supp n j
  rw [h1, h1', h2, h2', h3, h3']
  refine ⟨by simp, by simp, Finset.card_pair (by omega), Finset.card_pair (by omega), ?_, ?_⟩
  · rw [Finset.card_insert_of_notMem (by simp; omega), Finset.card_pair (by omega)]
  · rw [Finset.card_insert_of_notMem (by simp; omega), Finset.card_pair (by omega)]

private theorem b3_triple_ne {a : B3} {n j : ℕ} :
    a ≠ a + e3 n ∧
    a ≠ a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧
    a + e3 n ≠ a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
  refine ⟨fun h ↦ ?_, fun h ↦ ?_, fun h ↦ ?_⟩
  · have := congrArg (fun x ↦ x - a) h
    rw [sub_self, add_sub_cancel_left] at this
    have hc := congrArg (fun x : B3 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b3_triple_cards n j).1, zero_ne_one] at hc
  · have := congrArg (fun x ↦ x - a) h
    rw [sub_self, add_assoc, add_sub_cancel_left] at this
    have hc := congrArg (fun x : B3 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b3_triple_cards n j).2.2.1,
        OfNat.zero_ne_ofNat] at hc
  · have := congrArg (fun x ↦ x - (a + e3 n)) h
    have hrhs : a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - (a + e3 n) =
        e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n := by abel
    rw [sub_self, hrhs] at this
    have hc := congrArg (fun x : B3 ↦ x.support.card) this
    simp only [Finsupp.support_zero, Finset.card_empty, (@b3_triple_cards n j).2.2.2.2.1,
        OfNat.zero_ne_ofNat] at hc

private theorem b3_pair_cases {g u v w : B3} {n j : ℕ} (hne : u ≠ v)
    (heq : ({u, v, w} : Finset B3) =
      {g, g + e3 n, g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)}) :
    (v - u = e3 n ∧ u = g ∧ v = g + e3 n ∧
      w = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) ∨
    (v - u = -e3 n ∧ v = g ∧ u = g + e3 n ∧
      w = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) ∨
    (v - u = e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ u = g ∧
      v = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ w = g + e3 n) ∨
    (v - u = -(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) ∧ v = g ∧
      u = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ w = g + e3 n) ∨
    (v - u = e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n ∧ u = g + e3 n ∧
      v = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ w = g) ∨
    (v - u = e3 n - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) ∧ v = g + e3 n ∧
      u = g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) ∧ w = g) := by
  set A := g
  set B := g + e3 n
  set C := g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)
  obtain ⟨hneAB, hneAC, hneBC⟩ := @b3_triple_ne g n j
  have hu : u ∈ ({A, B, C} : Finset B3) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hv : v ∈ ({A, B, C} : Finset B3) := heq ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hA : A ∈ ({u, v, w} : Finset B3) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or]
  have hB : B ∈ ({u, v, w} : Finset B3) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, true_or, or_true]
  have hC : C ∈ ({u, v, w} : Finset B3) := heq.symm ▸ by simp only [Finset.mem_insert,
      Finset.mem_singleton, or_true]
  simp only [Finset.mem_insert, Finset.mem_singleton] at hu hv hA hB hC
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl
  · exact (hne rfl).elim
  · left
    refine ⟨by simp only [add_sub_cancel_left, B], rfl, rfl, ?_⟩
    rcases hC with h | h | h
    · exact (hneAC h.symm).elim
    · exact (hneBC h.symm).elim
    · exact h.symm
  · right; right; left
    refine ⟨by simp only [add_assoc, add_sub_cancel_left, C], rfl, rfl, ?_⟩
    rcases hB with h | h | h
    · exact (hneAB h.symm).elim
    · exact (hneBC h).elim
    · exact h.symm
  · right; left
    refine ⟨by simp only [sub_add_cancel_left, B], rfl, rfl, ?_⟩
    rcases hC with h | h | h
    · exact (hneBC h.symm).elim
    · exact (hneAC h.symm).elim
    · exact h.symm
  · exact (hne rfl).elim
  · right; right; right; right; left
    refine ⟨by dsimp only [B, C]; abel, rfl, rfl, ?_⟩
    rcases hA with h | h | h
    · exact (hneAB h).elim
    · exact (hneAC h).elim
    · exact h.symm
  · right; right; right; left
    refine ⟨by dsimp only [A, C]; abel, rfl, rfl, ?_⟩
    rcases hB with h | h | h
    · exact (hneBC h).elim
    · exact (hneAB h.symm).elim
    · exact h.symm
  · right; right; right; right; right
    refine ⟨by dsimp only [B, C]; abel, rfl, rfl, ?_⟩
    rcases hA with h | h | h
    · exact (hneAC h).elim
    · exact (hneAB h).elim
    · exact h.symm
  · exact (hne rfl).elim

private theorem b3_deg_en (n : ℕ) :
    let S : Finset B3 :=
      (Finset.range (n + 3)).image fun j ↦ e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)
    (∀ w, w ∈ S ↔ b3Edge 0 (e3 n) w) ∧ S.card = n + 3 := by
  intro S
  have hne : (0 : B3) ≠ e3 n := fun h ↦ by
    have := congrArg (fun x : B3 ↦ x.support.card) h
    simp only [Finsupp.support_zero, Finset.card_empty, (@b3_triple_cards n 0).1,
        zero_ne_one] at this
  constructor
  · intro w
    constructor
    · intro hw
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hw
      exact ⟨0, n, j, Finset.mem_range.mp hj, by simp only [zero_add]⟩
    · rintro ⟨g, m, j, hj, heq⟩
      rcases b3_pair_cases hne heq with ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩
      · rw [sub_zero] at hdiff
        have hm : n = m := by
          have := congrArg (fun x : B3 ↦ x.support) hdiff
          rw [(@b3_triple_supp n 0).1, (@b3_triple_supp m 0).1] at this
          exact Finset.singleton_injective this
        subst hm
        rw [← hg, zero_add]
        exact Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hj, rfl⟩
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x n) hdiff
        simp only [e3, Finsupp.coe_neg, Pi.neg_apply, Finsupp.single_apply, ite_true] at this
        split_ifs at this <;> revert this <;> decide
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).1, (@b3_triple_cards m j).2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).1, (@b3_triple_cards m j).2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).1, (@b3_triple_cards m j).2.2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).1, (@b3_triple_cards m j).2.2.2.2.2] at this; omega
  · rw [Finset.card_image_of_injOn, Finset.card_range]
    intro j₁ hj₁ j₂ hj₂ heq
    have hsupp := congrArg (fun y : B3 ↦ y.support) heq
    rw [(@b3_triple_supp n j₁).2.2.1, (@b3_triple_supp n j₂).2.2.1] at hsupp
    have hmem : 2 * kIdx n j₁ ∈ ({2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
      hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add, one_ne_zero,
          or_false]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
    have hk : kIdx n j₁ = kIdx n j₂ := by omega
    exact (kIdx_inj (Finset.mem_range.mp hj₁) (Finset.mem_range.mp hj₂) hk).2

private theorem b3_deg_neg_en (n : ℕ) :
    let S : Finset B3 :=
      (Finset.range (n + 3)).image fun j ↦ -e3 n + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)
    (∀ w, w ∈ S ↔ b3Edge 0 (-e3 n) w) ∧ S.card = n + 3 := by
  intro S
  have hne : (0 : B3) ≠ -e3 n := fun h ↦ by
    have := congrArg (fun x : B3 ↦ x.support.card) h
    rw [Finsupp.support_zero, Finset.card_empty, (@b3_triple_cards n 0).2.1] at this
    omega
  constructor
  · intro w
    constructor
    · intro hw
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hw
      refine ⟨-e3 n, n, j, Finset.mem_range.mp hj, ?_⟩
      rw [neg_add_cancel, Finset.insert_comm]
    · rintro ⟨g, m, j, hj, heq⟩
      rcases b3_pair_cases hne heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, hg, _, rfl⟩ |
        ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x n) hdiff
        simp only [e3, Finsupp.coe_neg, Pi.neg_apply, Finsupp.single_apply, ite_true] at this
        split_ifs at this <;> revert this <;> decide
      · rw [sub_zero] at hdiff
        have hm : n = m := by
          have := congrArg (fun x : B3 ↦ x.support) hdiff
          rw [(@b3_triple_supp n 0).2.1, (@b3_triple_supp m 0).2.1] at this
          exact Finset.singleton_injective this
        subst hm
        rw [← hg]
        exact Finset.mem_image.mpr ⟨j, Finset.mem_range.mpr hj, rfl⟩
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).2.1, (@b3_triple_cards m j).2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).2.1, (@b3_triple_cards m j).2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).2.1, (@b3_triple_cards m j).2.2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff
        have := congrArg (fun x : B3 ↦ x.support.card) hdiff
        rw [(@b3_triple_cards n 0).2.1, (@b3_triple_cards m j).2.2.2.2.2] at this; omega
  · rw [Finset.card_image_of_injOn, Finset.card_range]
    intro j₁ hj₁ j₂ hj₂ heq
    have hsupp := congrArg (fun y : B3 ↦ y.support) heq
    dsimp only at hsupp
    have hrew : ∀ j, (-e3 n + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) =
        e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n := fun j ↦ by abel
    rw [hrew j₁, hrew j₂, (@b3_triple_supp n j₁).2.2.2.2.1,
      (@b3_triple_supp n j₂).2.2.2.2.1] at hsupp
    have hlt₁ := lt_two_mul_kIdx n j₁
    have hlt₂ := lt_two_mul_kIdx n j₂
    have hmem : 2 * kIdx n j₁ ∈ ({n, 2 * kIdx n j₂, 2 * kIdx n j₂ + 1} : Finset ℕ) :=
      hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add, one_ne_zero,
          or_false, or_true]
    simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
    have hk : kIdx n j₁ = kIdx n j₂ := by omega
    exact (kIdx_inj (Finset.mem_range.mp hj₁) (Finset.mem_range.mp hj₂) hk).2

private theorem b3_deg_other {v : B3} (hv0 : v ≠ 0) (hv1 : v.support.card ≠ 1) :
    ∃ T : Finset B3, (∀ w, b3Edge 0 v w → w ∈ T) ∧ T.card ≤ 2 := by
  by_cases hex : ∃ w, b3Edge 0 v w
  · obtain ⟨w₀, g₀, n₀, j₀, hj₀, heq₀⟩ := hex
    rcases b3_pair_cases hv0.symm heq₀ with ⟨hdiff₀, _, _, _⟩ | ⟨hdiff₀, _, _, _⟩ |
      ⟨hdiff₀, _, _, _⟩ | ⟨hdiff₀, _, _, _⟩ | ⟨hdiff₀, _, _, _⟩ | ⟨hdiff₀, _, _, _⟩
    · exfalso; rw [sub_zero] at hdiff₀
      exact hv1 (by rw [hdiff₀]; exact (@b3_triple_cards n₀ j₀).1)
    · exfalso; rw [sub_zero] at hdiff₀
      exact hv1 (by rw [hdiff₀]; exact (@b3_triple_cards n₀ j₀).2.1)
    · refine ⟨{e3 n₀, v + e3 n₀}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b3_pair_cases hv0.symm heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).1)
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).2.1)
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.1, ← hdiff, hdiff₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        simp only [← hg, zero_add, Finset.mem_insert, Finset.mem_singleton, right_eq_add, true_or]
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.1, ← hdiff, hdiff₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        simp only [← hg, Finset.mem_insert, add_eq_right, Finset.mem_singleton, or_true]
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.1, (@b3_triple_cards n j).2.2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.1, (@b3_triple_cards n j).2.2.2.2.2] at this; omega
    · refine ⟨{e3 n₀, v + e3 n₀}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b3_pair_cases hv0.symm heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, hg, _, rfl⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).1)
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).2.1)
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.2.1, ← hdiff, hdiff₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        simp only [← hg, zero_add, Finset.mem_insert, Finset.mem_singleton, right_eq_add, true_or]
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.2.1, ← hdiff, hdiff₀]
        have hmem : 2 * kIdx n j ∈ ({2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
        have hk : kIdx n j = kIdx n₀ j₀ := by omega
        obtain ⟨rfl, rfl⟩ := kIdx_inj hj hj₀ hk
        simp only [← hg, Finset.mem_insert, add_eq_right, Finset.mem_singleton, or_true]
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.1, (@b3_triple_cards n j).2.2.2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.1, (@b3_triple_cards n j).2.2.2.2.2] at this; omega
    · refine ⟨{-e3 n₀, -(e3 (2 * kIdx n₀ j₀) + e3 (2 * kIdx n₀ j₀ + 1))}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b3_pair_cases hv0.symm heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, hu, _, hw⟩ | ⟨hdiff, _, hu, hw⟩
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).1)
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).2.1)
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.2.1, (@b3_triple_cards n j).2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.2.1, (@b3_triple_cards n j).2.2.2.1] at this; omega
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.2.2.1,
            ← hdiff, hdiff₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hg : g = -e3 n := by
          have := congrArg (fun x ↦ x - e3 n) hu.symm
          simpa only [add_sub_cancel_right, zero_sub] using this
        simp only [neg_add_rev, hw, hg, Finset.mem_insert, Finset.mem_singleton, true_or]
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.2.2, ← (@b3_triple_supp n₀ j₀).2.2.2.2.1,
            ← hdiff, hdiff₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hg : g = -(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) := by
          have := congrArg (fun x ↦ x - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))) hu.symm
          have hlhs : g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) -
              (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) = g := by abel
          rw [hlhs, zero_sub] at this
          exact this
        simp only [neg_add_rev, hw, hg, Finset.mem_insert, Finset.mem_singleton, or_true]
    · refine ⟨{-e3 n₀, -(e3 (2 * kIdx n₀ j₀) + e3 (2 * kIdx n₀ j₀ + 1))}, ?_, Finset.card_le_two⟩
      intro w ⟨g, n, j, hj, heq⟩
      rcases b3_pair_cases hv0.symm heq with ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ |
        ⟨hdiff, _, _, _⟩ | ⟨hdiff, _, _, _⟩ | ⟨hdiff, hu, _, hw⟩ | ⟨hdiff, _, hu, hw⟩
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).1)
      · exfalso; rw [sub_zero] at hdiff; exact hv1 (by rw [hdiff]; exact (@b3_triple_cards n j).2.1)
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.2.2, (@b3_triple_cards n j).2.2.1] at this; omega
      · exfalso; rw [sub_zero] at hdiff hdiff₀
        have := congrArg (fun x : B3 ↦ x.support.card) (hdiff₀.symm.trans hdiff)
        rw [(@b3_triple_cards n₀ j₀).2.2.2.2.2, (@b3_triple_cards n j).2.2.2.1] at this; omega
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.2.1, ← (@b3_triple_supp n₀ j₀).2.2.2.2.2,
            ← hdiff, hdiff₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hg : g = -e3 n := by
          have := congrArg (fun x ↦ x - e3 n) hu.symm
          simpa only [add_sub_cancel_right, zero_sub] using this
        simp only [neg_add_rev, hw, hg, Finset.mem_insert, Finset.mem_singleton, true_or]
      · rw [sub_zero] at hdiff hdiff₀
        have hsupp : ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) =
            {n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} := by
          rw [← (@b3_triple_supp n j).2.2.2.2.2, ← (@b3_triple_supp n₀ j₀).2.2.2.2.2,
            ← hdiff, hdiff₀]
        have hlt := lt_two_mul_kIdx n j; have hlt₀ := lt_two_mul_kIdx n₀ j₀
        have h1 : n ∈ ({n₀, 2 * kIdx n₀ j₀, 2 * kIdx n₀ j₀ + 1} : Finset ℕ) := hsupp ▸ by simp
        have h2 : n₀ ∈ ({n, 2 * kIdx n j, 2 * kIdx n j + 1} : Finset ℕ) := hsupp.symm ▸ by simp
        simp only [Finset.mem_insert, Finset.mem_singleton] at h1 h2
        have hn : n = n₀ := by omega
        subst hn
        have hkmem : 2 * kIdx n j ∈ ({n, 2 * kIdx n j₀, 2 * kIdx n j₀ + 1} : Finset ℕ) :=
          hsupp ▸ by simp only [Finset.mem_insert, Finset.mem_singleton, Nat.left_eq_add,
              one_ne_zero, or_false, or_true]
        simp only [Finset.mem_insert, Finset.mem_singleton] at hkmem
        obtain ⟨_, rfl⟩ := kIdx_inj hj hj₀ (by omega)
        have hg : g = -(e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) := by
          have := congrArg (fun x ↦ x - (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1))) hu.symm
          have hlhs : g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) -
              (e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1)) = g := by abel
          rw [hlhs, zero_sub] at this
          exact this
        simp only [neg_add_rev, hw, hg, Finset.mem_insert, Finset.mem_singleton, or_true]
  · refine ⟨∅, fun w hw ↦ (hex ⟨w, hw⟩).elim, by simp only [Finset.card_empty, zero_le]⟩

private theorem b3Edge_ne {u v w : B3} (h : b3Edge u v w) : u ≠ v ∧ u ≠ w ∧ v ≠ w := by
  obtain ⟨a, n, j, _, heq⟩ := h
  obtain ⟨hne1, hne2, hne3⟩ := @b3_triple_ne a n j
  have h3 : ({u, v, w} : Finset B3).card = 3 := by
    rw [heq, Finset.card_insert_of_notMem (by simp [hne1, hne2]), Finset.card_pair hne3]
  refine ⟨fun he ↦ ?_, fun he ↦ ?_, fun he ↦ ?_⟩
  · subst he; have : ({u, u, w} : Finset B3).card ≤ 2 := by
      rw [Finset.insert_eq_of_mem (by simp)]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, u} : Finset B3).card ≤ 2 := by
      have he : ({u, v, u} : Finset B3) = {v, u} := by ext z; simp only [Finset.mem_insert,
          Finset.mem_singleton, or_comm, true_or, Finset.insert_eq_of_mem]
      rw [he]; exact Finset.card_le_two
    omega
  · subst he; have : ({u, v, v} : Finset B3).card ≤ 2 := by
      have he : ({u, v, v} : Finset B3) = {u, v} := by ext z; simp only [Finset.mem_singleton,
          Finset.insert_eq_of_mem, Finset.mem_insert]
      rw [he]; exact Finset.card_le_two
    omega

public theorem b3Touch_rigid (f : Multiplicative B3 ≃ Multiplicative B3)
    (hf : ∀ a b c, b3Touch (f a) (f b) (f c) ↔ b3Touch a b c)
    (hf1 : f 1 = 1) : f = Equiv.refl (Multiplicative B3) := by
  let g : B3 ≃ B3 :=
    { toFun := fun x ↦ Multiplicative.toAdd (f (Multiplicative.ofAdd x))
      invFun := fun x ↦ Multiplicative.toAdd (f.symm (Multiplicative.ofAdd x))
      left_inv := fun x ↦ by simp only [ofAdd_toAdd, Equiv.symm_apply_apply, toAdd_ofAdd]
      right_inv := fun x ↦ by simp only [ofAdd_toAdd, Equiv.apply_symm_apply, toAdd_ofAdd] }
  have hg0 : g 0 = 0 := by simpa [g] using congrArg Multiplicative.toAdd hf1
  have hEdge_trans : ∀ d u v w : B3, b3Edge (d + u) (d + v) (d + w) ↔ b3Edge u v w := by
    intro d u v w
    constructor
    · rintro ⟨a, n, j, hj, heq⟩
      refine ⟨a - d, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (d + x)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      constructor <;> intro h
      · have h' := hx.mp (by rcases h with h | h | h <;> rw [h] <;> simp)
        rcases h' with h' | h' | h'
        · left; exact eq_sub_of_add_eq' h'
        · right; left
          have := congrArg (fun z ↦ z - d) h'
          simpa [add_sub_assoc, sub_add_eq_add_sub] using this
        · right; right
          have : x = a - d + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
            have := congrArg (fun z ↦ z - d) h'
            have hrhs : a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - d =
                a - d + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by abel
            rw [add_sub_cancel_left, hrhs] at this; exact this
          exact this
      · have h' : d + x = a ∨ d + x = a + e3 n ∨
            d + x = a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
          rcases h with rfl | rfl | rfl
          · left; abel
          · right; left; abel
          · right; right; abel
        rcases hx.mpr h' with h'' | h'' | h'' <;> simp [add_left_cancel h'']
    · rintro ⟨a, n, j, hj, heq⟩
      refine ⟨d + a, n, j, hj, ?_⟩
      ext x
      have hx := Finset.ext_iff.mp heq (x - d)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
      constructor <;> intro h
      · have h' : x - d = u ∨ x - d = v ∨ x - d = w := by
          rcases h with rfl | rfl | rfl <;> simp
        rcases hx.mp h' with h'' | h'' | h''
        · left; exact eq_add_of_sub_eq' h''
        · right; left
          have := congrArg (fun z ↦ d + z) h''; simpa only [add_assoc, add_sub_cancel] using this
        · right; right
          have := congrArg (fun z ↦ d + z) h''; simpa only [add_assoc, add_sub_cancel] using this
      · have h' : x - d = a ∨ x - d = a + e3 n ∨
            x - d = a + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
          rcases h with rfl | rfl | rfl
          · left; abel
          · right; left; abel
          · right; right; abel
        rcases hx.mpr h' with h'' | h'' | h''
        · left; exact eq_add_of_sub_eq' h''
        · right; left; exact eq_add_of_sub_eq' h''
        · right; right; exact eq_add_of_sub_eq' h''
  have hg_edge : ∀ u v w : B3, b3Edge (g u) (g v) (g w) ↔ b3Edge u v w := by
    intro u v w
    constructor
    · intro h
      obtain ⟨h1, h2, h3⟩ := b3Edge_ne h
      have ht : b3Touch (f (Multiplicative.ofAdd u)) (f (Multiplicative.ofAdd v))
          (f (Multiplicative.ofAdd w)) :=
        ⟨fun he ↦ h1 (congrArg Multiplicative.toAdd he),
         fun he ↦ h2 (congrArg Multiplicative.toAdd he),
         fun he ↦ h3 (congrArg Multiplicative.toAdd he), h⟩
      exact ((hf _ _ _).mp ht).2.2.2
    · intro h
      obtain ⟨h1, h2, h3⟩ := b3Edge_ne h
      have ht : b3Touch (Multiplicative.ofAdd u) (Multiplicative.ofAdd v)
          (Multiplicative.ofAdd w) :=
        ⟨fun he ↦ h1 (congrArg Multiplicative.toAdd he),
         fun he ↦ h2 (congrArg Multiplicative.toAdd he),
         fun he ↦ h3 (congrArg Multiplicative.toAdd he), h⟩
      exact ((hf _ _ _).mpr ht).2.2.2
  have hstep_pm : ∀ x : B3, ∀ n : ℕ, g (x + e3 n) = g x + e3 n ∨ g (x + e3 n) = g x - e3 n := by
    intro x n
    let φ : B3 ≃ B3 := (Equiv.addLeft x).trans (g.trans (Equiv.addLeft (-g x)))
    have hφ_edge : ∀ a b c, b3Edge (φ a) (φ b) (φ c) ↔ b3Edge a b c := fun a b c ↦ by
      change b3Edge (-g x + g (x + a)) (-g x + g (x + b)) (-g x + g (x + c)) ↔ b3Edge a b c
      rw [hEdge_trans, hg_edge, hEdge_trans]
    have hφ0 : φ 0 = 0 := by simp only [Equiv.trans_apply, Equiv.coe_addLeft, add_zero,
        neg_add_cancel, φ]
    set v := φ (e3 n)
    have hv0 : v ≠ 0 := by
      rw [← hφ0]
      exact φ.injective.ne fun h ↦ by
        have := congrArg (fun z : B3 ↦ z.support.card) h
        simp only [(@b3_triple_cards n 0).1, Finsupp.support_zero, Finset.card_empty,
            one_ne_zero] at this
    have hv1 : v.support.card = 1 := by
      by_contra hne1
      obtain ⟨T, hT, hTle⟩ := b3_deg_other hv0 hne1
      obtain ⟨hS, hScard⟩ := b3_deg_en n
      exact not_card_witness_le φ hφ_edge (fun w hw ↦ (hS w).mp hw)
        (fun w hw ↦ hT w (by simpa only [hφ0, v] using hw)) (by omega)
    obtain ⟨m, hm | hm⟩ := b3_eq_single_of_card_one hv1
    · have hcard_eq : n + 3 = m + 3 := by
        obtain ⟨hSn, hcn⟩ := b3_deg_en n
        obtain ⟨hSm, hcm⟩ := b3_deg_en m
        rw [← hcn, ← hcm]
        exact card_witness_eq φ hφ_edge hSn (fun w ↦ by simpa [hφ0, v, hm] using hSm w)
      have hnm : n = m := by omega
      subst hnm
      left
      have : -g x + g (x + e3 n) = e3 n := hm
      have := congrArg (fun z ↦ g x + z) this
      simpa only [← add_assoc, add_neg_cancel, zero_add] using this
    · have hcard_eq : n + 3 = m + 3 := by
        obtain ⟨hSn, hcn⟩ := b3_deg_en n
        obtain ⟨hSm, hcm⟩ := b3_deg_neg_en m
        rw [← hcn, ← hcm]
        exact card_witness_eq φ hφ_edge hSn (fun w ↦ by simpa [hφ0, v, hm] using hSm w)
      have hnm : n = m := by omega
      subst hnm
      right
      have : -g x + g (x + e3 n) = -e3 n := hm
      have := congrArg (fun z ↦ g x + z) this
      simpa only [sub_eq_add_neg, ← add_assoc, add_neg_cancel, zero_add] using this
  have hstep : ∀ x : B3, ∀ n : ℕ, g (x + e3 n) = g x + e3 n := by
    intro x n
    rcases hstep_pm x n with h | h
    · exact h
    · exfalso
      let k := kIdx n 0
      have hedge : b3Edge x (x + e3 n) (x + e3 (2 * k) + e3 (2 * k + 1)) :=
        ⟨x, n, 0, by omega, rfl⟩
      have himg : b3Edge (g x) (g (x + e3 n)) (g (x + e3 (2 * k) + e3 (2 * k + 1))) :=
        (hg_edge _ _ _).mpr hedge
      have himg0 : b3Edge 0 (g (x + e3 n) - g x)
          (g (x + e3 (2 * k) + e3 (2 * k + 1)) - g x) := by
        have := (hEdge_trans (-g x) (g x) (g (x + e3 n))
          (g (x + e3 (2 * k) + e3 (2 * k + 1)))).mpr himg
        simpa only [sub_eq_add_neg, add_comm, add_neg_cancel] using this
      have hdiff1 : g (x + e3 n) - g x = -e3 n := by rw [h]; abel
      rcases hstep_pm x (2 * k) with h2k | h2k <;>
        rcases hstep_pm (x + e3 (2 * k)) (2 * k + 1) with h2k1 | h2k1
      all_goals
        rw [hdiff1] at himg0
        have hdiff2 : (g (x + e3 (2 * k) + e3 (2 * k + 1)) - g x).support.card = 2 := by
          have hsupp2 : (g (x + e3 (2 * k) + e3 (2 * k + 1)) - g x).support =
              {2 * k, 2 * k + 1} := by
            ext m
            rw [h2k1, h2k]
            simp only [Finsupp.mem_support_iff, Finsupp.coe_sub, Finsupp.coe_add,
              Pi.sub_apply, Pi.add_apply, e3, Finsupp.single_apply,
              Finset.mem_insert, Finset.mem_singleton]
            by_cases hm1 : 2 * k = m <;> by_cases hm2 : 2 * k + 1 = m <;>
              simp_all; omega
          rw [hsupp2, Finset.card_pair (by omega)]
        obtain ⟨hS, _⟩ := b3_deg_neg_en n
        have hmem := (hS _).mpr himg0
        obtain ⟨j, _, hj_eq⟩ := Finset.mem_image.mp hmem
        have h3 : (g (x + e3 (2 * k) + e3 (2 * k + 1)) - g x).support.card = 3 := by
          rw [← hj_eq]
          have : -e3 n + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) =
              e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - e3 n := by abel
          rw [this]
          exact (@b3_triple_cards n j).2.2.2.2.1
        omega
  have hgid : ∀ x : B3, g x = x := by
    intro x
    induction x using Finsupp.induction with
    | zero => exact hg0
    | single_add a b f _ hb ih =>
      rcases zmod3_cases hb with rfl | rfl
      · rw [add_comm]; change g (f + e3 a) = f + e3 a; rw [hstep f a, ih]
      · have h2 : Finsupp.single a (2 : ZMod 3) = e3 a + e3 a := by
          ext m; simp only [Finsupp.coe_add, Pi.add_apply, e3, Finsupp.single_apply]
          split_ifs <;> decide
        rw [h2, add_comm, ← add_assoc, hstep _ a, hstep f a, ih]
  exact Equiv.ext fun x ↦ by simpa only [Equiv.refl_apply, Equiv.coe_fn_mk, ofAdd_toAdd,
      EmbeddingLike.apply_eq_iff_eq, g] using hgid (Multiplicative.toAdd x)

public theorem b3Touch_left (g a b c : Multiplicative B3) :
    b3Touch (g * a) (g * b) (g * c) ↔ b3Touch a b c := by
  simp only [b3Touch, toAdd_mul, ne_eq, mul_right_inj]
  constructor
  · rintro ⟨h1, h2, h3, u, n, j, hj, heq⟩
    refine ⟨h1, h2, h3, u - Multiplicative.toAdd g, n, j, hj, ?_⟩
    ext x
    have hx := Finset.ext_iff.mp heq (Multiplicative.toAdd g + x)
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
    constructor <;> intro h
    · have h' := hx.mp (by rcases h with h | h | h <;> rw [h] <;> simp)
      rcases h' with h' | h' | h'
      · left; exact eq_sub_of_add_eq' h'
      · right; left
        have := congrArg (fun z ↦ z - Multiplicative.toAdd g) h'
        simpa [add_sub_assoc, sub_add_eq_add_sub] using this
      · right; right
        have := congrArg (fun z ↦ z - Multiplicative.toAdd g) h'
        have hrhs : u + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) - Multiplicative.toAdd g =
            u - Multiplicative.toAdd g + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by abel
        rw [add_sub_cancel_left, hrhs] at this; exact this
    · have h' : Multiplicative.toAdd g + x = u ∨ Multiplicative.toAdd g + x = u + e3 n ∨
          Multiplicative.toAdd g + x = u + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
        rcases h with rfl | rfl | rfl
        · left; abel
        · right; left; abel
        · right; right; abel
      rcases hx.mpr h' with h'' | h'' | h'' <;> simp [add_left_cancel h'']
  · rintro ⟨h1, h2, h3, u, n, j, hj, heq⟩
    refine ⟨h1, h2, h3, Multiplicative.toAdd g + u, n, j, hj, ?_⟩
    ext x
    have hx := Finset.ext_iff.mp heq (x - Multiplicative.toAdd g)
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
    constructor <;> intro h
    · have h' : x - Multiplicative.toAdd g = Multiplicative.toAdd a ∨
          x - Multiplicative.toAdd g = Multiplicative.toAdd b ∨
          x - Multiplicative.toAdd g = Multiplicative.toAdd c := by
        rcases h with rfl | rfl | rfl <;> simp
      rcases hx.mp h' with h'' | h'' | h''
      · left; exact eq_add_of_sub_eq' h''
      · right; left; have := congrArg (fun z ↦ Multiplicative.toAdd g + z) h''
        simpa only [add_assoc, add_sub_cancel] using this
      · right; right; have := congrArg (fun z ↦ Multiplicative.toAdd g + z) h''
        simpa only [add_assoc, add_sub_cancel] using this
    · have h' : x - Multiplicative.toAdd g = u ∨ x - Multiplicative.toAdd g = u + e3 n ∨
          x - Multiplicative.toAdd g = u + e3 (2 * kIdx n j) + e3 (2 * kIdx n j + 1) := by
        rcases h with rfl | rfl | rfl
        · left; abel
        · right; left; abel
        · right; right; abel
      rcases hx.mpr h' with h'' | h'' | h''
      · left; exact eq_add_of_sub_eq' h''
      · right; left; exact eq_add_of_sub_eq' h''
      · right; right; exact eq_add_of_sub_eq' h''

/-- Internal helper `Mod3SumData` for `AgyHomeoContactGroups`. -/
@[expose] public def Mod3SumData : BiHyperData where
  G := Multiplicative B3
  instGroup := inferInstance
  instDecEq := inferInstance
  instCount := @Countable.of_equiv B3 _ countable_finsupp_nat Multiplicative.ofAdd
  instInf := Infinite.of_injective (fun n ↦ Multiplicative.ofAdd (e3 n)) fun m n h ↦ by
    have := congrArg (fun x ↦ (Multiplicative.toAdd x).support) h
    simp only [toAdd_ofAdd, (@b3_triple_supp m 0).1, (@b3_triple_supp n 0).1] at this
    exact Finset.singleton_injective this
  Touch := b3Touch
  touch_ne _ _ _ h := ⟨h.1, h.2.1, h.2.2.1⟩
  touch_symm12 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := h
    exact ⟨h1.symm, h3, h2, g, n, j, hj, by rw [← heq]; ext x; simp [or_left_comm]⟩
  touch_symm23 a b c h := by
    obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := h
    exact ⟨h2, h1, h3.symm, g, n, j, hj, by rw [← heq]; ext x; simp [or_comm]⟩
  touch_left := b3Touch_left
  touch_right g a b c := by
    rw [mul_comm a g, mul_comm b g, mul_comm c g]
    exact b3Touch_left g a b c
  connected P hP a b := by
    have hstep : ∀ x : B3, ∀ n : ℕ,
        P (Multiplicative.ofAdd x) ↔ P (Multiplicative.ofAdd (x + e3 n)) := by
      intro x n
      refine hP _ _ ⟨Multiplicative.ofAdd (x + e3 (2 * kIdx n 0) + e3 (2 * kIdx n 0 + 1)), ?_⟩
      obtain ⟨hne1, hne2, hne3⟩ := @b3_triple_ne x n 0
      exact ⟨fun h ↦ hne1 (congrArg Multiplicative.toAdd h),
        fun h ↦ hne2 (congrArg Multiplicative.toAdd h),
        fun h ↦ hne3 (congrArg Multiplicative.toAdd h),
        x, n, 0, by omega, rfl⟩
    have h0 : ∀ x : B3, P (Multiplicative.ofAdd x) ↔ P (Multiplicative.ofAdd 0) := by
      intro x
      induction x using Finsupp.induction with
      | zero => rfl
      | single_add n b f _ hb ih =>
        rcases zmod3_cases hb with rfl | rfl
        · rw [add_comm]; exact (hstep f n).symm.trans ih
        · have h2 : Finsupp.single n (2 : ZMod 3) = e3 n + e3 n := by
            ext m; simp only [Finsupp.coe_add, Pi.add_apply, e3, Finsupp.single_apply]
            split_ifs <;> decide
          rw [h2, add_comm, ← add_assoc]
          exact ((hstep (f + e3 n) n).symm.trans (hstep f n).symm).trans ih
    exact (h0 (Multiplicative.toAdd a)).trans (h0 (Multiplicative.toAdd b)).symm
  Reserved := ∅
  one_not_mem_reserved := notMem_empty _
  avoid_comm D T := by
    let M : ℕ := D.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) +
      T.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) + 1
    let w0 : B3 := e3 M + e3 (M + 1) + e3 (M + 2) + e3 (M + 3)
    let w : Multiplicative B3 := Multiplicative.ofAdd w0
    have hcard4 : ∀ t ∈ T, ∀ d ∈ D,
        4 ≤ (Multiplicative.toAdd d - Multiplicative.toAdd (t * w)).support.card := by
      intro t ht d hd
      have ht_lt : ∀ k ∈ (Multiplicative.toAdd t).support, k < M := fun k hk ↦ by
        have h1 : k ≤ (Multiplicative.toAdd t).support.sup id := Finset.le_sup (f := id) hk
        have h2 : (Multiplicative.toAdd t).support.sup id + 1 ≤
            T.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) :=
          Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) ht
        omega
      have hd_lt : ∀ k ∈ (Multiplicative.toAdd d).support, k < M := fun k hk ↦ by
        have h1 : k ≤ (Multiplicative.toAdd d).support.sup id := Finset.le_sup (f := id) hk
        have h2 : (Multiplicative.toAdd d).support.sup id + 1 ≤
            D.sup (fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) :=
          Finset.le_sup (f := fun x ↦ (Multiplicative.toAdd x).support.sup id + 1) hd
        omega
      have hsub : ({M, M + 1, M + 2, M + 3} : Finset ℕ) ⊆
          (Multiplicative.toAdd d - Multiplicative.toAdd (t * w)).support := by
        intro k hk
        simp only [Finset.mem_insert, Finset.mem_singleton] at hk
        have htk : Multiplicative.toAdd t k = 0 := by
          by_contra h; exact absurd (ht_lt k (Finsupp.mem_support_iff.mpr h)) (by omega)
        have hdk : Multiplicative.toAdd d k = 0 := by
          by_contra h; exact absurd (hd_lt k (Finsupp.mem_support_iff.mpr h)) (by omega)
        rw [Finsupp.mem_support_iff]
        simp only [toAdd_mul, toAdd_ofAdd, w, w0, Finsupp.coe_sub, Finsupp.coe_add, Pi.sub_apply,
          Pi.add_apply, htk, hdk, zero_add, zero_sub, e3, Finsupp.single_apply]
        rcases hk with rfl | rfl | rfl | rfl <;> split_ifs <;> first | omega | decide
      have h4 : ({M, M + 1, M + 2, M + 3} : Finset ℕ).card = 4 := by
        rw [Finset.card_insert_of_notMem (by simp),
          Finset.card_insert_of_notMem (by simp), Finset.card_pair (by omega)]
      exact h4 ▸ Finset.card_le_card hsub
    have hdiff_le3 : ∀ a b c : Multiplicative B3, b3Touch a b c →
        (Multiplicative.toAdd b - Multiplicative.toAdd a).support.card ≤ 3 := by
      intro a b c ⟨hab, _, _, g, n, j, _, heq⟩
      have hne : Multiplicative.toAdd a ≠ Multiplicative.toAdd b :=
        fun h ↦ hab (Multiplicative.toAdd.injective h)
      rcases b3_pair_cases hne heq with ⟨hd, _, _, _⟩ | ⟨hd, _, _, _⟩ | ⟨hd, _, _, _⟩ |
        ⟨hd, _, _, _⟩ | ⟨hd, _, _, _⟩ | ⟨hd, _, _, _⟩
      · rw [hd, (@b3_triple_cards n j).1]; omega
      · rw [hd, (@b3_triple_cards n j).2.1]; omega
      · rw [hd, (@b3_triple_cards n j).2.2.1]; omega
      · rw [hd, (@b3_triple_cards n j).2.2.2.1]; omega
      · rw [hd, (@b3_triple_cards n j).2.2.2.2.1]
      · rw [hd, (@b3_triple_cards n j).2.2.2.2.2]
    refine ⟨w, fun _ _ ↦ mul_comm _ _, fun t ht hm ↦ ?_, fun _ _ h ↦ h,
      fun t₁ ht₁ t₂ _ d hd htouch ↦ ?_, fun t ht d₁ hd₁ _ _ htouch ↦ ?_⟩
    · have := hcard4 t ht (t * w) hm
      rw [sub_self, Finsupp.support_zero, Finset.card_empty] at this
      omega
    · have hswap : b3Touch (t₁ * w) d (t₂ * w) := by
        obtain ⟨h1, h2, h3, g, n, j, hj, heq⟩ := htouch
        refine ⟨h2, h1, h3.symm, g, n, j, hj, ?_⟩
        rw [← heq]; congr 1; exact Finset.pair_comm _ _
      have := hdiff_le3 _ _ _ hswap
      have := hcard4 t₁ ht₁ d hd
      omega
    · have := hdiff_le3 _ _ _ htouch
      have := hcard4 t ht d₁ hd₁
      omega
  KillIdx := Empty
  instCountKill := inferInstance
  Kills i _ := i.elim
  catch_all f hf hf1 hne := (hne (b3Touch_rigid f hf hf1)).elim
  kill_step i _ _ := i.elim


end TopologyByExample.OpenProblems.Solutions.AgyHomeoContactGroups
