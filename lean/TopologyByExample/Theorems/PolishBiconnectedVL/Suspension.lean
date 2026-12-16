/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Logic.Encodable.Pi
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Order.Bounds.Basic
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Order.Interval.Set.IsoIoo
public import Mathlib.Order.SuccPred.Basic
public import Mathlib.Order.WellFounded
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Connected.Clopen
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.MonotoneContinuity
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.UrysohnsLemma

/-!
# `TopologyByExample.Theorems.PolishBiconnectedVL.Suspension`

Split from `TopologyByExample/Theorems/SparseTwin004.lean` for faster parallel builds.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PolishBiconnectedVL.Suspension
section _Consolidated_007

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
end _Consolidated_007

