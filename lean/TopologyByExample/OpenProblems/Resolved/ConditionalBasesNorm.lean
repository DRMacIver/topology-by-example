/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ConditionalBasesFamilies
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-!
# Block estimates for a conditional sequence in a supremum norm

This is a block variant of the argument of J. López-Abad and S. Todorcevic,
*Positional graphs and conditional structure of weakly null sequences*, §§4–5.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Positional


open Finset
open scoped ENNReal

variable {I : Type} [DecidableEq I] (P : Paint I)

/-- The norming coordinates are completed special families. -/
abbrev Coord := {T : Finset (Block I) // Special P T.card T}

/-- The ambient real Banach space. -/
abbrev Space := lp (fun _ : Coord P => ℝ) ∞

/-- Radius in real arithmetic. -/
def r (n : ℕ) : ℝ := radius n

/-- Radii dominate their labels. -/
theorem label_lt (n : ℕ) : (n : ℝ) < r n := by
  unfold r radius
  exact_mod_cast (Nat.lt_succ_self n).trans_le
    ((Nat.self_le_factorial _).trans (Nat.le_self_pow (by decide) _))

/-- All scales have positive radius. -/
theorem r_pos (n : ℕ) : 0 < r n := (Nat.cast_nonneg n).trans_lt (label_lt n)

private theorem spread {k d m n : ℕ} (km : k ≤ m) (dn : d ≤ n) (mn : m < n) :
    (k : ℝ) * d * r m ≤ r n := by
  unfold r radius
  have f := Nat.factorial_le (show m + 1 ≤ n from mn)
  have h : k * d ≤ (n + 1) ^ 2 := by
    rw [sq]
    exact Nat.mul_le_mul (by omega) (by omega)
  have h' := Nat.mul_le_mul h (Nat.pow_le_pow_left f 2)
  rw [← mul_pow, ← Nat.factorial_succ] at h'
  exact_mod_cast h'

/-- The contribution of one block to a coordinate. -/
def weight (B : Block I) (x : I) : ℝ :=
  if x ∈ B.2 then 1 / r B.1 else 0

private theorem value {T : Finset (Block I)} (t : Special P T.card T) {A : Block I}
    (ha : A ∈ T) {x : I} (hx : x ∈ A.2) :
    ∑ B ∈ T, weight B x = 1 / r A.1 := by
  rw [sum_eq_single_of_mem A ha, weight, ite_eq_left hx]
  exact fun B hb ne => ite_eq_right fun h => disjoint_left.mp (t.apart _ hb _ ha ne) h hx

/-- Unit vectors viewed as bounded functions on the norming coordinates. -/
def vector (x : I) : Space P :=
  ⟨fun T => ∑ B ∈ T.val, weight B x, memℓp_infty ⟨1, by
    rintro _ ⟨T, rfl⟩
    simp only [Real.norm_eq_abs]
    by_cases h : ∃ B ∈ T.val, x ∈ B.2
    · obtain ⟨B, hb, hx⟩ := h
      rw [value P T.property hb hx, abs_of_pos (by exact one_div_pos.mpr (r_pos _))]
      have ge : 1 ≤ r B.1 := by
        have p := r_pos B.1
        unfold r at *
        exact_mod_cast (show 1 ≤ radius B.1 from by exact_mod_cast p)
      exact (div_le_iff₀ (r_pos _)).2 (by simpa)
    · push Not at h
      rw [sum_eq_zero (f := fun B => weight B x) (fun B hb => ite_eq_right (h B hb))]
      simp
    ⟩⟩

/-- Every vector is seen at a one-block coordinate. -/
theorem vector_ne [Infinite I] (x : I) : vector P x ≠ 0 := by
  obtain ⟨A, hx, hA⟩ := single P x
  let T : Coord P := ⟨{A}, by simpa using hA⟩
  have h : vector P x T = 1 / r A.1 := value P T.property (mem_singleton_self _) hx
  intro e
  rw [e] at h
  exact (one_div_pos.mpr (r_pos A.1)).ne' h.symm

/-- A signed normalized sum on a single block. -/
def test (A : Block I) (u : I → ℝ) : Space P :=
  ∑ x ∈ A.2, (u x / r A.1) • vector P x

/-- Evaluation of the test on a constituent block of a coordinate. -/
def interaction (A B : Block I) (u : I → ℝ) : ℝ :=
  ∑ x ∈ A.2, u x / r A.1 * weight B x

/-- A coordinate is a sum of block interactions. -/
theorem test_apply (A : Block I) (u : I → ℝ) (T : Coord P) :
    test P A u T = ∑ B ∈ T.val, interaction A B u := by
  change lp.evalₗ (𝕜 := ℝ) (fun _ : Coord P => ℝ) ∞ T (test P A u) = _
  rw [test, map_sum]
  simp only [map_smul, smul_eq_mul]
  change ∑ x ∈ A.2, u x / r A.1 * (∑ B ∈ T.val, weight B x) = _
  simp only [mul_sum, interaction]
  rw [sum_comm]

private theorem estimate {A B : Block I} {u : I → ℝ} (hu : ∀ x, |u x| ≤ 1) :
    |interaction A B u| ≤ ((A.2 ∩ B.2).card : ℝ) / (r A.1 * r B.1) := by
  have eq : interaction A B u = ∑ x ∈ A.2 ∩ B.2, u x / (r A.1 * r B.1) := by
    rw [← filter_mem_eq_inter, sum_filter]
    refine sum_congr rfl fun x _ => ?_
    by_cases h : x ∈ B.2 <;> simp [weight, h, div_eq_mul_inv, mul_assoc, mul_comm]
  rw [eq]
  have p := mul_pos (r_pos A.1) (r_pos B.1)
  refine (abs_sum_le_sum_abs ..).trans ?_
  calc
    _ ≤ ∑ _x ∈ A.2 ∩ B.2, 1 / (r A.1 * r B.1) := by
      refine sum_le_sum fun x _ => ?_
      rw [abs_div, abs_of_pos p]
      exact div_le_div_of_nonneg_right (hu x) p.le
    _ = _ := by rw [sum_const, nsmul_eq_mul, mul_one_div]

omit [DecidableEq I] in
private theorem size_real {A : Block I} (h : A.2.card = 2 * radius A.1 ^ 2) :
    (A.2.card : ℝ) = 2 * r A.1 ^ 2 := by rw [h]; simp [r]

private theorem unequal {A B : Block I} {u : I → ℝ} (hu : ∀ x, |u x| ≤ 1)
    (sa : A.2.card = 2 * radius A.1 ^ 2) (sb : B.2.card = 2 * radius B.1 ^ 2)
    {k d : ℕ} (kp : 0 < k) (dp : 0 < d) (ka : k ≤ A.1) (db : d ≤ B.1)
    (ne : A.1 ≠ B.1) : |interaction A B u| ≤ 2 / k / d := by
  apply (estimate hu).trans
  have a := r_pos A.1
  have b := r_pos B.1
  rcases ne.lt_or_gt with l | l
  · have card : ((A.2 ∩ B.2).card : ℝ) ≤ A.2.card :=
      Nat.cast_le.mpr (card_le_card inter_subset_left)
    rw [size_real sa] at card
    apply (div_le_div_of_nonneg_right card (mul_pos a b).le).trans
    have h := spread ka db l
    field_simp
    nlinarith
  · have card : ((A.2 ∩ B.2).card : ℝ) ≤ B.2.card :=
      Nat.cast_le.mpr (card_le_card inter_subset_right)
    rw [size_real sb] at card
    apply (div_le_div_of_nonneg_right card (mul_pos a b).le).trans
    have h := spread db ka l
    field_simp
    nlinarith

private theorem equal_bound {A B : Block I} {u : I → ℝ} (hu : ∀ x, |u x| ≤ 1)
    (sa : A.2.card = 2 * radius A.1 ^ 2) (eq : A.1 = B.1) :
    |interaction A B u| ≤ 2 := by
  have card : ((A.2 ∩ B.2).card : ℝ) ≤ A.2.card :=
    Nat.cast_le.mpr (card_le_card inter_subset_left)
  rw [size_real sa] at card
  apply (estimate hu).trans
  rw [← eq, div_le_iff₀ (mul_pos (r_pos _) (r_pos _)), ← sq]
  exact card

/-- Only the same scale can contribute more than the total error allowance. -/
theorem row_bound {A : Block I} {u : I → ℝ} (hu : ∀ x, |u x| ≤ 1)
    (sa : A.2.card = 2 * radius A.1 ^ 2) {k : ℕ} (kp : 0 < k) (ka : k ≤ A.1)
    (T : Coord P) {c : ℝ} (hc : 0 ≤ c)
    (bound : ∀ B ∈ T.val, A.1 = B.1 → |interaction A B u| ≤ c) :
    |test P A u T| ≤ 2 / k + c := by
  rw [test_apply]
  apply (abs_sum_le_sum_abs ..).trans
  by_cases empty : T.val = ∅
  · rw [empty, sum_empty]
    positivity
  have dp := card_pos.mpr (ne_empty_iff_nonempty.mp empty)
  have cost : (∑ _B ∈ T.val, (2 : ℝ) / k / T.val.card) = 2 / k := by
    rw [sum_const, nsmul_eq_mul, mul_div_cancel₀ _ (by positivity : (T.val.card : ℝ) ≠ 0)]
  have small (B) (hb : B ∈ T.val) (ne : A.1 ≠ B.1) :=
    unequal hu sa (T.property.size _ hb) kp dp ka (T.property.bound hb) ne
  by_cases ex : ∃ B ∈ T.val, A.1 = B.1
  · obtain ⟨B, hb, eq⟩ := ex
    calc
      _ ≤ ∑ D ∈ T.val, ((2 : ℝ) / k / T.val.card + if D = B then c else 0) := by
        refine sum_le_sum fun D hd => ?_
        by_cases e : D = B
        · subst D
          rw [ite_eq_left rfl]
          exact (bound _ hb eq).trans (le_add_of_nonneg_left (by positivity))
        · rw [ite_eq_right e, add_zero]
          exact small _ hd (fun l => e (T.property.unique hd hb (l.symm.trans eq)))
      _ = _ := by rw [sum_add_distrib, cost, sum_ite_eq', ite_eq_left hb]
  · push Not at ex
    exact (sum_le_sum (fun B hb => small B hb (ex B hb))).trans
      (cost.le.trans (le_add_of_nonneg_right hc))

/-- Uniform estimate used for weak convergence. -/
theorem test_norm {A : Block I} {u : I → ℝ} (hu : ∀ x, |u x| ≤ 1)
    (sa : A.2.card = 2 * radius A.1 ^ 2) (ka : 1 ≤ A.1) : ‖test P A u‖ ≤ 4 := by
  refine lp.norm_le_of_forall_le (by norm_num) fun T => ?_
  rw [Real.norm_eq_abs]
  exact (row_bound P hu sa (by decide : 0 < 1) ka T (by norm_num : (0 : ℝ) ≤ 2)
    (fun _ _ => equal_bound hu sa)).trans (by norm_num)

/-- Evaluation at the family's own coordinate. -/
theorem test_self (T : Coord P) {A : Block I} (ha : A ∈ T.val) (u : I → ℝ) :
    test P A u T = (∑ i ∈ A.2, u i) / r A.1 / r A.1 := by
  change lp.evalₗ (𝕜 := ℝ) (fun _ : Coord P => ℝ) ∞ T (test P A u) = _
  rw [test, map_sum, sum_div, sum_div]
  refine sum_congr rfl fun i hi => ?_
  rw [map_smul, smul_eq_mul]
  change u i / r A.1 * (∑ B ∈ T.val, weight B i) = _
  rw [value P T.property ha hi, mul_one_div]

/-- Positive signs give two units per block. -/
theorem test_positive (T : Coord P) {A : Block I} (ha : A ∈ T.val) :
    test P A (fun _ => 1) T = 2 := by
  rw [test_self P T ha, sum_const, nsmul_eq_mul, mul_one, size_real (T.property.size _ ha)]
  have := r_pos A.1
  field_simp

/-- An exactly balanced block vanishes against an identical block. -/
theorem balanced {A B : Block I} {u : I → ℝ} (sum : ∑ x ∈ A.2, u x = 0)
    {T : Finset (Block I)} (hb : B ∈ T) (eq : A.1 = B.1) (inactive : ¬ Active T A) :
    interaction A B u = 0 := by
  by_cases same : A = B
  · subst B
    unfold interaction
    calc
      _ = (∑ x ∈ A.2, u x) / r A.1 / r A.1 := by
        rw [sum_div, sum_div]
        exact sum_congr rfl fun i hi => by rw [weight, ite_eq_left hi, mul_one_div]
      _ = 0 := by rw [sum, zero_div, zero_div]
  · apply sum_eq_zero
    intro i hi
    have h : i ∉ B.2 := fun hx => inactive ⟨B, hb, eq, same, i, hi, hx⟩
    rw [weight, ite_eq_right h, mul_zero]

/-- Summing balanced tests costs two units of error and at most five exceptional blocks. -/
theorem balanced_norm (S : Coord P) (pos : 0 < S.val.card) (u : Block I → I → ℝ)
    (unit : ∀ A ∈ S.val, ∀ x, |u A x| ≤ 1)
    (zero : ∀ A ∈ S.val, ∑ x ∈ A.2, u A x = 0) :
    ‖∑ A ∈ S.val, test P A (u A)‖ ≤ 12 := by
  refine lp.norm_le_of_forall_le (by norm_num) fun T => ?_
  rw [Real.norm_eq_abs]
  change |lp.evalₗ (𝕜 := ℝ) (fun _ : Coord P => ℝ) ∞ T (∑ A ∈ S.val, test P A (u A))| ≤ _
  rw [map_sum]
  apply (abs_sum_le_sum_abs ..).trans
  let L := activeSet S.val T.val
  calc
    _ ≤ ∑ A ∈ S.val, ((2 : ℝ) / S.val.card + if A ∈ L then 2 else 0) := by
      refine sum_le_sum fun A ha => ?_
      apply row_bound P (unit _ ha) (S.property.size _ ha) pos (S.property.bound ha) T
        (by split <;> norm_num)
      intro B hb eq
      split
      · exact equal_bound (unit _ ha) (S.property.size _ ha) eq
      · next h =>
          rw [balanced (zero _ ha) hb eq (fun a => h (mem_activeSet.mpr ⟨ha, a⟩)), abs_zero]
    _ ≤ 12 := by
      have sub : L ⊆ S.val := fun _ hx => (mem_activeSet.mp hx).1
      have h : (L.card : ℝ) ≤ 5 := by exact_mod_cast active_le S.property T.property
      rw [sum_add_distrib, sum_const, nsmul_eq_mul,
        mul_div_cancel₀ _ (by positivity : (S.val.card : ℝ) ≠ 0),
        ← sum_filter, filter_mem_eq_inter, inter_eq_right.mpr sub, sum_const, nsmul_eq_mul]
      linarith

/-- With all signs positive the sum is large on its own coordinate. -/
theorem positive_norm (S : Coord P) :
    2 * (S.val.card : ℝ) ≤ ‖∑ A ∈ S.val, test P A (fun _ => 1)‖ := by
  refine le_trans ?_ (lp.norm_apply_le_norm ENNReal.top_ne_zero _ S)
  rw [Real.norm_eq_abs]
  apply le_trans _ (le_abs_self _)
  change _ ≤ lp.evalₗ (𝕜 := ℝ) (fun _ : Coord P => ℝ) ∞ S (∑ A ∈ S.val, test P A (fun _ => 1))
  rw [map_sum]
  change _ ≤ ∑ A ∈ S.val, test P A (fun _ => 1) S
  rw [sum_congr rfl (fun A ha => test_positive P S ha), sum_const, nsmul_eq_mul, mul_comm]

end TopologyByExample.OpenProblems.Resolved.Positional

