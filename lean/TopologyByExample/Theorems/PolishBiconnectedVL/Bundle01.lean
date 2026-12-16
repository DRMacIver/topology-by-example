/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# `TopologyByExample.Theorems.PolishBiconnectedVL.Bundle01`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
section _Consolidated_001

/-!
# Section 1a: The dyadic odometer suspension `K` and Lemma 1

Formalises the Cantor space `Cantor = ℕ → Bool` with the 2-adic odometer `T = addOne`, the
suspension `K = (Cantor × [0, 1]) / ((x, 1) ~ (Tx, 0))`, its Polish / compact metrizable
structure, its open chart `Cantor × (0, 1) ↪ K`, its leaves, and Lemma 1
(`dense_of_isPreconnected_two_leaves`): every connected subset of `K` meeting two distinct leaves
is dense in `K`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishBiconnectedVL

/-! ### Cantor space and the 2-adic odometer -/

/-- The Cantor space `2^ℕ` with the product topology. -/
abbrev Cantor := ℕ → Bool

/-- The residue of `x : Cantor` modulo `2^n`, least significant digit first. -/
def res (n : ℕ) (x : Cantor) : ℕ :=
  ∑ k ∈ Finset.range n, if x k then 2 ^ k else 0

theorem res_zero (x : Cantor) : res 0 x = 0 := by simp [res]

theorem res_succ (n : ℕ) (x : Cantor) :
    res (n + 1) x = res n x + if x n then 2 ^ n else 0 := by
  simp [res, Finset.sum_range_succ]

theorem res_lt (n : ℕ) (x : Cantor) : res n x < 2 ^ n := by
  induction n with
  | zero => simp [res]
  | succ n ih =>
    rw [res_succ, pow_succ]
    cases x n <;> simp <;> omega

theorem res_eq_pred_iff (n : ℕ) (x : Cantor) :
    res n x = 2 ^ n - 1 ↔ ∀ i < n, x i = true := by
  induction n with
  | zero => simp [res]
  | succ n ih =>
    have hlt := res_lt n x
    have hpow : 0 < 2 ^ n := by positivity
    rw [res_succ, pow_succ]
    constructor
    · intro h
      have hxn : x n = true := by
        by_contra hne
        have hxf : x n = false := Bool.eq_false_iff.mpr hne
        rw [hxf] at h; simp at h; omega
      rw [hxn] at h; simp at h
      have hres : res n x = 2 ^ n - 1 := by omega
      intro i hi
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt' | rfl
      · exact (ih.mp hres) i hlt'
      · exact hxn
    · intro hall
      have hxn : x n = true := hall n (Nat.lt_succ_self n)
      have hres : res n x = 2 ^ n - 1 := ih.mpr fun i hi ↦ hall i (Nat.lt_succ_of_lt hi)
      rw [hxn, hres]; simp; omega

theorem eq_of_res_eq {x y : Cantor} (h : ∀ n, res n x = res n y) : x = y := by
  funext n
  have h1 := h n
  have h2 := h (n + 1)
  rw [res_succ, res_succ, h1] at h2
  have hpow : (2 ^ n : ℕ) ≠ 0 := by positivity
  cases hx : x n <;> cases hy : y n <;> simp [hx, hy] at h2 ⊢

theorem continuous_res (n : ℕ) : Continuous (res n) := by
  induction n with
  | zero =>
    have : res 0 = fun _ ↦ 0 := funext res_zero
    rw [this]; exact continuous_const
  | succ n ih =>
    have hfun : res (n + 1) = fun x ↦ res n x + if x n then 2 ^ n else 0 :=
      funext (res_succ n)
    rw [hfun]
    have hterm : Continuous (fun x : Cantor ↦ if x n then (2 ^ n : ℕ) else 0) :=
      (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (2 ^ n : ℕ) else 0)).comp
        (continuous_apply n)
    exact (continuous_of_discreteTopology (f := fun p : ℕ × ℕ ↦ p.1 + p.2)).comp
      (ih.prodMk hterm)

/-- The 2-adic odometer `T(x) = x + 1` on `Cantor`. -/
def addOne (x : Cantor) (k : ℕ) : Bool :=
  if ∀ i < k, x i = true then !x k else x k

/-- The inverse odometer `T⁻¹(x) = x - 1` on `Cantor`. -/
def subOne (x : Cantor) (k : ℕ) : Bool :=
  if ∀ i < k, x i = false then !x k else x k

theorem subOne_addOne (x : Cantor) : subOne (addOne x) = x := by
  funext k
  unfold subOne addOne
  by_cases h : ∀ i < k, x i = true
  · have hfalse : ∀ i < k, (if ∀ j < i, x j = true then !x i else x i) = false := fun i hi ↦ by
      have hi' : ∀ j < i, x j = true := fun j hj ↦ h j (hj.trans hi)
      split_ifs; simp [h i hi]
    split_ifs; simp
  · have hex : ∃ i, i < k ∧ x i ≠ true := by
      by_contra hall
      exact h fun i hi ↦ by_contra fun hne ↦ hall ⟨i, hi, hne⟩
    have hnot : ¬∀ i < k, (if ∀ j < i, x j = true then !x i else x i) = false := by
      classical
      let m₀ := Nat.find hex
      have hm₀ : m₀ < k ∧ x m₀ ≠ true := Nat.find_spec hex
      have hprev : ∀ j < m₀, x j = true := fun j hj ↦ by
        by_contra hjne
        exact Nat.find_min hex hj ⟨hj.trans hm₀.1, hjne⟩
      intro hall
      have hval := hall m₀ hm₀.1
      have hxf : x m₀ = false := Bool.eq_false_iff.mpr hm₀.2
      split_ifs at hval
      simp [hxf] at hval
    split_ifs; rfl

theorem addOne_subOne (x : Cantor) : addOne (subOne x) = x := by
  funext k
  unfold addOne subOne
  by_cases h : ∀ i < k, x i = false
  · have htrue : ∀ i < k, (if ∀ j < i, x j = false then !x i else x i) = true := fun i hi ↦ by
      have hi' : ∀ j < i, x j = false := fun j hj ↦ h j (hj.trans hi)
      split_ifs; simp [h i hi]
    split_ifs; simp
  · have hex : ∃ i, i < k ∧ x i ≠ false := by
      by_contra hall
      exact h fun i hi ↦ by_contra fun hne ↦ hall ⟨i, hi, hne⟩
    have hnot : ¬∀ i < k, (if ∀ j < i, x j = false then !x i else x i) = true := by
      classical
      let m₀ := Nat.find hex
      have hm₀ : m₀ < k ∧ x m₀ ≠ false := Nat.find_spec hex
      have hprev : ∀ j < m₀, x j = false := fun j hj ↦ by
        by_contra hjne
        exact Nat.find_min hex hj ⟨hj.trans hm₀.1, hjne⟩
      intro hall
      have hval := hall m₀ hm₀.1
      have hxt : x m₀ = true := by
        cases hx : x m₀ with | true => rfl | false => exact False.elim (hm₀.2 hx)
      split_ifs at hval
      simp [hxt] at hval
    split_ifs; rfl

theorem continuous_addOne : Continuous addOne := by
  refine continuous_pi fun k ↦ ?_
  let f : (Fin (k + 1) → Bool) → Bool := fun v ↦
    if ∀ i : Fin k, v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ = true then !v ⟨k, Nat.lt_succ_self k⟩
    else v ⟨k, Nat.lt_succ_self k⟩
  have hfac : (fun x : Cantor ↦ addOne x k) = f ∘ fun x (i : Fin (k + 1)) ↦ x i.val := by
    funext x
    simp only [Function.comp_apply, f, addOne]
    have hiff : (∀ i : Fin k, x i.val = true) ↔ (∀ i < k, x i = true) :=
      ⟨fun h i hi ↦ h ⟨i, hi⟩, fun h i ↦ h i.val i.isLt⟩
    split_ifs with h1 h2 h2
    · rfl
    · exact False.elim (h2 (hiff.mpr h1))
    · exact False.elim (h1 (hiff.mp h2))
    · rfl
  rw [hfac]
  exact continuous_of_discreteTopology.comp (continuous_pi fun i ↦ continuous_apply i.val)

theorem continuous_subOne : Continuous subOne := by
  refine continuous_pi fun k ↦ ?_
  let f : (Fin (k + 1) → Bool) → Bool := fun v ↦
    if ∀ i : Fin k, v ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩ = false then !v ⟨k, Nat.lt_succ_self k⟩
    else v ⟨k, Nat.lt_succ_self k⟩
  have hfac : (fun x : Cantor ↦ subOne x k) = f ∘ fun x (i : Fin (k + 1)) ↦ x i.val := by
    funext x
    simp only [Function.comp_apply, f, subOne]
    have hiff : (∀ i : Fin k, x i.val = false) ↔ (∀ i < k, x i = false) :=
      ⟨fun h i hi ↦ h ⟨i, hi⟩, fun h i ↦ h i.val i.isLt⟩
    split_ifs with h1 h2 h2
    · rfl
    · exact False.elim (h2 (hiff.mpr h1))
    · exact False.elim (h1 (hiff.mp h2))
    · rfl
  rw [hfac]
  exact continuous_of_discreteTopology.comp (continuous_pi fun i ↦ continuous_apply i.val)

/-- The 2-adic odometer as a homeomorphism `Cantor ≃ₜ Cantor`. -/
def odometer : Cantor ≃ₜ Cantor where
  toFun := addOne
  invFun := subOne
  left_inv := subOne_addOne
  right_inv := addOne_subOne
  continuous_toFun := continuous_addOne
  continuous_invFun := continuous_subOne

/-- Nonnegative powers `T^n` of the odometer. -/
def odometerPowNat : ℕ → (Cantor ≃ₜ Cantor)
  | 0 => Homeomorph.refl Cantor
  | n + 1 => (odometerPowNat n).trans odometer

/-- Integer powers `T^j` of the odometer. -/
def odometerPow : ℤ → (Cantor ≃ₜ Cantor)
  | Int.ofNat n => odometerPowNat n
  | Int.negSucc n => (odometerPowNat (n + 1)).symm

@[simp] theorem odometerPow_zero (x : Cantor) : odometerPow 0 x = x := rfl

private theorem odometerPowNat_succ (n : ℕ) (x : Cantor) :
    odometerPowNat (n + 1) x = addOne (odometerPowNat n x) := rfl

private theorem odometerPowNat_symm_succ (n : ℕ) (x : Cantor) :
    (odometerPowNat (n + 1)).symm x = (odometerPowNat n).symm (subOne x) := rfl

private theorem addOne_odometerPowNat_symm (n : ℕ) (x : Cantor) :
    addOne ((odometerPowNat (n + 1)).symm x) = (odometerPowNat n).symm x := by
  induction n generalizing x with
  | zero => exact addOne_subOne x
  | succ n ih =>
    rw [odometerPowNat_symm_succ, ih]
    rfl

theorem odometerPow_add_one (j : ℤ) (x : Cantor) :
    odometerPow (j + 1) x = addOne (odometerPow j x) := by
  cases j with
  | ofNat n => rfl
  | negSucc n =>
    cases n with
    | zero =>
      change x = addOne (subOne x)
      exact (addOne_subOne x).symm
    | succ m =>
      change (odometerPowNat (m + 1)).symm x = addOne ((odometerPowNat (m + 2)).symm x)
      exact (addOne_odometerPowNat_symm (m + 1) x).symm

theorem odometerPow_sub_one (j : ℤ) (x : Cantor) :
    odometerPow (j - 1) x = subOne (odometerPow j x) := by
  have h := odometerPow_add_one (j - 1) x
  rw [sub_add_cancel] at h
  rw [h, subOne_addOne]

theorem odometerPow_add (j k : ℤ) (x : Cantor) :
    odometerPow (j + k) x = odometerPow k (odometerPow j x) := by
  induction k using Int.induction_on with
  | zero => simp
  | succ k ih =>
    rw [← add_assoc, odometerPow_add_one, odometerPow_add_one, ih]
  | pred k ih =>
    rw [show j + (-↑k - 1) = j + -↑k - 1 from by omega,
      odometerPow_sub_one, odometerPow_sub_one, ih]

theorem res_addOne (n : ℕ) (x : Cantor) :
    res n (addOne x) = (res n x + 1) % 2 ^ n := by
  induction n with
  | zero => simp [res]
  | succ n ih =>
    have hlt := res_lt n x
    have hpow : 0 < 2 ^ n := by positivity
    rw [res_succ, res_succ, pow_succ]
    by_cases hall : ∀ i < n, x i = true
    · have hres : res n x = 2 ^ n - 1 := (res_eq_pred_iff n x).mpr hall
      have hres' : res n (addOne x) = 0 := by
        rw [ih, hres]
        have h1 : 2 ^ n - 1 + 1 = 2 ^ n := by omega
        rw [h1, Nat.mod_self]
      have haddn : addOne x n = !x n := by simp only [addOne]; split_ifs; rfl
      rw [hres, hres', haddn]
      cases hx : x n
      · simp only [Bool.not_false, ↓reduceIte, Bool.false_eq_true, zero_add, add_zero]
        have h1 : 2 ^ n - 1 + 1 = 2 ^ n := by omega
        rw [h1, Nat.mod_eq_of_lt (by omega)]
      · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte, add_zero]
        have h1 : 2 ^ n - 1 + 2 ^ n + 1 = 2 ^ n * 2 := by omega
        rw [h1, Nat.mod_self]
    · have hres_lt : res n x + 1 < 2 ^ n := by
        have hne : res n x ≠ 2 ^ n - 1 := fun h ↦ hall ((res_eq_pred_iff n x).mp h)
        omega
      have hres' : res n (addOne x) = res n x + 1 := by
        rw [ih, Nat.mod_eq_of_lt hres_lt]
      have haddn : addOne x n = x n := by simp [addOne, hall]
      rw [hres', haddn]
      cases hx : x n
      · simp only [Bool.false_eq_true, ↓reduceIte, add_zero]
        rw [Nat.mod_eq_of_lt (by omega)]
      · simp only [↓reduceIte]
        have : res n x + 1 + 2 ^ n = res n x + 2 ^ n + 1 := by omega
        rw [this, Nat.mod_eq_of_lt (by omega)]

/-- Canonical quotient map `ℝ → AddCircle (2 ^ n : ℝ)`. -/
abbrev mkC (n : ℕ) (r : ℝ) : AddCircle (2 ^ n : ℝ) :=
  QuotientAddGroup.mk r

theorem mkC_add (n : ℕ) (a b : ℝ) : mkC n (a + b) = mkC n a + mkC n b := rfl

theorem mkC_add_zsmul (n : ℕ) (a : ℝ) (k : ℤ) :
    mkC n (a + (k : ℝ) * (2 ^ n : ℝ)) = mkC n a := by
  rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff]
  refine ⟨-k, ?_⟩
  simp only [zsmul_eq_mul, Int.cast_neg]
  ring

theorem res_addOne_addCircle (n : ℕ) (x : Cantor) :
    mkC n (res n (addOne x) : ℝ) = mkC n ((res n x : ℝ) + 1) := by
  rw [res_addOne]
  let r : ℕ := (res n x + 1) % 2 ^ n
  let q : ℕ := (res n x + 1) / 2 ^ n
  have hdiv : (res n x + 1 : ℕ) = r + 2 ^ n * q :=
    (Nat.mod_add_div (res n x + 1) (2 ^ n)).symm
  have hcast : (res n x : ℝ) + 1 = (r : ℝ) + ((q : ℤ) : ℝ) * (2 ^ n : ℝ) := by
    calc (res n x : ℝ) + 1 = ((res n x + 1 : ℕ) : ℝ) := by push_cast; ring
      _ = ((r + 2 ^ n * q : ℕ) : ℝ) := by rw [hdiv]
      _ = (r : ℝ) + ((q : ℤ) : ℝ) * (2 ^ n : ℝ) := by push_cast; ring
  rw [hcast, mkC_add_zsmul]

theorem res_odometerPow_addCircle (n : ℕ) (j : ℤ) (x : Cantor) :
    mkC n (res n (odometerPow j x) : ℝ) = mkC n ((res n x : ℝ) + j) := by
  induction j using Int.induction_on with
  | zero => simp
  | succ k ih =>
    rw [odometerPow_add_one, res_addOne_addCircle, mkC_add, ih, ← mkC_add]
    congr 1; push_cast; ring
  | pred k ih =>
    have h1 : mkC n (res n (odometerPow (-↑k - 1) x) : ℝ) + mkC n 1 =
        mkC n ((res n x : ℝ) + ((-↑k : ℤ) : ℝ)) := by
      rw [← mkC_add, ← res_addOne_addCircle, ← odometerPow_add_one, sub_add_cancel, ih]
    have h2 : mkC n (res n (odometerPow (-↑k - 1) x) : ℝ) =
        mkC n ((res n x : ℝ) + ((-↑k : ℤ) : ℝ)) - mkC n 1 := eq_sub_of_add_eq h1
    rw [h2]
    have hsub : mkC n ((res n x : ℝ) + ((-↑k : ℤ) : ℝ)) - mkC n 1 =
        mkC n (((res n x : ℝ) + ((-↑k : ℤ) : ℝ)) - 1) := rfl
    rw [hsub]
    congr 1; push_cast; ring

/-! ### The suspension `K` -/

/-- The pre-quotient `Cantor × [0, 1]`. -/
abbrev PreK := Cantor × Set.Icc (0 : ℝ) 1

/-- The suspension identification `(x, 1) ~ (Tx, 0)` (already an equivalence relation). -/
def suspRel (a b : PreK) : Prop :=
  a = b ∨
  (a.2.val = 1 ∧ b.2.val = 0 ∧ b.1 = addOne a.1) ∨
  (a.2.val = 0 ∧ b.2.val = 1 ∧ a.1 = addOne b.1)

instance suspSetoid : Setoid PreK where
  r := suspRel
  iseqv :=
    { refl := fun _ ↦ Or.inl rfl
      symm := by
        rintro a b (rfl | h | h)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr ⟨h.2.1, h.1, h.2.2⟩)
        · exact Or.inr (Or.inl ⟨h.2.1, h.1, h.2.2⟩)
      trans := by
        rintro a b c (rfl | ⟨ha1, hb0, hba⟩ | ⟨ha0, hb1, hab⟩)
            (rfl | ⟨hb1', hc0, hcb⟩ | ⟨hb0', hc1, hbc⟩)
        · exact Or.inl rfl
        · exact Or.inr (Or.inl ⟨hb1', hc0, hcb⟩)
        · exact Or.inr (Or.inr ⟨hb0', hc1, hbc⟩)
        · exact Or.inr (Or.inl ⟨ha1, hb0, hba⟩)
        · linarith
        · left; exact Prod.ext (odometer.injective (hba.symm.trans hbc))
            (Subtype.ext (ha1.trans hc1.symm))
        · exact Or.inr (Or.inr ⟨ha0, hb1, hab⟩)
        · left; exact Prod.ext (hab.trans hcb.symm)
            (Subtype.ext (ha0.trans hc0.symm))
        · linarith }

/-- The suspension `K = (Cantor × [0, 1]) / ((x, 1) ~ (Tx, 0))`. -/
def K : Type := Quotient suspSetoid

instance : TopologicalSpace K := inferInstanceAs (TopologicalSpace (Quotient suspSetoid))

/-- Quotient projection `Cantor × [0, 1] → K`. -/
def mkK (x : Cantor) (t : Set.Icc (0 : ℝ) 1) : K := Quotient.mk suspSetoid (x, t)

theorem continuous_mkK : Continuous (fun p : PreK ↦ mkK p.1 p.2) := continuous_quotient_mk'

theorem mkK_one_eq (x : Cantor) :
    mkK x ⟨1, by norm_num⟩ = mkK (addOne x) ⟨0, by norm_num⟩ :=
  Quotient.sound (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))

instance : CompactSpace K :=
  isCompact_univ_iff.mp (by
    have hrange : range (Quotient.mk' (s := suspSetoid) : PreK → K) = (univ : Set K) :=
      Set.range_eq_univ.mpr Quotient.exists_rep
    rw [← hrange]
    exact isCompact_range continuous_quotient_mk')

instance : Nonempty K := ⟨mkK (fun _ ↦ false) ⟨0, by norm_num⟩⟩

/-- Every point of `K` has a unique representative `(x, t)` with `0 ≤ t < 1`. -/
theorem exists_rep_Ico (u : K) :
    ∃ x : Cantor, ∃ t : Set.Icc (0 : ℝ) 1, t.val < 1 ∧ mkK x t = u := by
  induction u using Quotient.inductionOn with
  | h p =>
    rcases p with ⟨x, ⟨t, ht0, ht1⟩⟩
    by_cases h : t = 1
    · subst h
      exact ⟨addOne x, ⟨0, le_refl 0, by norm_num⟩, by norm_num, (mkK_one_eq x).symm⟩
    · exact ⟨x, ⟨t, ht0, ht1⟩, lt_of_le_of_ne ht1 h, rfl⟩

/-- The `n`-th circle projection `p_n([x, t]) = r_n(x) + t (mod 2^n)`. -/
def projCircle (n : ℕ) : K → AddCircle (2 ^ n : ℝ) :=
  Quotient.lift (fun p : PreK ↦ mkC n ((res n p.1 : ℝ) + p.2.val)) <| by
    rintro a b (rfl | ⟨ha1, hb0, hba⟩ | ⟨ha0, hb1, hab⟩)
    · rfl
    · simp only [ha1, hb0, hba, add_zero]
      exact (res_addOne_addCircle n a.1).symm
    · simp only [ha0, hb1, hab, add_zero]
      exact res_addOne_addCircle n b.1

theorem continuous_projCircle (n : ℕ) : Continuous (projCircle n) := by
  refine Continuous.quotient_lift ?_ _
  have h1 : Continuous (fun p : PreK ↦ (res n p.1 : ℝ) + p.2.val) :=
    ((continuous_of_discreteTopology (f := fun k : ℕ ↦ (k : ℝ))).comp
      ((continuous_res n).comp continuous_fst)).add (continuous_subtypeVal.comp continuous_snd)
  exact QuotientAddGroup.continuous_mk.comp h1

/-- The product of all circle projections `K → ∀ n, AddCircle (2^n)`. -/
def projAll (u : K) (n : ℕ) : AddCircle (2 ^ n : ℝ) := projCircle n u

theorem continuous_projAll : Continuous projAll :=
  continuous_pi continuous_projCircle

theorem projAll_injective : Function.Injective projAll := by
  intro u v huv
  obtain ⟨x, ⟨t, ht0, ht1le⟩, ht1, rfl⟩ := exists_rep_Ico u
  obtain ⟨y, ⟨s, hs0, hs1le⟩, hs1, rfl⟩ := exists_rep_Ico v
  have hfn : ∀ n, mkC n ((res n x : ℝ) + t) = mkC n ((res n y : ℝ) + s) :=
    fun n ↦ congrFun huv n
  have hts : t = s := by
    have h0 := hfn 0
    simp only [res_zero, Nat.cast_zero, zero_add] at h0
    rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at h0
    obtain ⟨k, hk⟩ := h0
    simp only [zsmul_eq_mul, pow_zero, mul_one] at hk
    have hk0 : k = 0 := by
      have h3 : (-1 : ℤ) < k := by exact_mod_cast (by linarith : (-1 : ℝ) < k)
      have h4 : k < 1 := by exact_mod_cast (by linarith : (k : ℝ) < 1)
      omega
    rw [hk0, Int.cast_zero] at hk
    linarith
  subst hts
  have hres : ∀ n, res n x = res n y := fun n ↦ by
    have hn := hfn n
    rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hn
    obtain ⟨k, hk⟩ := hn
    simp only [zsmul_eq_mul] at hk
    have hdiff : (k : ℝ) * (2 ^ n : ℝ) = (res n y : ℝ) - (res n x : ℝ) := by linarith
    have hlt1 : (res n x : ℝ) < 2 ^ n := by exact_mod_cast res_lt n x
    have hlt2 : (res n y : ℝ) < 2 ^ n := by exact_mod_cast res_lt n y
    have hpos : (0 : ℝ) < 2 ^ n := by positivity
    have hk0 : k = 0 := by
      have h1 : -(2 ^ n : ℝ) < (k : ℝ) * (2 ^ n : ℝ) := by
        linarith [Nat.cast_nonneg (α := ℝ) (res n y)]
      have h2 : (k : ℝ) * (2 ^ n : ℝ) < (2 ^ n : ℝ) := by
        linarith [Nat.cast_nonneg (α := ℝ) (res n x)]
      have h3 : (-1 : ℤ) < k := by exact_mod_cast (by nlinarith : (-1 : ℝ) < k)
      have h4 : k < 1 := by exact_mod_cast (by nlinarith : (k : ℝ) < 1)
      omega
    rw [hk0, Int.cast_zero, zero_mul] at hdiff
    have hEq : (res n x : ℝ) = (res n y : ℝ) := by linarith
    exact_mod_cast hEq
  rw [eq_of_res_eq hres]

instance : T2Space K := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨u, v, huo, hvo, hxu, hyv, hdisj⟩ :=
    t2_separation (fun h ↦ hxy (projAll_injective h))
  exact ⟨projAll ⁻¹' u, projAll ⁻¹' v, huo.preimage continuous_projAll,
    hvo.preimage continuous_projAll, hxu, hyv, hdisj.preimage projAll⟩

theorem isClosedEmbedding_projAll : IsClosedEmbedding projAll :=
  continuous_projAll.isClosedEmbedding projAll_injective

instance : PolishSpace K := isClosedEmbedding_projAll.polishSpace

/-! ### Open chart `Cantor × (0, 1) ↪ K` -/

/-- The open chart `(x, t) ↦ [x, t]` from `Cantor × (0, 1)` into `K`. -/
def openChart (p : Cantor × Set.Ioo (0 : ℝ) 1) : K :=
  mkK p.1 ⟨p.2.val, Ioo_subset_Icc_self p.2.property⟩

theorem continuous_openChart : Continuous openChart :=
  continuous_mkK.comp (continuous_fst.prodMk
    ((continuous_subtypeVal.comp continuous_snd).subtype_mk _))

theorem openChart_injective : Function.Injective openChart := by
  rintro ⟨x, t, ht0, ht1⟩ ⟨y, s, hs0, hs1⟩ h
  have hrel := Quotient.exact h
  rcases hrel with hEq | ⟨h1, -, -⟩ | ⟨h0, -, -⟩
  · cases hEq; rfl
  · linarith
  · linarith

theorem range_openChart :
    range openChart = projCircle 0 ⁻¹' ({(0 : AddCircle (1 : ℝ))}ᶜ) := by
  ext u
  constructor
  · rintro ⟨⟨x, t, ht0, ht1⟩, rfl⟩
    intro h0
    have h0' : mkC 0 t = mkC 0 0 := by
      have h0'' : projCircle 0 (openChart (x, ⟨t, ht0, ht1⟩)) = (0 : AddCircle (1 : ℝ)) :=
        mem_singleton_iff.mp h0
      change mkC 0 ((res 0 x : ℝ) + t) = mkC 0 0 at h0''
      rwa [res_zero, Nat.cast_zero, zero_add] at h0''
    rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at h0'
    obtain ⟨k, hk⟩ := h0'
    simp only [zsmul_eq_mul, pow_zero, mul_one] at hk
    have h1' : (-1 : ℤ) < k := by exact_mod_cast (by linarith : (-1 : ℝ) < k)
    have h2' : k < 0 := by exact_mod_cast (by linarith : (k : ℝ) < 0)
    omega
  · intro hu
    obtain ⟨x, ⟨t, ht0, ht1le⟩, ht1, rfl⟩ := exists_rep_Ico u
    have htpos : 0 < t := by
      rcases lt_or_eq_of_le ht0 with h | rfl
      · exact h
      · exfalso; apply hu
        change mkC 0 ((res 0 x : ℝ) + 0) = (0 : AddCircle (1 : ℝ))
        simp [res_zero]; rfl
    exact ⟨⟨x, t, htpos, ht1⟩, rfl⟩

theorem isOpenEmbedding_openChart : IsOpenEmbedding openChart := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    continuous_openChart openChart_injective ?_
  intro U hUo
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨⟨x, t, ht0, ht1⟩, hU, rfl⟩
  obtain ⟨V, W, hVo, hWo, hxV, htW, hVW⟩ := isOpen_prod_iff.mp hUo x ⟨t, ht0, ht1⟩ hU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo ⟨t, ht0, ht1⟩ htW
  let δ := min (ε / 2) (min (t / 2) ((1 - t) / 2))
  have hδ : 0 < δ := by positivity
  let a := t - δ
  let b := t + δ
  have ha0 : 0 < a := by
    simp only [a, δ]
    linarith [min_le_right (ε / 2) (min (t / 2) ((1 - t) / 2)), min_le_left (t / 2) ((1 - t) / 2)]
  have hb1 : b < 1 := by
    simp only [b, δ]
    linarith [min_le_right (ε / 2) (min (t / 2) ((1 - t) / 2)), min_le_right (t / 2) ((1 - t) / 2)]
  have hab : a < t ∧ t < b := ⟨by linarith, by linarith⟩
  let S : Set K := openChart '' (V ×ˢ (Subtype.val ⁻¹' Ioo a b))
  have hSsub : S ⊆ openChart '' U := by
    refine image_mono ?_
    rintro ⟨y, s, hs0, hs1⟩ ⟨hyV, hsa, hsb⟩
    refine hVW ⟨hyV, hball ?_⟩
    change |s - t| < ε
    rw [abs_lt]
    have hδe : δ ≤ ε / 2 := min_le_left _ _
    constructor <;> linarith
  have hSopen : IsOpen S := by
    change IsOpen ((Quotient.mk suspSetoid) ⁻¹' S)
    have hpre : (Quotient.mk suspSetoid) ⁻¹' S = V ×ˢ (Subtype.val ⁻¹' Ioo a b) := by
      ext ⟨y, ⟨s, hs0, hs1⟩⟩
      simp only [mem_preimage, S, mem_prod]
      constructor
      · rintro ⟨⟨z, ⟨r, hr0, hr1⟩⟩, ⟨hzV, hra, hrb⟩, hEq⟩
        have hrel := Quotient.exact hEq
        rcases hrel with h' | ⟨h1, -, -⟩ | ⟨h0, -, -⟩
        · have hzy : z = y := congrArg Prod.fst h'
          have hrs : r = s := congrArg (fun p : PreK ↦ p.2.val) h'
          subst hzy; subst hrs; exact ⟨hzV, hra, hrb⟩
        · linarith
        · linarith
      · rintro ⟨hyV, hsa, hsb⟩
        exact ⟨⟨y, ⟨s, lt_trans ha0 hsa, lt_trans hsb hb1⟩⟩, ⟨hyV, hsa, hsb⟩, rfl⟩
    rw [hpre]
    exact hVo.prod (isOpen_Ioo.preimage continuous_subtypeVal)
  exact Filter.mem_of_superset
    (hSopen.mem_nhds ⟨(x, ⟨t, ht0, ht1⟩), ⟨hxV, hab.1, hab.2⟩, rfl⟩) hSsub

/-! ### Leaves and Lemma 1 -/

/-- The leaf map `ℝ → K` through `x : Cantor`: `s ↦ [T^{⌊s⌋} x, s - ⌊s⌋]`. -/
def leafMap (x : Cantor) (s : ℝ) : K :=
  mkK (odometerPow ⌊s⌋ x) ⟨s - ⌊s⌋, ⟨Int.fract_nonneg s, (Int.fract_lt_one s).le⟩⟩

/-- Joint continuity of `(s, x) ↦ leafMap x s`. -/
theorem continuous_leafMap_uncurry : Continuous (fun p : ℝ × Cantor ↦ leafMap p.2 p.1) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨s, y⟩
  by_cases hs : ∃ k : ℤ, s = k
  · obtain ⟨k, rfl⟩ := hs
    let gL : ℝ × Cantor → K := fun p ↦
      mkK (odometerPow (k - 1) p.2) ⟨max 0 (min 1 (p.1 - ((k : ℝ) - 1))),
        ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩⟩
    let gR : ℝ × Cantor → K := fun p ↦
      mkK (odometerPow k p.2) ⟨max 0 (min 1 (p.1 - k)),
        ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩⟩
    have hgL : Continuous gL := continuous_mkK.comp
      (((odometerPow (k - 1)).continuous.comp continuous_snd).prodMk
        ((continuous_const.max (continuous_const.min
          (continuous_fst.sub continuous_const))).subtype_mk _))
    have hgR : Continuous gR := continuous_mkK.comp
      (((odometerPow k).continuous.comp continuous_snd).prodMk
        ((continuous_const.max (continuous_const.min
          (continuous_fst.sub continuous_const))).subtype_mk _))
    let Ψ : ℝ × Cantor → K := fun p ↦ leafMap p.2 p.1
    have hL : ContinuousOn Ψ (Icc ((k : ℝ) - 1) k ×ˢ univ) := by
      refine hgL.continuousOn.congr fun ⟨r, z⟩ ⟨⟨hr1, hr2⟩, _⟩ ↦ ?_
      rcases lt_or_eq_of_le hr2 with hlt | rfl
      · have hfl : ⌊r⌋ = k - 1 :=
          Int.floor_eq_iff.mpr ⟨by push_cast; linarith, by push_cast; linarith⟩
        simp only [Ψ, leafMap, gL, hfl]
        congr 1; apply Subtype.ext
        simp [min_eq_right (by linarith : r - ((k : ℝ) - 1) ≤ 1),
          max_eq_right (by linarith : 0 ≤ r - ((k : ℝ) - 1))]
      · have hsub : (k : ℝ) - ((k : ℝ) - 1) = 1 := by ring
        have hfl : ⌊(k : ℝ)⌋ = k := Int.floor_intCast k
        have h1 := mkK_one_eq (odometerPow (k - 1) z)
        rw [← odometerPow_add_one, sub_add_cancel] at h1
        have hgval : gL (k, z) = mkK (odometerPow (k - 1) z) ⟨1, by norm_num⟩ := by
          simp only [gL, hsub, min_self, max_eq_right (by norm_num : (0 : ℝ) ≤ 1)]
        have hΨval : Ψ (k, z) = mkK (odometerPow k z) ⟨0, by norm_num⟩ := by
          simp only [Ψ, leafMap, hfl, sub_self]
        rw [hgval, hΨval, h1]
    have hR : ContinuousOn Ψ (Icc (k : ℝ) ((k : ℝ) + 1) ×ˢ univ) := by
      refine hgR.continuousOn.congr fun ⟨r, z⟩ ⟨⟨hr1, hr2⟩, _⟩ ↦ ?_
      rcases lt_or_eq_of_le hr2 with hlt | rfl
      · have hfl : ⌊r⌋ = k := Int.floor_eq_iff.mpr ⟨hr1, hlt⟩
        simp only [Ψ, leafMap, gR, hfl]
        congr 1; apply Subtype.ext
        simp [min_eq_right (by linarith : r - k ≤ 1), max_eq_right (by linarith : 0 ≤ r - k)]
      · have hfl : ⌊(k : ℝ) + 1⌋ = k + 1 := by
          rw [← Int.cast_one, ← Int.cast_add, Int.floor_intCast]
        have hsub : (k : ℝ) + 1 - k = 1 := by ring
        have h1 := mkK_one_eq (odometerPow k z)
        rw [← odometerPow_add_one] at h1
        have hgval : gR ((k : ℝ) + 1, z) = mkK (odometerPow k z) ⟨1, by norm_num⟩ := by
          simp only [gR, hsub, min_self, max_eq_right (by norm_num : (0 : ℝ) ≤ 1)]
        have hΨval : Ψ ((k : ℝ) + 1, z) = mkK (odometerPow (k + 1) z) ⟨0, by norm_num⟩ := by
          simp only [Ψ, leafMap, hfl, Int.cast_add, Int.cast_one, sub_self]
        rw [hgval, hΨval, h1]
    have hU := hL.union_of_isClosed hR (isClosed_Icc.prod isClosed_univ)
      (isClosed_Icc.prod isClosed_univ)
    have hmem : (Icc ((k : ℝ) - 1) k ×ˢ univ) ∪ (Icc (k : ℝ) ((k : ℝ) + 1) ×ˢ univ) ∈
        𝓝 ((k : ℝ), y) := by
      rw [← union_prod, Icc_union_Icc_eq_Icc (by linarith) (by linarith)]
      exact prod_mem_nhds (Icc_mem_nhds (by linarith) (by linarith)) univ_mem
    exact hU.continuousAt hmem
  · push Not at hs
    have hlt1 : (⌊s⌋ : ℝ) < s := lt_of_le_of_ne (Int.floor_le s) (Ne.symm (hs ⌊s⌋))
    have hlt2 : s < (⌊s⌋ : ℝ) + 1 := Int.lt_floor_add_one s
    let g : ℝ × Cantor → K := fun p ↦
      mkK (odometerPow ⌊s⌋ p.2) ⟨max 0 (min 1 (p.1 - ⌊s⌋)),
        ⟨le_max_left _ _, max_le (by norm_num) (min_le_left _ _)⟩⟩
    have hg : Continuous g := continuous_mkK.comp
      (((odometerPow ⌊s⌋).continuous.comp continuous_snd).prodMk
        ((continuous_const.max (continuous_const.min
          (continuous_fst.sub continuous_const))).subtype_mk _))
    have hcongr : (fun p : ℝ × Cantor ↦ leafMap p.2 p.1) =ᶠ[𝓝 (s, y)] g := by
      filter_upwards [prod_mem_nhds (Ioo_mem_nhds hlt1 hlt2) univ_mem] with ⟨r, z⟩ ⟨⟨hr1, hr2⟩, _⟩
      have hfl : ⌊r⌋ = ⌊s⌋ := Int.floor_eq_iff.mpr ⟨hr1.le, hr2⟩
      simp only [leafMap, g, hfl]
      congr 1; apply Subtype.ext
      simp [min_eq_right (by linarith : r - ⌊s⌋ ≤ 1), max_eq_right (by linarith : 0 ≤ r - ⌊s⌋)]
    exact hg.continuousAt.congr hcongr.symm

theorem continuous_leafMap (x : Cantor) : Continuous (leafMap x) :=
  continuous_leafMap_uncurry.comp (continuous_id.prodMk continuous_const)

/-- The leaf of `x : Cantor` in `K`. -/
def leaf (x : Cantor) : Set K := range (leafMap x)

theorem isPreconnected_leaf (x : Cantor) : IsPreconnected (leaf x) := by
  rw [leaf, ← image_univ]
  exact isPreconnected_univ.image (leafMap x) (continuous_leafMap x).continuousOn

theorem projCircle_leafMap (n : ℕ) (x : Cantor) (s : ℝ) :
    projCircle n (leafMap x s) = mkC n ((res n x : ℝ) + s) := by
  change mkC n ((res n (odometerPow ⌊s⌋ x) : ℝ) + (s - ⌊s⌋)) = mkC n ((res n x : ℝ) + s)
  rw [mkC_add, res_odometerPow_addCircle, ← mkC_add]
  congr 1; ring

theorem mem_leaf_iff_orbit (x y : Cantor) (t : Set.Icc (0 : ℝ) 1) :
    mkK y t ∈ leaf x ↔ ∃ j : ℤ, odometerPow j x = y := by
  constructor
  · rintro ⟨s, hs⟩
    have hrel := Quotient.exact hs
    rcases hrel with hEq | ⟨h1, _, _⟩ | ⟨_, _, hx⟩
    · exact ⟨⌊s⌋, congrArg Prod.fst hEq⟩
    · exact False.elim ((Int.fract_lt_one s).ne h1)
    · have hx' : odometerPow (⌊s⌋ - 1) x = y := by
        have h1 : odometerPow ⌊s⌋ x = addOne y := hx
        rw [odometerPow_sub_one, h1, subOne_addOne]
      exact ⟨⌊s⌋ - 1, hx'⟩
  · rintro ⟨j, rfl⟩
    rcases lt_or_eq_of_le t.property.2 with hlt | heq
    · refine ⟨(j : ℝ) + t.val, ?_⟩
      have hfl : ⌊(j : ℝ) + t.val⌋ = j :=
        Int.floor_eq_iff.mpr ⟨by linarith [t.property.1], by linarith⟩
      simp only [leafMap, hfl]
      congr 1; apply Subtype.ext; simp
    · refine ⟨(j : ℝ) + 1, ?_⟩
      have hfl : ⌊(j : ℝ) + 1⌋ = j + 1 := by
        rw [← Int.cast_one, ← Int.cast_add, Int.floor_intCast]
      have h1 := mkK_one_eq (odometerPow j x)
      rw [← odometerPow_add_one] at h1
      have hval : leafMap x ((j : ℝ) + 1) = mkK (odometerPow (j + 1) x) ⟨0, by norm_num⟩ := by
        simp only [leafMap, hfl, Int.cast_add, Int.cast_one, sub_self]
      rw [hval, ← h1]
      congr 1; apply Subtype.ext; exact heq.symm

private theorem res_split {m N : ℕ} (h : m ≤ N) (x : Cantor) :
    res N x = res m x + 2 ^ m * (∑ k ∈ Finset.range (N - m),
      if x (m + k) then 2 ^ k else 0) := by
  induction N, h using Nat.le_induction with
  | base => simp
  | succ n hmn ih =>
    rw [res_succ, ih, Nat.succ_sub hmn, Finset.sum_range_succ, mul_add, ← add_assoc]
    congr 1
    rw [Nat.add_sub_cancel' hmn]
    cases x n <;> simp [← pow_add, Nat.add_sub_cancel' hmn]

theorem dense_leaf (x : Cantor) : Dense (leaf x) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨u, huU⟩
  have hpre : IsOpen ((fun p : PreK ↦ mkK p.1 p.2) ⁻¹' U) := hUo.preimage continuous_mkK
  obtain ⟨y, ⟨t, ht0, ht1le⟩, ht1, rfl⟩ := exists_rep_Ico u
  obtain ⟨V, W, hVo, hWo, hyV, htW, hVW⟩ := isOpen_prod_iff.mp hpre y ⟨t, ht0, ht1le⟩ huU
  obtain ⟨s, hsfin, Tset, hTset, hsubV⟩ :=
    Filter.mem_pi.mp ((nhds_pi (a := y)).symm ▸ hVo.mem_nhds hyV)
  let N := hsfin.toFinset.sup id + 1
  let j : ℕ := (res N y + 2 ^ N - res N x) % 2 ^ N
  have hjres : res N (odometerPow (j : ℤ) x) = res N y := by
    have hcirc := res_odometerPow_addCircle N (j : ℤ) x
    have hmod : (res N x + j) % 2 ^ N = res N y := by
      have h1 := res_lt N x
      have h2 := res_lt N y
      simp only [j]
      rw [Nat.add_mod, Nat.mod_mod, ← Nat.add_mod]
      have h3 : res N x + (res N y + 2 ^ N - res N x) = res N y + 2 ^ N := by omega
      rw [h3, Nat.add_mod_right, Nat.mod_eq_of_lt h2]
    have hEq : mkC N (res N (odometerPow (j : ℤ) x) : ℝ) = mkC N (res N y : ℝ) := by
      rw [hcirc]
      let q : ℕ := (res N x + j) / 2 ^ N
      have hdiv : res N x + j = res N y + 2 ^ N * q := by
        rw [← hmod]; exact (Nat.mod_add_div _ _).symm
      have hcast : (res N x : ℝ) + ((j : ℤ) : ℝ) =
          (res N y : ℝ) + ((q : ℤ) : ℝ) * (2 ^ N : ℝ) := by
        calc (res N x : ℝ) + ((j : ℤ) : ℝ) = ((res N x + j : ℕ) : ℝ) := by push_cast; ring
          _ = ((res N y + 2 ^ N * q : ℕ) : ℝ) := by rw [hdiv]
          _ = (res N y : ℝ) + ((q : ℤ) : ℝ) * (2 ^ N : ℝ) := by push_cast; ring
      rw [hcast, mkC_add_zsmul]
    rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hEq
    obtain ⟨k, hk⟩ := hEq
    simp only [zsmul_eq_mul] at hk
    have hlt1 : (res N (odometerPow (j : ℤ) x) : ℝ) < 2 ^ N := by exact_mod_cast res_lt N _
    have hlt2 : (res N y : ℝ) < 2 ^ N := by exact_mod_cast res_lt N y
    have hpos : (0 : ℝ) < 2 ^ N := by positivity
    have hk0 : k = 0 := by
      have h1 : -(2 ^ N : ℝ) < (k : ℝ) * (2 ^ N : ℝ) := by
        linarith [Nat.cast_nonneg (α := ℝ) (res N y)]
      have h2 : (k : ℝ) * (2 ^ N : ℝ) < (2 ^ N : ℝ) := by
        linarith [Nat.cast_nonneg (α := ℝ) (res N (odometerPow (j : ℤ) x))]
      have h3 : (-1 : ℤ) < k := by exact_mod_cast (by nlinarith : (-1 : ℝ) < k)
      have h4 : k < 1 := by exact_mod_cast (by nlinarith : (k : ℝ) < 1)
      omega
    rw [hk0, Int.cast_zero, zero_mul] at hk
    have hEq' : (res N (odometerPow (j : ℤ) x) : ℝ) = (res N y : ℝ) := by linarith
    exact_mod_cast hEq'
  have hcoord : ∀ k < N, odometerPow (j : ℤ) x k = y k := by
    have hres_le : ∀ m ≤ N, res m (odometerPow (j : ℤ) x) = res m y := fun m hm ↦ by
      have hmod_res : ∀ z : Cantor, res m z = res N z % 2 ^ m := fun z ↦ by
        rw [res_split hm z, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt (res_lt m z)]
      rw [hmod_res, hmod_res, hjres]
    intro k hk
    have h1 := hres_le k hk.le
    have h2 := hres_le (k + 1) hk
    rw [res_succ, res_succ, h1] at h2
    have hpow : (2 ^ k : ℕ) ≠ 0 := by positivity
    cases ha : odometerPow (j : ℤ) x k <;> cases hb : y k <;> simp [ha, hb] at h2 ⊢
  have hmemV : odometerPow (j : ℤ) x ∈ V := by
    apply hsubV
    intro i hi
    have hiN : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) (hsfin.mem_toFinset.mpr hi))
    have heq := hcoord i hiN
    change odometerPow (j : ℤ) x i ∈ Tset i
    rw [heq]
    exact mem_of_mem_nhds (hTset i)
  refine ⟨mkK (odometerPow (j : ℤ) x) ⟨t, ht0, ht1le⟩,
    hVW (show (odometerPow (j : ℤ) x, ⟨t, ht0, ht1le⟩) ∈ V ×ˢ W from ⟨hmemV, htW⟩), ?_⟩
  exact (mem_leaf_iff_orbit x _ _).mpr ⟨j, rfl⟩

/-- Reduction homomorphism `AddCircle (2^N) → AddCircle (2^m)` for `m ≤ N`. -/
private def circleReduce {m N : ℕ} (h : m ≤ N) :
    AddCircle (2 ^ N : ℝ) → AddCircle (2 ^ m : ℝ) :=
  QuotientAddGroup.lift (AddSubgroup.zmultiples (2 ^ N : ℝ))
    (QuotientAddGroup.mk' (AddSubgroup.zmultiples (2 ^ m : ℝ))) <| by
    intro r hr
    rw [AddSubgroup.mem_zmultiples_iff] at hr
    obtain ⟨k, rfl⟩ := hr
    change mkC m (k • (2 ^ N : ℝ)) = mkC m 0
    rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff]
    refine ⟨-(k * 2 ^ (N - m)), ?_⟩
    simp only [zsmul_eq_mul, Int.cast_neg, Int.cast_mul, Int.cast_pow, Int.cast_ofNat]
    rw [add_zero, neg_mul, neg_inj, mul_assoc, ← pow_add, Nat.sub_add_cancel h]

private theorem circleReduce_projCircle {m N : ℕ} (h : m ≤ N) (u : K) :
    circleReduce h (projCircle N u) = projCircle m u := by
  induction u using Quotient.inductionOn with
  | h p =>
    rcases p with ⟨x, t⟩
    change mkC m ((res N x : ℝ) + t.val) = mkC m ((res m x : ℝ) + t.val)
    rw [res_split h x]
    have hEq : (((res m x + 2 ^ m * ∑ k ∈ Finset.range (N - m),
        if x (m + k) then 2 ^ k else 0 : ℕ) : ℝ) + t.val) =
        ((res m x : ℝ) + t.val) +
        (((∑ k ∈ Finset.range (N - m), if x (m + k) then 2 ^ k else 0 : ℕ) : ℤ) : ℝ) *
          (2 ^ m : ℝ) := by
      push_cast; ring
    rw [hEq, mkC_add_zsmul]

/-- Local product chart `(Ioo a (a + 2^N)) × {y // res N y = 0} ↪ K` onto the complement of
`projCircle N ⁻¹' {mkC N a}`. -/
private theorem localChart_isOpenEmbedding (N : ℕ) (a : ℝ) :
    let Φ : Ioo a (a + 2 ^ N) × {y : Cantor // res N y = 0} → K :=
      fun p ↦ leafMap p.2.val p.1.val
    IsOpenEmbedding Φ ∧ range Φ = projCircle N ⁻¹' ({mkC N a}ᶜ) := by
  intro Φ
  have hΦ_cont : Continuous Φ :=
    continuous_leafMap_uncurry.comp
      ((continuous_subtypeVal.comp continuous_fst).prodMk
        (continuous_subtypeVal.comp continuous_snd))
  have hΦ_inj : Function.Injective Φ := by
    rintro ⟨⟨s₁, hs₁⟩, ⟨y₁, hy₁⟩⟩ ⟨⟨s₂, hs₂⟩, ⟨y₂, hy₂⟩⟩ hEq
    have hp : projCircle N (Φ (⟨s₁, hs₁⟩, ⟨y₁, hy₁⟩)) = projCircle N (Φ (⟨s₂, hs₂⟩, ⟨y₂, hy₂⟩)) :=
      congrArg (projCircle N) hEq
    simp only [Φ, projCircle_leafMap, hy₁, hy₂, Nat.cast_zero, zero_add] at hp
    rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hp
    obtain ⟨k, hk⟩ := hp
    simp only [zsmul_eq_mul] at hk
    have hpos : (0 : ℝ) < 2 ^ N := by positivity
    have hk0 : k = 0 := by
      have h1 : -(2 ^ N : ℝ) < s₂ - s₁ := by linarith [hs₁.1, hs₁.2, hs₂.1, hs₂.2]
      have h2 : s₂ - s₁ < 2 ^ N := by linarith [hs₁.1, hs₁.2, hs₂.1, hs₂.2]
      have h3 : (-1 : ℤ) < k := by exact_mod_cast (by nlinarith : (-1 : ℝ) < k)
      have h4 : k < 1 := by exact_mod_cast (by nlinarith : (k : ℝ) < 1)
      omega
    rw [hk0, Int.cast_zero, zero_mul] at hk
    have hsEq : s₁ = s₂ := by linarith
    subst hsEq
    have hrel := Quotient.exact hEq
    rcases hrel with h' | ⟨h1, _, _⟩ | ⟨_, h1, _⟩
    · have hyEq : y₁ = y₂ := (odometerPow ⌊s₁⌋).injective (congrArg Prod.fst h')
      exact Prod.ext (Subtype.ext rfl) (Subtype.ext hyEq)
    · exact False.elim ((Int.fract_lt_one s₁).ne h1)
    · exact False.elim ((Int.fract_lt_one s₁).ne h1)
  have hΦ_range : range Φ = projCircle N ⁻¹' ({mkC N a}ᶜ) := by
    ext u
    constructor
    · rintro ⟨⟨⟨s, hs1, hs2⟩, ⟨y, hy0⟩⟩, rfl⟩
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, Φ, projCircle_leafMap, hy0,
        Nat.cast_zero, zero_add]
      intro hEq
      rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hEq
      obtain ⟨k, hk⟩ := hEq
      simp only [zsmul_eq_mul] at hk
      have hpos : (0 : ℝ) < 2 ^ N := by positivity
      have h1' : (-1 : ℤ) < k := by exact_mod_cast (by nlinarith : (-1 : ℝ) < k)
      have h2' : k < 0 := by exact_mod_cast (by nlinarith : (k : ℝ) < 0)
      omega
    · intro hu
      obtain ⟨x, ⟨t, ht0, ht1le⟩, ht1, rfl⟩ := exists_rep_Ico u
      simp only [mem_preimage, mem_compl_iff, mem_singleton_iff] at hu
      let r0 : ℝ := (res N x : ℝ) + t
      let k : ℤ := ⌊(r0 - a) / (2 ^ N : ℝ)⌋
      let s : ℝ := r0 - (k : ℝ) * (2 ^ N : ℝ)
      have hpos : (0 : ℝ) < 2 ^ N := by positivity
      have hs_ge : a ≤ s := by
        have hfl := Int.floor_le ((r0 - a) / (2 ^ N : ℝ))
        have := (mul_le_mul_iff_of_pos_right hpos).mpr hfl
        rw [div_mul_cancel₀ _ hpos.ne'] at this
        linarith
      have hs_lt : s < a + 2 ^ N := by
        have hfl := Int.lt_floor_add_one ((r0 - a) / (2 ^ N : ℝ))
        have := (mul_lt_mul_iff_of_pos_right hpos).mpr hfl
        rw [div_mul_cancel₀ _ hpos.ne'] at this
        linarith
      have hs_gt : a < s := by
        rcases lt_or_eq_of_le hs_ge with h | hEq
        · exact h
        · exfalso; apply hu
          change mkC N ((res N x : ℝ) + t) = mkC N a
          rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff]
          refine ⟨-k, ?_⟩; simp only [zsmul_eq_mul, Int.cast_neg]; linarith
      let j : ℤ := (res N x : ℤ) - k * (2 ^ N : ℤ)
      have hfl : ⌊s⌋ = j :=
        Int.floor_eq_iff.mpr ⟨by simp [j, s, r0]; linarith, by simp [j, s, r0]; linarith⟩
      let y : Cantor := odometerPow (-j) x
      have hy0 : res N y = 0 := by
        have hcirc := res_odometerPow_addCircle N (-j) x
        have hEq : mkC N (res N y : ℝ) = mkC N 0 := by
          rw [hcirc]
          rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff]
          refine ⟨-k, ?_⟩
          simp only [j, zsmul_eq_mul, Int.cast_neg, Int.cast_sub, Int.cast_natCast, Int.cast_mul,
            Int.cast_pow, Int.cast_ofNat]
          ring
        rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hEq
        obtain ⟨m, hm⟩ := hEq
        simp only [zsmul_eq_mul] at hm
        have hlt : (res N y : ℝ) < 2 ^ N := by exact_mod_cast res_lt N y
        have hm0 : m = 0 := by
          have h1 : (-1 : ℤ) < m := by exact_mod_cast (by nlinarith : (-1 : ℝ) < m)
          have h2 : m ≤ 0 := by
            exact_mod_cast (by nlinarith [Nat.cast_nonneg (α := ℝ) (res N y)] : (m : ℝ) ≤ 0)
          omega
        rw [hm0, Int.cast_zero, zero_mul] at hm
        have h0 : (res N y : ℝ) = 0 := by linarith
        exact_mod_cast h0
      refine ⟨⟨⟨s, hs_gt, hs_lt⟩, ⟨y, hy0⟩⟩, ?_⟩
      simp only [Φ, leafMap, hfl, y, ← odometerPow_add, neg_add_cancel, odometerPow_zero]
      congr 1; apply Subtype.ext
      simp only [j, s, r0, Int.cast_sub, Int.cast_natCast, Int.cast_mul, Int.cast_pow,
        Int.cast_ofNat]
      ring
  refine ⟨IsOpenEmbedding.of_continuous_injective_isOpenMap hΦ_cont hΦ_inj ?_, hΦ_range⟩
  intro U hUo
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨⟨⟨s, hs1, hs2⟩, y⟩, hmemU, rfl⟩
  let ε := min ((s - a) / 2) ((a + 2 ^ N - s) / 2)
  have hε : 0 < ε := by positivity
  let c := a + ε
  let d := a + 2 ^ N - ε
  have hcd : c < s ∧ s < d :=
    ⟨by simp only [c, ε]; linarith [min_le_left ((s - a) / 2) ((a + 2 ^ N - s) / 2)],
     by simp only [d, ε]; linarith [min_le_right ((s - a) / 2) ((a + 2 ^ N - s) / 2)]⟩
  let Ksub : Set (Ioo a (a + 2 ^ N) × {y : Cantor // res N y = 0}) :=
    (Subtype.val ⁻¹' Icc c d) ×ˢ univ
  have hZ0_compact : CompactSpace {y : Cantor // res N y = 0} :=
    isCompact_iff_compactSpace.mp
      (isClosed_eq (continuous_res N) continuous_const).isCompact
  have hKsub_compact : IsCompact Ksub := by
    have hIcc : IsCompact (Subtype.val ⁻¹' Icc c d : Set (Ioo a (a + 2 ^ N))) := by
      let f : Icc c d → Ioo a (a + 2 ^ N) := fun r ↦
        ⟨r.val, by linarith [r.property.1], by linarith [r.property.2]⟩
      have hf : Continuous f := continuous_subtypeVal.subtype_mk _
      have hrange : range f = (Subtype.val ⁻¹' Icc c d : Set (Ioo a (a + 2 ^ N))) := by
        ext ⟨r, hr⟩
        simp only [mem_range, mem_preimage, f]
        exact ⟨fun ⟨⟨r', hr'⟩, hEq⟩ ↦ by cases hEq; exact hr', fun h ↦ ⟨⟨r, h⟩, rfl⟩⟩
      rw [← hrange]
      exact isCompact_range hf
    exact hIcc.prod isCompact_univ
  have hclosed_diff : IsClosed (Φ '' (Ksub \ U)) :=
    ((hKsub_compact.diff hUo).image hΦ_cont).isClosed
  let O : Set K := projCircle N ⁻¹' (mkC N '' Ioo c d) ∩ (Φ '' (Ksub \ U))ᶜ
  have hOopen : IsOpen O := by
    have hmk_open : IsOpen (mkC N '' Ioo c d) := QuotientAddGroup.isOpenMap_coe _ isOpen_Ioo
    exact (hmk_open.preimage (continuous_projCircle N)).inter hclosed_diff.isOpen_compl
  have hmemO : Φ (⟨s, hs1, hs2⟩, y) ∈ O := by
    refine ⟨?_, ?_⟩
    · change projCircle N (leafMap y.val s) ∈ mkC N '' Ioo c d
      rw [projCircle_leafMap, y.property, Nat.cast_zero, zero_add]
      exact ⟨s, hcd, rfl⟩
    · rintro ⟨p, ⟨_, hpnotU⟩, hpEq⟩
      exact hpnotU (hΦ_inj hpEq ▸ hmemU)
  refine Filter.mem_of_superset (hOopen.mem_nhds hmemO) ?_
  rintro u ⟨⟨r, ⟨hrc, hrd⟩, hrEq⟩, hunot⟩
  have hu_in_range : u ∈ range Φ := by
    rw [hΦ_range, mem_preimage, mem_compl_iff, mem_singleton_iff, ← hrEq]
    intro hEq
    rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hEq
    obtain ⟨k, hk⟩ := hEq
    simp only [zsmul_eq_mul] at hk
    have hpos : (0 : ℝ) < 2 ^ N := by positivity
    have h1' : (-1 : ℤ) < k := by exact_mod_cast (by nlinarith : (-1 : ℝ) < k)
    have h2' : k < 0 := by exact_mod_cast (by nlinarith : (k : ℝ) < 0)
    omega
  obtain ⟨⟨⟨r', hr'I⟩, z⟩, rfl⟩ := hu_in_range
  have hr'eq : r' = r := by
    change mkC N r = projCircle N (leafMap z.val r') at hrEq
    rw [projCircle_leafMap, z.property, Nat.cast_zero, zero_add] at hrEq
    rw [QuotientAddGroup.eq, AddSubgroup.mem_zmultiples_iff] at hrEq
    obtain ⟨k, hk⟩ := hrEq
    simp only [zsmul_eq_mul] at hk
    have hpos : (0 : ℝ) < 2 ^ N := by positivity
    have hk0 : k = 0 := by
      have h1 : (-1 : ℤ) < k := by
        exact_mod_cast (by nlinarith [hr'I.1, hr'I.2] : (-1 : ℝ) < k)
      have h2 : k < 1 := by
        exact_mod_cast (by nlinarith [hr'I.1, hr'I.2] : (k : ℝ) < 1)
      omega
    rw [hk0, Int.cast_zero, zero_mul] at hk
    linarith
  have hinK : (⟨r', hr'I⟩, z) ∈ Ksub := ⟨⟨by linarith, by linarith⟩, trivial⟩
  have hinU : (⟨r', hr'I⟩, z) ∈ U := by
    by_contra hnot
    exact hunot ⟨(⟨r', hr'I⟩, z), ⟨hinK, hnot⟩, rfl⟩
  exact ⟨(⟨r', hr'I⟩, z), hinU, rfl⟩

/-- **Lemma 1 (`leaf`):** Every non-dense connected subset of `K` lies in a single leaf. -/
theorem subset_leaf_of_isPreconnected_not_dense {S : Set K} (hS : IsPreconnected S)
    (hnd : ¬Dense S) : ∃ x : Cantor, S ⊆ leaf x := by
  have hne : (closure S)ᶜ.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at h
    exact hnd fun u ↦ h ▸ mem_univ u
  obtain ⟨u₀, hu₀⟩ := hne
  have hopen : IsOpen (closure S)ᶜ := isClosed_closure.isOpen_compl
  obtain ⟨W, hWo, hWpre⟩ := isClosedEmbedding_projAll.isInducing.isOpen_iff.mp hopen
  have hmemW : projAll u₀ ∈ W := by
    have : u₀ ∈ projAll ⁻¹' W := hWpre.symm ▸ hu₀
    exact this
  obtain ⟨F, hFfin, U, hUo, hFU⟩ :=
    Filter.mem_pi.mp ((nhds_pi (a := projAll u₀)).symm ▸ hWo.mem_nhds hmemW)
  let N := hFfin.toFinset.sup id
  have hmiss : projCircle N u₀ ∉ projCircle N '' S := by
    rintro ⟨u, huS, huEq⟩
    have hmem : projAll u ∈ Set.pi F U := by
      intro m hm
      have hmN : m ≤ N := Finset.le_sup (f := id) (hFfin.mem_toFinset.mpr hm)
      have hproj : projCircle m u = projCircle m u₀ := by
        rw [← circleReduce_projCircle hmN u, ← circleReduce_projCircle hmN u₀, huEq]
      change projCircle m u ∈ U m
      rw [hproj]
      exact mem_of_mem_nhds (hUo m)
    have hu_compl : u ∈ (closure S)ᶜ := hWpre ▸ hFU hmem
    exact hu_compl (subset_closure huS)
  obtain ⟨a, ha⟩ := QuotientAddGroup.mk_surjective (projCircle N u₀)
  change mkC N a = projCircle N u₀ at ha
  obtain ⟨hΦ_open, hΦ_range⟩ := localChart_isOpenEmbedding N a
  let Φ : Ioo a (a + 2 ^ N) × {y : Cantor // res N y = 0} → K :=
    fun p ↦ leafMap p.2.val p.1.val
  have hSsub : S ⊆ range Φ := by
    rw [hΦ_range, ha]
    intro u huS huEq
    exact hmiss ⟨u, huS, huEq⟩
  have hpre_pc : IsPreconnected (Φ ⁻¹' S) :=
    hΦ_open.isInducing.isPreconnected_image.mp (by rw [image_preimage_eq_iff.mpr hSsub]; exact hS)
  have hproj_ss : (Prod.snd '' (Φ ⁻¹' S)).Subsingleton :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hpre_pc.image Prod.snd continuous_snd.continuousOn)
  rcases S.eq_empty_or_nonempty with rfl | ⟨u₁, hu₁⟩
  · exact ⟨fun _ ↦ false, empty_subset _⟩
  · obtain ⟨⟨s₁, y₁⟩, hy₁⟩ := hSsub hu₁
    refine ⟨y₁.val, fun u hu ↦ ?_⟩
    obtain ⟨⟨s, y⟩, rfl⟩ := hSsub hu
    have hmem1 : (s₁, y₁) ∈ Φ ⁻¹' S := by change Φ (s₁, y₁) ∈ S; rw [hy₁]; exact hu₁
    have hyEq : y = y₁ := hproj_ss (mem_image_of_mem Prod.snd hu) (mem_image_of_mem Prod.snd hmem1)
    subst hyEq
    exact ⟨s.val, rfl⟩

/-- Corollary form of Lemma 1: any connected subset of `K` meeting two distinct leaves is dense. -/
theorem dense_of_isPreconnected_two_leaves {S : Set K} (hS : IsPreconnected S)
    {x₁ x₂ : Cantor} (hne : leaf x₁ ≠ leaf x₂)
    (h1 : (S ∩ leaf x₁).Nonempty) (h2 : (S ∩ leaf x₂).Nonempty) : Dense S := by
  by_contra hnd
  obtain ⟨y, hy⟩ := subset_leaf_of_isPreconnected_not_dense hS hnd
  obtain ⟨u₁, hu₁S, hu₁L⟩ := h1
  obtain ⟨u₂, hu₂S, hu₂L⟩ := h2
  have hleaf_eq : ∀ {a b : Cantor}, (leaf a ∩ leaf b).Nonempty → leaf a = leaf b := by
    rintro a b ⟨w, hw1, hw2⟩
    obtain ⟨z, t, _, rfl⟩ := exists_rep_Ico w
    obtain ⟨j₁, hj₁⟩ := (mem_leaf_iff_orbit a z _).mp hw1
    obtain ⟨j₂, hj₂⟩ := (mem_leaf_iff_orbit b z _).mp hw2
    ext v
    obtain ⟨w', t', _, rfl⟩ := exists_rep_Ico v
    rw [mem_leaf_iff_orbit, mem_leaf_iff_orbit]
    constructor
    · rintro ⟨k, rfl⟩
      refine ⟨j₂ - j₁ + k, ?_⟩
      rw [show j₂ - j₁ + k = j₂ + (-j₁ + k) from by ring, odometerPow_add, hj₂, ← hj₁,
        ← odometerPow_add, add_neg_cancel_left]
    · rintro ⟨k, rfl⟩
      refine ⟨j₁ - j₂ + k, ?_⟩
      rw [show j₁ - j₂ + k = j₁ + (-j₂ + k) from by ring, odometerPow_add, hj₁, ← hj₂,
        ← odometerPow_add, add_neg_cancel_left]
  have heq1 : leaf x₁ = leaf y := hleaf_eq ⟨u₁, hu₁L, hy hu₁S⟩
  have heq2 : leaf x₂ = leaf y := hleaf_eq ⟨u₂, hu₂L, hy hu₂S⟩
  exact hne (heq1.trans heq2.symm)

end TopologyByExample.PolishBiconnectedVL

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PolishBiconnectedVL.MarkedPoints
section _Consolidated_002

/-!
# Section 1b: Marked points `D`, admissible pairs of graphs, and Lemma 2

Formalises the second half of Section 1 of the construction of a Polish biconnected space without
a dispersion point under `V = L`:
* basic cylinders `cylinder w` in `Cantor` and dyadic rationals `Dyadic` in `(0, 1)`,
* the countable dense marked set `D = ⋃_{q ∈ 𝒟} D_q × {q}` with at most one point per leaf,
* admissible pairs of graphs `AdmissiblePair`, which meet every dense connected subset of `K`,
* Lemma 2 (`exists_mixing_point_avoiding`): for any countable family of admissible pairs of
  graphs, any finite `F ⊆ D`, and any nonconstant binary coloring of `D \ F`, the closures of the
  two color classes meet outside `F ∪ ⋃_i (J_i \ D)`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.PolishBiconnectedVL

/-! ### Basic cylinders in `Cantor` -/

/-- The basic clopen cylinder in `Cantor` determined by a finite prefix `w : List Bool`. -/
def cylinder (w : List Bool) : Set Cantor :=
  {x | ∀ i : Fin w.length, x i.val = w[i]}

theorem isClopen_cylinder (w : List Bool) : IsClopen (cylinder w) := by
  have hEq : cylinder w = ⋂ i : Fin w.length, (fun x : Cantor ↦ x i.val) ⁻¹' {w[i]} := by
    ext x; simp [cylinder]
  rw [hEq]
  refine ⟨isClosed_iInter fun i ↦ isClosed_singleton.preimage (continuous_apply i.val),
    isOpen_iInter_of_finite fun i ↦ (isOpen_discrete {w[i]}).preimage (continuous_apply i.val)⟩

theorem isOpen_cylinder (w : List Bool) : IsOpen (cylinder w) := (isClopen_cylinder w).2

theorem isClosed_cylinder (w : List Bool) : IsClosed (cylinder w) := (isClopen_cylinder w).1

/-- Embedding `Cantor` into `cylinder w` by prepending `w`. -/
def prependWord (w : List Bool) (y : Cantor) : Cantor :=
  fun n ↦ if h : n < w.length then w[n] else y (n - w.length)

theorem prependWord_mem_cylinder (w : List Bool) (y : Cantor) :
    prependWord w y ∈ cylinder w := fun i ↦ by
  simp only [prependWord, i.isLt, ↓reduceDIte]
  rfl

theorem prependWord_injective (w : List Bool) : Function.Injective (prependWord w) := by
  intro y₁ y₂ h
  funext k
  have hk := congrFun h (w.length + k)
  have hnot : ¬(w.length + k < w.length) := by omega
  simp only [prependWord, hnot, ↓reduceDIte, Nat.add_sub_cancel_left] at hk
  exact hk

theorem nonempty_cylinder (w : List Bool) : (cylinder w).Nonempty :=
  ⟨prependWord w (fun _ ↦ false), prependWord_mem_cylinder w _⟩

theorem uncountable_cylinder (w : List Bool) : ¬(cylinder w).Countable := by
  intro hcnt
  have : Countable (cylinder w) := hcnt.to_subtype
  have hC : Countable Cantor :=
    Function.Injective.countable
      (f := fun y : Cantor ↦ (⟨prependWord w y, prependWord_mem_cylinder w y⟩ : cylinder w))
      (fun y₁ y₂ h ↦ prependWord_injective w (congrArg Subtype.val h))
  obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
  obtain ⟨n, hn⟩ := hf (fun k ↦ !f k k)
  have hnn := congrFun hn n
  cases h : f n n <;> simp [h] at hnn

/-- Every open neighbourhood of `x` in `Cantor` contains `cylinder w` for some finite prefix `w`. -/
theorem exists_cylinder_subset_of_isOpen {U : Set Cantor} (hUo : IsOpen U) {x : Cantor}
    (hxU : x ∈ U) : ∃ w : List Bool, x ∈ cylinder w ∧ cylinder w ⊆ U := by
  obtain ⟨s, hsfin, T, hT, hsub⟩ :=
    Filter.mem_pi.mp ((nhds_pi (a := x)).symm ▸ hUo.mem_nhds hxU)
  let N := hsfin.toFinset.sup id + 1
  let w : List Bool := List.ofFn fun i : Fin N ↦ x i.val
  have hwlen : w.length = N := List.length_ofFn
  refine ⟨w, ?_, ?_⟩
  · intro i
    have hi : i.val < (List.ofFn fun j : Fin N ↦ x j.val).length := i.isLt
    change x i.val = (List.ofFn fun j : Fin N ↦ x j.val)[i.val]'hi
    rw [List.getElem_ofFn]
  · intro y hy
    apply hsub
    intro i hi
    have hiN : i < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) (hsfin.mem_toFinset.mpr hi))
    have hiw : i < w.length := hwlen.symm ▸ hiN
    have hyi : y i = x i := by
      have h1 : y i = (List.ofFn fun j : Fin N ↦ x j.val)[i]'hiw := hy ⟨i, hiw⟩
      rwa [List.getElem_ofFn] at h1
    change y i ∈ T i
    rw [hyi]
    exact mem_of_mem_nhds (hT i)

theorem cylinder_infinite (w : List Bool) : (cylinder w).Infinite := by
  intro hfin
  exact uncountable_cylinder w hfin.countable

/-! ### Dyadic rationals in `(0, 1)` -/

/-- The set `𝒟` of dyadic rationals in `(0, 1)`. -/
def Dyadic : Set ℝ :=
  {q | 0 < q ∧ q < 1 ∧ ∃ k m : ℕ, q = (m : ℝ) / 2 ^ k}

/-- Subtype of dyadic rationals in `(0, 1)`. -/
abbrev DyadicPt := ↥Dyadic

theorem countable_dyadic : Dyadic.Countable := by
  refine (Set.countable_range (fun p : ℕ × ℕ ↦ (p.2 : ℝ) / 2 ^ p.1)).mono ?_
  rintro q ⟨_, _, k, m, rfl⟩
  exact ⟨(k, m), rfl⟩

instance : Countable DyadicPt := countable_dyadic.to_subtype

theorem half_mem_dyadic : (1 / 2 : ℝ) ∈ Dyadic :=
  ⟨by norm_num, by norm_num, 1, 1, by norm_num⟩

instance : Nonempty DyadicPt := ⟨⟨1 / 2, half_mem_dyadic⟩⟩

theorem exists_dyadic_between {a b : ℝ} (ha : 0 ≤ a) (hb : b ≤ 1) (hab : a < b) :
    ∃ q : DyadicPt, a < q.val ∧ q.val < b := by
  obtain ⟨k, hk⟩ := exists_nat_gt (1 / (b - a))
  have h2k' : (k : ℝ) < (2 : ℝ) ^ k := by exact_mod_cast Nat.lt_two_pow_self (n := k)
  have h2k : (1 : ℝ) / (b - a) < (2 : ℝ) ^ k := hk.trans h2k'
  have hpos : (0 : ℝ) < 2 ^ k := by positivity
  have hba : 0 < b - a := sub_pos.mpr hab
  have hmul : 1 < (b - a) * 2 ^ k := by
    have := (mul_lt_mul_iff_of_pos_left hba).mpr h2k
    rwa [mul_div_cancel₀ _ hba.ne'] at this
  let m : ℕ := ⌊a * 2 ^ k⌋₊ + 1
  have hm_gt : a * 2 ^ k < m := by
    simpa only [m, Nat.cast_add, Nat.cast_one] using Nat.lt_floor_add_one (a * 2 ^ k)
  have hm_lt : (m : ℝ) < b * 2 ^ k := by
    have hfl : (⌊a * 2 ^ k⌋₊ : ℝ) ≤ a * 2 ^ k := Nat.floor_le (by positivity)
    simp only [m, Nat.cast_add, Nat.cast_one]
    linarith
  have hq_gt : a < (m : ℝ) / 2 ^ k := (lt_div_iff₀ hpos).mpr hm_gt
  have hq_lt : (m : ℝ) / 2 ^ k < b := (div_lt_iff₀ hpos).mpr hm_lt
  exact ⟨⟨(m : ℝ) / 2 ^ k, ⟨lt_of_le_of_lt ha hq_gt, lt_of_lt_of_le hq_lt hb, k, m, rfl⟩⟩,
    hq_gt, hq_lt⟩

/-! ### The marked set `D` with at most one point per leaf -/

/-- A fixed surjection `ℕ → DyadicPt × List Bool`. -/
def enumTask : ℕ → DyadicPt × List Bool :=
  (exists_surjective_nat (DyadicPt × List Bool)).choose

theorem enumTask_surjective : Function.Surjective enumTask :=
  (exists_surjective_nat (DyadicPt × List Bool)).choose_spec

/-- Helper: choose a point in `cylinder w` avoiding the `T`-orbits of a finite list `L`. -/
def chooseAvoiding (w : List Bool) (L : List Cantor) :
    {x : Cantor // x ∈ cylinder w ∧ ∀ y ∈ L, ∀ j : ℤ, odometerPow j y ≠ x} :=
  let forbidden : Set Cantor := ⋃ y ∈ L, ⋃ j : ℤ, {odometerPow j y}
  have hcnt : forbidden.Countable := by
    have hL : {y : Cantor | y ∈ L}.Countable := by
      induction L with
      | nil => simp
      | cons a t ih =>
        have : {y : Cantor | y ∈ a :: t} = insert a {y | y ∈ t} := by ext; simp
        rw [this]
        exact ih.insert a
    exact hL.biUnion fun _ _ ↦ Set.countable_iUnion fun _ ↦ Set.countable_singleton _
  have hne : (cylinder w \ forbidden).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
    exact uncountable_cylinder w (hcnt.mono hemp)
  ⟨hne.choose, hne.choose_spec.1, fun y hy j hEq ↦ hne.choose_spec.2
    (Set.mem_iUnion₂.mpr ⟨y, hy, Set.mem_iUnion.mpr ⟨j, hEq.symm⟩⟩)⟩

/-- The list `[pickPt 0, ..., pickPt (n - 1)]` built by structural recursion. -/
def pickPtList : ℕ → List Cantor
  | 0 => []
  | n + 1 => pickPtList n ++ [(chooseAvoiding (enumTask n).2 (pickPtList n)).val]

private theorem length_pickPtList (n : ℕ) : (pickPtList n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [pickPtList, ih]

/-- The `n`-th marked horizontal coordinate in `Cantor`. -/
def pickPt (n : ℕ) : Cantor :=
  (chooseAvoiding (enumTask n).2 (pickPtList n)).val

private theorem pickPt_mem_list {m n : ℕ} (h : m < n) : pickPt m ∈ pickPtList n := by
  induction n with
  | zero => omega
  | succ n ih =>
    simp only [pickPtList, List.mem_append, List.mem_singleton]
    rcases Nat.lt_succ_iff_lt_or_eq.mp h with hlt | rfl
    · exact Or.inl (ih hlt)
    · exact Or.inr rfl

private theorem pickPt_spec (n : ℕ) :
    pickPt n ∈ cylinder (enumTask n).2 ∧
      ∀ m < n, ∀ j : ℤ, odometerPow j (pickPt m) ≠ pickPt n := by
  have h := (chooseAvoiding (enumTask n).2 (pickPtList n)).property
  exact ⟨h.1, fun m hm j ↦ h.2 (pickPt m) (pickPt_mem_list hm) j⟩

theorem pickPt_mem_cylinder (n : ℕ) : pickPt n ∈ cylinder (enumTask n).2 :=
  (pickPt_spec n).1

theorem distinct_orbits_pickPt {m n : ℕ} (hmn : m ≠ n) (j : ℤ) :
    odometerPow j (pickPt m) ≠ pickPt n := by
  rcases lt_or_gt_of_ne hmn with hlt | hgt
  · exact (pickPt_spec n).2 m hlt j
  · intro hEq
    have hinv : odometerPow (-j) (pickPt n) = pickPt m := by
      rw [← hEq, ← odometerPow_add, add_neg_cancel, odometerPow_zero]
    exact (pickPt_spec m).2 n hgt (-j) hinv

/-- The height of the `n`-th marked point in `(0, 1)`. -/
def markedHeight (n : ℕ) : Set.Ioo (0 : ℝ) 1 :=
  ⟨(enumTask n).1.val, (enumTask n).1.property.1, (enumTask n).1.property.2.1⟩

/-- The `n`-th marked point in `K`. -/
def markedPt (n : ℕ) : K :=
  openChart (pickPt n, markedHeight n)

theorem markedPt_injective : Function.Injective markedPt := by
  intro m n hEq
  by_contra hne
  have hp := openChart_injective hEq
  have hx : pickPt m = pickPt n := congrArg Prod.fst hp
  exact distinct_orbits_pickPt hne 0 (by simpa using hx)

/-- The set `D_q ⊂ Cantor` of horizontal coordinates of marked points at height `q`. -/
def Dq (q : DyadicPt) : Set Cantor :=
  {x | ∃ n, (enumTask n).1 = q ∧ pickPt n = x}

/-- The countable dense marked set `D = ⋃_{q ∈ 𝒟} D_q × {q} ⊂ K`. -/
def D : Set K := range markedPt

theorem countable_D : D.Countable := Set.countable_range markedPt

theorem dense_Dq (q : DyadicPt) : Dense (Dq q) := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨w, -, hsub⟩ := exists_cylinder_subset_of_isOpen hUo hxU
  obtain ⟨n, hn⟩ := enumTask_surjective (q, w)
  refine ⟨pickPt n, hsub ?_, ⟨n, congrArg Prod.fst hn, rfl⟩⟩
  have hw := pickPt_mem_cylinder n
  rw [hn] at hw
  exact hw

theorem dense_D : Dense D := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨u, huU⟩
  -- Since `range openChart` is dense in `K` (it is the complement of `projCircle 0 ⁻¹' {0}`),
  -- `U` meets `range openChart`.
  have hpre : IsOpen ((fun p : PreK ↦ mkK p.1 p.2) ⁻¹' U) := hUo.preimage continuous_mkK
  obtain ⟨x, ⟨t, ht0, ht1le⟩, ht1, rfl⟩ := exists_rep_Ico u
  obtain ⟨V, W, hVo, hWo, hxV, htW, hVW⟩ := isOpen_prod_iff.mp hpre x ⟨t, ht0, ht1le⟩ huU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo ⟨t, ht0, ht1le⟩ htW
  let a := max 0 (t - ε / 2)
  let b := min 1 (t + ε / 2)
  have ha0 : 0 ≤ a := le_max_left _ _
  have hb1 : b ≤ 1 := min_le_left _ _
  have hab : a < b := by
    simp only [a, b]
    have h1 : (0 : ℝ) < 1 := by norm_num
    have h2 : 0 < t + ε / 2 := by linarith
    have h3 : t - ε / 2 < 1 := by linarith
    have h4 : t - ε / 2 < t + ε / 2 := by linarith
    exact max_lt (lt_min h1 h2) (lt_min h3 h4)
  obtain ⟨q, hqa, hqb⟩ := exists_dyadic_between ha0 hb1 hab
  obtain ⟨y, hyV, ⟨n, hnq, rfl⟩⟩ := (dense_iff_inter_open.mp (dense_Dq q)) V hVo ⟨x, hxV⟩
  have hqW : (⟨q.val, q.property.1.le, q.property.2.1.le⟩ : Set.Icc (0 : ℝ) 1) ∈ W := by
    apply hball
    change |q.val - t| < ε
    rw [abs_lt]
    have ha_ge : t - ε / 2 ≤ a := le_max_right _ _
    have hb_le : b ≤ t + ε / 2 := min_le_right _ _
    constructor <;> linarith
  have hmemU : markedPt n ∈ U := by
    have hqeq : (markedHeight n).val = q.val := by simp [markedHeight, hnq]
    have heq : markedPt n = mkK (pickPt n) ⟨q.val, q.property.1.le, q.property.2.1.le⟩ := by
      simp only [markedPt, openChart]
      congr 1; exact Subtype.ext hqeq
    rw [heq]
    exact hVW (show (pickPt n, ⟨q.val, q.property.1.le, q.property.2.1.le⟩) ∈ V ×ˢ W from
      ⟨hyV, hqW⟩)
  exact ⟨markedPt n, hmemU, mem_range_self n⟩

/-- Each leaf of `K` contains at most one point of `D`. -/
theorem leaf_inter_D_subsingleton (x : Cantor) : (leaf x ∩ D).Subsingleton := by
  rintro _ ⟨hL1, ⟨m, rfl⟩⟩ _ ⟨hL2, ⟨n, rfl⟩⟩
  obtain ⟨j₁, hj₁⟩ := (mem_leaf_iff_orbit x (pickPt m) _).mp hL1
  obtain ⟨j₂, hj₂⟩ := (mem_leaf_iff_orbit x (pickPt n) _).mp hL2
  have hmn : m = n := by
    by_contra hne
    have horb : odometerPow (j₂ - j₁) (pickPt m) = pickPt n := by
      rw [← hj₁, ← odometerPow_add, show j₁ + (j₂ - j₁) = j₂ from by ring, hj₂]
    exact distinct_orbits_pickPt hne (j₂ - j₁) horb
  subst hmn; rfl

theorem dense_D_sdiff_finite {F : Set K} (hF : F.Finite) : Dense (D \ F) := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  by_contra hemp
  rw [not_nonempty_iff_eq_empty] at hemp
  have hsub : U ∩ D ⊆ F := fun u ⟨huU, huD⟩ ↦ by
    by_contra huF
    have : u ∈ U ∩ (D \ F) := ⟨huU, huD, huF⟩
    rw [hemp] at this
    exact this
  have hfin : (U ∩ D).Finite := hF.subset hsub
  -- Pick `u ∈ U ∩ D`; removing the finite set `U ∩ D` from `U` leaves a nonempty open set!
  have hUD_ne : (U ∩ D).Nonempty := (dense_iff_inter_open.mp dense_D) U hUo hUne
  have hU_inf : U.Infinite := by
    intro hUfin
    obtain ⟨u, huU⟩ := hUne
    have hclosed : IsClosed (U \ {u}) := (hUfin.subset sdiff_subset).isClosed
    have hopen_u : IsOpen ({u} : Set K) := by
      have : ({u} : Set K) = U \ (U \ {u}) := by
        ext v; simp only [mem_singleton_iff, Set.mem_sdiff]
        exact ⟨fun h ↦ ⟨h ▸ huU, fun h2 ↦ h2.2 h⟩, fun ⟨hvU, hvnot⟩ ↦ by
          by_contra hne; exact hvnot ⟨hvU, hne⟩⟩
      rw [this]; exact hUo.sdiff hclosed
    obtain ⟨x, ⟨t, ht0, ht1le⟩, ht1, rfl⟩ := exists_rep_Ico u
    have hpre : IsOpen ((fun p : PreK ↦ mkK p.1 p.2) ⁻¹' {mkK x ⟨t, ht0, ht1le⟩}) :=
      hopen_u.preimage continuous_mkK
    obtain ⟨V, W, hVo, _, hxV, htW, hVW⟩ :=
      isOpen_prod_iff.mp hpre x ⟨t, ht0, ht1le⟩ rfl
    obtain ⟨w, -, hwV⟩ := exists_cylinder_subset_of_isOpen hVo hxV
    obtain ⟨y, hyw, hyne⟩ := (cylinder_infinite w).nontrivial.exists_ne x
    have hyEq : mkK y ⟨t, ht0, ht1le⟩ = mkK x ⟨t, ht0, ht1le⟩ :=
      hVW (show (y, ⟨t, ht0, ht1le⟩) ∈ V ×ˢ W from ⟨hwV hyw, htW⟩)
    have hrel := Quotient.exact hyEq
    rcases hrel with h' | ⟨h1, -, -⟩ | ⟨-, h1, -⟩
    · exact hyne (congrArg Prod.fst h')
    · exact ht1.ne h1
    · exact ht1.ne h1
  have hdiff_ne : (U \ (U ∩ D)).Nonempty := (hU_inf.sdiff hfin).nonempty
  have hdiff_open : IsOpen (U \ (U ∩ D)) := hUo.sdiff hfin.isClosed
  obtain ⟨v, ⟨hvU, hvnot⟩, hvD⟩ := (dense_iff_inter_open.mp dense_D) _ hdiff_open hdiff_ne
  exact hvnot ⟨hvU, hvD⟩

/-! ### Admissible pairs of graphs -/

/-- An admissible pair of graphs over a basic cylinder `U = cylinder word` in `Cantor`:
two continuous functions `g₀ < g₁ : U → (0, 1)` such that marked points are dense in each graph
and every unmarked point of either graph has irrational height. -/
structure AdmissiblePair where
  /-- Prefix defining the nonempty clopen cylinder `U = cylinder word`. -/
  word : List Bool
  /-- Lower graph function `g₀ : cylinder word → (0, 1)`. -/
  g₀ : cylinder word → Set.Ioo (0 : ℝ) 1
  /-- Upper graph function `g₁ : cylinder word → (0, 1)`. -/
  g₁ : cylinder word → Set.Ioo (0 : ℝ) 1
  /-- Continuity of `g₀`. -/
  cont₀ : Continuous g₀
  /-- Continuity of `g₁`. -/
  cont₁ : Continuous g₁
  /-- Strict ordering `g₀(x) < g₁(x)` on `cylinder word`. -/
  lt : ∀ x, (g₀ x).val < (g₁ x).val
  /-- Marked points are dense in the lower graph. -/
  dense₀ : Dense {x : cylinder word | openChart (x.val, g₀ x) ∈ D}
  /-- Marked points are dense in the upper graph. -/
  dense₁ : Dense {x : cylinder word | openChart (x.val, g₁ x) ∈ D}
  /-- Every unmarked point on either graph has irrational height. -/
  irrational_unmarked : ∀ x,
    (openChart (x.val, g₀ x) ∉ D → Irrational (g₀ x).val) ∧
    (openChart (x.val, g₁ x) ∉ D → Irrational (g₁ x).val)

namespace AdmissiblePair

/-- The lower graph `{(x, g₀(x)) : x ∈ U}` embedded in `K`. -/
def graph₀ (J : AdmissiblePair) : Set K :=
  range fun x : cylinder J.word ↦ openChart (x.val, J.g₀ x)

/-- The upper graph `{(x, g₁(x)) : x ∈ U}` embedded in `K`. -/
def graph₁ (J : AdmissiblePair) : Set K :=
  range fun x : cylinder J.word ↦ openChart (x.val, J.g₁ x)

/-- The union `J = graph₀ ∪ graph₁` in `K`. -/
def carrier (J : AdmissiblePair) : Set K := J.graph₀ ∪ J.graph₁

theorem isCompact_graph₀ (J : AdmissiblePair) : IsCompact J.graph₀ := by
  have : CompactSpace (cylinder J.word) :=
    isCompact_iff_compactSpace.mp (isClosed_cylinder J.word).isCompact
  exact isCompact_range (continuous_openChart.comp (continuous_subtypeVal.prodMk J.cont₀))

theorem isCompact_graph₁ (J : AdmissiblePair) : IsCompact J.graph₁ := by
  have : CompactSpace (cylinder J.word) :=
    isCompact_iff_compactSpace.mp (isClosed_cylinder J.word).isCompact
  exact isCompact_range (continuous_openChart.comp (continuous_subtypeVal.prodMk J.cont₁))

/-- Every dense connected subset of `K` meets `J.carrier`. -/
theorem dense_connected_meets (J : AdmissiblePair) {S : Set K}
    (hS : IsPreconnected S) (hd : Dense S) : (S ∩ J.carrier).Nonempty := by
  let Wpre : Set (Cantor × Set.Ioo (0 : ℝ) 1) :=
    {p | ∃ hx : p.1 ∈ cylinder J.word, (J.g₀ ⟨p.1, hx⟩).val < p.2.val ∧
      p.2.val < (J.g₁ ⟨p.1, hx⟩).val}
  let W : Set K := openChart '' Wpre
  have hWpre_open : IsOpen Wpre := by
    rw [isOpen_iff_mem_nhds]
    rintro ⟨x, ⟨t, ht0, ht1⟩⟩ ⟨hx, hlt0, hlt1⟩
    have hcont0 : ContinuousAt (fun z : cylinder J.word ↦ (J.g₀ z).val) ⟨x, hx⟩ :=
      (continuous_subtypeVal.comp J.cont₀).continuousAt
    have hcont1 : ContinuousAt (fun z : cylinder J.word ↦ (J.g₁ z).val) ⟨x, hx⟩ :=
      (continuous_subtypeVal.comp J.cont₁).continuousAt
    let m₀ := ((J.g₀ ⟨x, hx⟩).val + t) / 2
    let m₁ := (t + (J.g₁ ⟨x, hx⟩).val) / 2
    have hm₀ : (J.g₀ ⟨x, hx⟩).val < m₀ ∧ m₀ < t := by
      simp only [m₀]; exact ⟨by linarith, by linarith⟩
    have hm₁ : t < m₁ ∧ m₁ < (J.g₁ ⟨x, hx⟩).val := by
      simp only [m₁]; exact ⟨by linarith, by linarith⟩
    have hV0 := hcont0.eventually (Iio_mem_nhds hm₀.1)
    have hV1 := hcont1.eventually (Ioi_mem_nhds hm₁.2)
    obtain ⟨U₀, hU₀sub, hU₀o, hxU₀⟩ := mem_nhds_iff.mp (hV0.and hV1)
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hU₀o
    let V' := V ∩ cylinder J.word
    have hV'o : IsOpen V' := hVo.inter (isOpen_cylinder J.word)
    have hxV' : x ∈ V' := ⟨by
      have : (⟨x, hx⟩ : cylinder J.word) ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hxU₀
      exact this, hx⟩
    have hnhd : V' ×ˢ (Subtype.val ⁻¹' Ioo m₀ m₁) ∈ 𝓝 (x, (⟨t, ht0, ht1⟩ : Set.Ioo (0 : ℝ) 1)) :=
      prod_mem_nhds (hV'o.mem_nhds hxV')
        ((isOpen_Ioo.preimage continuous_subtypeVal).mem_nhds ⟨hm₀.2, hm₁.1⟩)
    refine Filter.mem_of_superset hnhd ?_
    rintro ⟨y, ⟨s, hs0, hs1⟩⟩ ⟨⟨hyV, hycyl⟩, hsm₀, hsm₁⟩
    have hpair := hU₀sub (hVeq ▸ (show (⟨y, hycyl⟩ : cylinder J.word) ∈ Subtype.val ⁻¹' V from hyV))
    exact ⟨hycyl, hpair.1.trans hsm₀, hsm₁.trans hpair.2⟩
  have hWopen : IsOpen W := isOpenEmbedding_openChart.isOpenMap Wpre hWpre_open
  have hWne : W.Nonempty := by
    obtain ⟨x, hx⟩ := nonempty_cylinder J.word
    let t := ((J.g₀ ⟨x, hx⟩).val + (J.g₁ ⟨x, hx⟩).val) / 2
    have hlt := J.lt ⟨x, hx⟩
    have ht0 : 0 < t := by
      simp only [t]; linarith [(J.g₀ ⟨x, hx⟩).property.1, (J.g₁ ⟨x, hx⟩).property.1]
    have ht1 : t < 1 := by
      simp only [t]; linarith [(J.g₀ ⟨x, hx⟩).property.2, (J.g₁ ⟨x, hx⟩).property.2]
    exact ⟨openChart (x, ⟨t, ht0, ht1⟩), (x, ⟨t, ht0, ht1⟩),
      ⟨hx, by simp only [t]; linarith, by simp only [t]; linarith⟩, rfl⟩
  let Wbar : Set K := W ∪ J.carrier
  have hWbar_closed : IsClosed Wbar := by
    let f : cylinder J.word × Set.Icc (0 : ℝ) 1 → K := fun ⟨x, ⟨r, hr0, hr1⟩⟩ ↦
      let t := (1 - r) * (J.g₀ x).val + r * (J.g₁ x).val
      have ht0 : 0 < t := by
        have h0 := (J.g₀ x).property.1
        have h1 := (J.g₁ x).property.1
        simp only [t]
        rcases eq_or_lt_of_le hr0 with rfl | hr0'
        · linarith
        · nlinarith
      have ht1 : t < 1 := by
        have h0 := (J.g₀ x).property.2
        have h1 := (J.g₁ x).property.2
        simp only [t]
        rcases eq_or_lt_of_le hr0 with rfl | hr0'
        · linarith
        · nlinarith
      openChart (x.val, ⟨t, ht0, ht1⟩)
    have hf_cont : Continuous f := by
      have hlin : Continuous (fun p : cylinder J.word × Set.Icc (0 : ℝ) 1 ↦
          (1 - p.2.val) * (J.g₀ p.1).val + p.2.val * (J.g₁ p.1).val) :=
        ((continuous_const.sub (continuous_subtypeVal.comp continuous_snd)).mul
          ((continuous_subtypeVal.comp J.cont₀).comp continuous_fst)).add
          ((continuous_subtypeVal.comp continuous_snd).mul
            ((continuous_subtypeVal.comp J.cont₁).comp continuous_fst))
      exact continuous_openChart.comp
        ((continuous_subtypeVal.comp continuous_fst).prodMk (hlin.subtype_mk _))
    have : CompactSpace (cylinder J.word) :=
      isCompact_iff_compactSpace.mp (isClosed_cylinder J.word).isCompact
    have hrange : range f = Wbar := by
      ext u
      constructor
      · rintro ⟨⟨x, ⟨r, hr0, hr1⟩⟩, rfl⟩
        rcases eq_or_lt_of_le hr0 with rfl | hrpos
        · exact Or.inr (Or.inl ⟨x, by simp [f]⟩)
        · rcases eq_or_lt_of_le hr1 with rfl | hrlt
          · exact Or.inr (Or.inr ⟨x, by simp [f]⟩)
          · left
            refine ⟨(x.val, _), ⟨x.property, ?_, ?_⟩, rfl⟩
            · have := J.lt x; nlinarith
            · have := J.lt x; nlinarith
      · rintro (⟨⟨x, ⟨t, ht0, ht1⟩⟩, ⟨hx, hlt0, hlt1⟩, rfl⟩ | ⟨x, rfl⟩ | ⟨x, rfl⟩)
        · let r := (t - (J.g₀ ⟨x, hx⟩).val) / ((J.g₁ ⟨x, hx⟩).val - (J.g₀ ⟨x, hx⟩).val)
          have hden : 0 < (J.g₁ ⟨x, hx⟩).val - (J.g₀ ⟨x, hx⟩).val := sub_pos.mpr (J.lt ⟨x, hx⟩)
          have hr0 : 0 ≤ r := div_nonneg (by linarith) hden.le
          have hr1 : r ≤ 1 := (div_le_one hden).mpr (by linarith)
          refine ⟨(⟨x, hx⟩, ⟨r, hr0, hr1⟩), ?_⟩
          simp only [f, openChart]
          congr 2; simp only [r]; field_simp [hden.ne']; ring
        · exact ⟨(x, ⟨0, le_refl 0, by norm_num⟩), by simp [f]⟩
        · exact ⟨(x, ⟨1, by norm_num, le_refl 1⟩), by simp [f]⟩
    rw [← hrange]
    exact (isCompact_range hf_cont).isClosed
  have hExt_open : IsOpen Wbarᶜ := hWbar_closed.isOpen_compl
  have hExt_ne : Wbarᶜ.Nonempty := by
    refine ⟨mkK (fun _ ↦ false) ⟨0, by norm_num⟩, ?_⟩
    have hnotChart : mkK (fun _ ↦ false) ⟨0, by norm_num⟩ ∉ range openChart := by
      rw [range_openChart]
      intro hmem
      apply hmem
      change mkC 0 ((res 0 (fun _ ↦ false) : ℝ) + 0) = (0 : AddCircle (1 : ℝ))
      simp [res_zero]; rfl
    rintro (⟨p, -, hp⟩ | ⟨x, hx⟩ | ⟨x, hx⟩)
    · exact hnotChart ⟨p, hp⟩
    · exact hnotChart ⟨_, hx⟩
    · exact hnotChart ⟨_, hx⟩
  -- If `S ∩ J.carrier = ∅`, then `W` and `Wbarᶜ` separate `S`, contradicting `IsPreconnected S`.
  by_contra hemp
  rw [not_nonempty_iff_eq_empty] at hemp
  have hcov : S ⊆ W ∪ Wbarᶜ := fun u huS ↦ by
    by_cases huW : u ∈ W
    · exact Or.inl huW
    · right
      rintro (huW' | huJ)
      · exact huW huW'
      · have : u ∈ S ∩ J.carrier := ⟨huS, huJ⟩
        rw [hemp] at this; exact this
  have hSW : (S ∩ W).Nonempty := by
    obtain ⟨u, huW, huS⟩ := (dense_iff_inter_open.mp hd) W hWopen hWne
    exact ⟨u, huS, huW⟩
  have hSE : (S ∩ Wbarᶜ).Nonempty := by
    obtain ⟨u, huE, huS⟩ := (dense_iff_inter_open.mp hd) Wbarᶜ hExt_open hExt_ne
    exact ⟨u, huS, huE⟩
  obtain ⟨u, -, huW, huE⟩ := hS W Wbarᶜ hWopen hExt_open hcov hSW hSE
  exact huE (Or.inl huW)

end AdmissiblePair

/-! ### Lemma 2 (`mix`): Avoiding a countable family of admissible pairs of graphs -/

/-- **Lemma 2 (`mix`):** Given a countable family `(J_i)` of admissible pairs of graphs, a finite
set `F ⊆ D`, and a binary coloring `c : D → Bool` that is nonconstant on `D \ F`, there is a
point `k ∈ closure (D₀) ∩ closure (D₁)` outside `F ∪ ⋃_i (J_i \ D)`. -/
theorem exists_mixing_point_avoiding (J : ℕ → AdmissiblePair) {F : Set K} (hF : F.Finite)
    (c : D → Bool)
    (h0 : ∃ d : D, d.val ∉ F ∧ c d = false)
    (h1 : ∃ d : D, d.val ∉ F ∧ c d = true) :
    let C0 : Set K := {u | ∃ h : u ∈ D, u ∉ F ∧ c ⟨u, h⟩ = false}
    let C1 : Set K := {u | ∃ h : u ∈ D, u ∉ F ∧ c ⟨u, h⟩ = true}
    ∃ k ∈ closure C0 ∩ closure C1, k ∉ F ∧ ∀ i, k ∉ (J i).carrier \ D := by
  intro C0 C1
  let H : Set K := closure C0 ∩ closure C1
  by_cases hHD : (H ∩ (D \ F)).Nonempty
  · obtain ⟨k, hkH, hkD, hkF⟩ := hHD
    exact ⟨k, hkH, hkF, fun _ h ↦ h.2 hkD⟩
  · -- Then `H ∩ D ⊆ F`, and `K \ closure C1` and `K \ closure C0` are disjoint nonempty open sets
    -- whose union is `K \ H`.
    have hH_sub_F : H ∩ D ⊆ F := fun u ⟨huH, huD⟩ ↦ by
      by_contra huF
      exact hHD ⟨u, huH, huD, huF⟩
    have hcov : closure C0 ∪ closure C1 = univ := by
      have hDsub : D \ F ⊆ C0 ∪ C1 := fun u ⟨huD, huF⟩ ↦ by
        cases hc : c ⟨u, huD⟩
        · exact Or.inl ⟨huD, huF, hc⟩
        · exact Or.inr ⟨huD, huF, hc⟩
      rw [← closure_union]
      have hden := (dense_D_sdiff_finite hF).mono hDsub
      exact hden.closure_eq
    let U0 : Set K := (closure C1)ᶜ
    let U1 : Set K := (closure C0)ᶜ
    have hU0_open : IsOpen U0 := isClosed_closure.isOpen_compl
    have hU1_open : IsOpen U1 := isClosed_closure.isOpen_compl
    have hU0_ne : U0.Nonempty := by
      obtain ⟨⟨d, hdD⟩, hdF, hdc⟩ := h0
      refine ⟨d, fun hd1 ↦ ?_⟩
      have hd0 : d ∈ closure C0 := subset_closure ⟨hdD, hdF, hdc⟩
      exact hdF (hH_sub_F ⟨⟨hd0, hd1⟩, hdD⟩)
    have hU1_ne : U1.Nonempty := by
      obtain ⟨⟨d, hdD⟩, hdF, hdc⟩ := h1
      refine ⟨d, fun hd0 ↦ ?_⟩
      have hd1 : d ∈ closure C1 := subset_closure ⟨hdD, hdF, hdc⟩
      exact hdF (hH_sub_F ⟨⟨hd0, hd1⟩, hdD⟩)
    -- Every leaf meets `H`.
    have hleaf_meets_H : ∀ x : Cantor, (leaf x ∩ H).Nonempty := fun x ↦ by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have hLcov : leaf x ⊆ U0 ∪ U1 := fun u huL ↦ by
        by_contra hnot
        have hu0 : u ∈ closure C0 := by by_contra h; exact hnot (Or.inr h)
        have hu1 : u ∈ closure C1 := by by_contra h; exact hnot (Or.inl h)
        have : u ∈ leaf x ∩ H := ⟨huL, hu0, hu1⟩
        rw [hemp] at this; exact this
      have hLU0 : (leaf x ∩ U0).Nonempty := by
        obtain ⟨u, huU, huL⟩ := (dense_iff_inter_open.mp (dense_leaf x)) U0 hU0_open hU0_ne
        exact ⟨u, huL, huU⟩
      have hLU1 : (leaf x ∩ U1).Nonempty := by
        obtain ⟨u, huU, huL⟩ := (dense_iff_inter_open.mp (dense_leaf x)) U1 hU1_open hU1_ne
        exact ⟨u, huL, huU⟩
      obtain ⟨u, -, hu0, hu1⟩ := isPreconnected_leaf x U0 U1 hU0_open hU1_open hLcov hLU0 hLU1
      have : u ∈ closure C0 ∪ closure C1 := hcov ▸ mem_univ u
      rcases this with h | h
      · exact hu1 h
      · exact hu0 h
    -- For each graph `g` of `J i`, the horizontal projection of `graph ∩ H` is closed and nowhere
    -- dense in `Cantor`.
    have hclosed_nwd_graph : ∀ (w : List Bool) (g : cylinder w → Set.Ioo (0 : ℝ) 1),
        Continuous g → Dense {x : cylinder w | openChart (x.val, g x) ∈ D} →
        let P : Set Cantor := {x | ∃ hx : x ∈ cylinder w, openChart (x, g ⟨x, hx⟩) ∈ H}
        IsClosed P ∧ interior P = ∅ := by
      intro w g hg hden P
      have hH_closed : IsClosed H := isClosed_closure.inter isClosed_closure
      have hP_closed : IsClosed P := by
        let f : cylinder w → K := fun x ↦ openChart (x.val, g x)
        have hf : Continuous f := continuous_openChart.comp (continuous_subtypeVal.prodMk hg)
        have : CompactSpace (cylinder w) :=
          isCompact_iff_compactSpace.mp (isClosed_cylinder w).isCompact
        have hEq : P = Subtype.val '' (f ⁻¹' H) := by
          ext x
          simp only [P, mem_ofPred_eq, mem_image, mem_preimage, f, Subtype.exists]
          exact ⟨fun ⟨hx, hH⟩ ↦ ⟨x, hx, hH, rfl⟩, fun ⟨_, hx, hH, rfl⟩ ↦ ⟨hx, hH⟩⟩
        rw [hEq]
        exact ((hH_closed.preimage hf).isCompact.image continuous_subtypeVal).isClosed
      refine ⟨hP_closed, ?_⟩
      by_contra hne
      obtain ⟨x₀, hx₀⟩ := ne_empty_iff_nonempty.mp hne
      obtain ⟨v, -, hsub⟩ := exists_cylinder_subset_of_isOpen isOpen_interior hx₀
      have hv_sub_P : cylinder v ⊆ P := hsub.trans interior_subset
      -- Every `x ∈ cylinder v` lies in `cylinder w`, and
      -- `{x ∈ cylinder v | openChart (x, g x) ∈ D}` is infinite, contradicting `H ∩ D ⊆ F`.
      have hV_sub_W : cylinder v ⊆ cylinder w := fun x hx ↦ (hv_sub_P hx).1
      let Vsub : Set (cylinder w) := Subtype.val ⁻¹' cylinder v
      have hVsub_open : IsOpen Vsub := (isOpen_cylinder v).preimage continuous_subtypeVal
      have hVsub_inf : Vsub.Infinite := by
        intro hfin
        have hEq : cylinder v = Subtype.val '' Vsub := by
          ext x
          simp only [Vsub, mem_image, mem_preimage, Subtype.exists]
          exact ⟨fun hx ↦ ⟨x, hV_sub_W hx, hx, rfl⟩, fun ⟨_, _, hx, rfl⟩ ↦ hx⟩
        exact cylinder_infinite v (hEq ▸ hfin.image Subtype.val)
      have hVD_fin : (Vsub ∩ {x : cylinder w | openChart (x.val, g x) ∈ D}).Finite := by
        refine (hF.preimage (f := fun x : cylinder w ↦ openChart (x.val, g x)) ?_).subset ?_
        · intro a _ b _ hEq
          exact Subtype.ext (congrArg Prod.fst (openChart_injective hEq))
        · intro x ⟨hxV, hxD⟩
          exact hH_sub_F ⟨(hv_sub_P hxV).2, hxD⟩
      have hdiff_ne :
          (Vsub \ (Vsub ∩ {x : cylinder w | openChart (x.val, g x) ∈ D})).Nonempty :=
        (hVsub_inf.sdiff hVD_fin).nonempty
      have hdiff_open :
          IsOpen (Vsub \ (Vsub ∩ {x : cylinder w | openChart (x.val, g x) ∈ D})) :=
        hVsub_open.sdiff hVD_fin.isClosed
      obtain ⟨z, ⟨hzV, hznot⟩, hzD⟩ := (dense_iff_inter_open.mp hden) _ hdiff_open hdiff_ne
      exact hznot ⟨hzV, hzD⟩
    -- Collect all closed nowhere dense sets to avoid in `Cantor`:
    -- horizontal coordinates of `F`, and `T^j`-translates of graph projections `P₀ i, P₁ i`.
    let PF : Set Cantor := {x | ∃ t : Set.Icc (0 : ℝ) 1, mkK x t ∈ F}
    have hPF_fin : PF.Finite := by
      -- Each point `u ∈ F` has at most 2 preimage horizontal coordinates (`t = 0` or `t = 1`).
      have hsub : PF ⊆ ⋃ u ∈ F, {x | ∃ t : Set.Icc (0 : ℝ) 1, mkK x t = u} := by
        intro x ⟨t, ht⟩
        exact mem_biUnion ht ⟨t, rfl⟩
      refine (hF.biUnion fun u _ ↦ ?_).subset hsub
      obtain ⟨y, ⟨s, hs0, hs1le⟩, hs1, rfl⟩ := exists_rep_Ico u
      refine (Set.finite_singleton y |>.union (Set.finite_singleton (subOne y))).subset ?_
      rintro x ⟨t, ht⟩
      have hrel := Quotient.exact ht
      rcases hrel with h' | ⟨_, _, hy⟩ | ⟨_, hs1', _⟩
      · exact Or.inl (congrArg Prod.fst h')
      · change y = addOne x at hy
        exact Or.inr (by rw [hy, subOne_addOne]; rfl)
      · exact False.elim (hs1.ne hs1')
    let bad0 (i : ℕ) : Set Cantor :=
      {x | ∃ hx : x ∈ cylinder (J i).word, openChart (x, (J i).g₀ ⟨x, hx⟩) ∈ H}
    let bad1 (i : ℕ) : Set Cantor :=
      {x | ∃ hx : x ∈ cylinder (J i).word, openChart (x, (J i).g₁ ⟨x, hx⟩) ∈ H}
    have hdense_compl_trans : ∀ {P : Set Cantor}, IsClosed P → interior P = ∅ → ∀ j : ℤ,
        IsOpen (odometerPow j '' P)ᶜ ∧ Dense (odometerPow j '' P)ᶜ := by
      intro P hPc hPint j
      have hcl : IsClosed (odometerPow j '' P) :=
        (odometerPow j).isClosedMap P hPc
      refine ⟨hcl.isOpen_compl, ?_⟩
      rw [dense_iff_closure_eq, closure_compl]
      have hint : interior (odometerPow j '' P) = odometerPow j '' interior P :=
        ((odometerPow j).image_interior P).symm
      rw [hint, hPint, image_empty, compl_empty]
    have hPF_nwd : IsClosed PF ∧ interior PF = ∅ := by
      refine ⟨hPF_fin.isClosed, ?_⟩
      by_contra hne
      obtain ⟨x₀, hx₀⟩ := ne_empty_iff_nonempty.mp hne
      obtain ⟨v, -, hv⟩ := exists_cylinder_subset_of_isOpen isOpen_interior hx₀
      exact cylinder_infinite v (hPF_fin.subset (hv.trans interior_subset))
    -- Indexed countable family of open dense sets in `Cantor`.
    let ι := ℤ ⊕ (ℕ × ℤ) ⊕ (ℕ × ℤ)
    let U : ι → Set Cantor
      | Sum.inl j => (odometerPow j '' PF)ᶜ
      | Sum.inr (Sum.inl (i, j)) => (odometerPow j '' bad0 i)ᶜ
      | Sum.inr (Sum.inr (i, j)) => (odometerPow j '' bad1 i)ᶜ
    have hUo : ∀ a : ι, IsOpen (U a) := by
      rintro (j | ⟨i, j⟩ | ⟨i, j⟩)
      · exact (hdense_compl_trans hPF_nwd.1 hPF_nwd.2 j).1
      · have h := hclosed_nwd_graph (J i).word (J i).g₀ (J i).cont₀ (J i).dense₀
        exact (hdense_compl_trans h.1 h.2 j).1
      · have h := hclosed_nwd_graph (J i).word (J i).g₁ (J i).cont₁ (J i).dense₁
        exact (hdense_compl_trans h.1 h.2 j).1
    have hUd : ∀ a : ι, Dense (U a) := by
      rintro (j | ⟨i, j⟩ | ⟨i, j⟩)
      · exact (hdense_compl_trans hPF_nwd.1 hPF_nwd.2 j).2
      · have h := hclosed_nwd_graph (J i).word (J i).g₀ (J i).cont₀ (J i).dense₀
        exact (hdense_compl_trans h.1 h.2 j).2
      · have h := hclosed_nwd_graph (J i).word (J i).g₁ (J i).cont₁ (J i).dense₁
        exact (hdense_compl_trans h.1 h.2 j).2
    have hden_inter : Dense (⋂ a : ι, U a) := dense_iInter_of_isOpen hUo hUd
    obtain ⟨x, hx⟩ := hden_inter.nonempty
    simp only [mem_iInter] at hx
    obtain ⟨k, hkL, hkH⟩ := hleaf_meets_H x
    refine ⟨k, hkH, ?_, ?_⟩
    · intro hkF
      obtain ⟨y, t, _, rfl⟩ := exists_rep_Ico k
      obtain ⟨j, hj⟩ := (mem_leaf_iff_orbit x y t).mp hkL
      have hyPF : y ∈ PF := ⟨t, hkF⟩
      have hxbad : x ∈ odometerPow (-j) '' PF :=
        ⟨y, hyPF, by rw [← hj, ← odometerPow_add, add_neg_cancel, odometerPow_zero]⟩
      exact hx (Sum.inl (-j)) hxbad
    · intro i ⟨hkJ, _⟩
      rcases hkJ with ⟨⟨y, hyw⟩, rfl⟩ | ⟨⟨y, hyw⟩, rfl⟩
      · obtain ⟨j, hj⟩ := (mem_leaf_iff_orbit x y _).mp hkL
        have hybad : y ∈ bad0 i := ⟨hyw, hkH⟩
        have hxbad : x ∈ odometerPow (-j) '' bad0 i :=
          ⟨y, hybad, by rw [← hj, ← odometerPow_add, add_neg_cancel, odometerPow_zero]⟩
        exact hx (Sum.inr (Sum.inl (i, -j))) hxbad
      · obtain ⟨j, hj⟩ := (mem_leaf_iff_orbit x y _).mp hkL
        have hybad : y ∈ bad1 i := ⟨hyw, hkH⟩
        have hxbad : x ∈ odometerPow (-j) '' bad1 i :=
          ⟨y, hybad, by rw [← hj, ← odometerPow_add, add_neg_cancel, odometerPow_zero]⟩
        exact hx (Sum.inr (Sum.inr (i, -j))) hxbad

end TopologyByExample.PolishBiconnectedVL

end

end _Consolidated_002
