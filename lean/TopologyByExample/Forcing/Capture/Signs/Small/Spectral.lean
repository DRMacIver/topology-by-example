/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Characters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Bounds on sign polynomials

Use the sum of the absolute values of the coefficients as the norm. It
bounds every evaluation and is submultiplicative. In this norm the mean
square of a polynomial is bounded by its largest coefficient times its
norm.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open scoped symmDiff
variable {ι α : Type*} [DecidableEq ι] [Fintype ι] [Fintype α]
  {f g : (ι → Bool) → ℝ} {d e : ℕ} {C D : ℝ}

theorem abs_avg_le (m : Mass α) (f : α → ℝ) :
    |m.avg f| ≤ m.avg (fun a ↦ |f a|) := by
  simp only [Mass.avg]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  simp only [abs_mul, abs_of_nonneg (m.nonneg _), le_refl]

theorem abs_coeff_le (f : (ι → Bool) → ℝ) (a : Finset ι) :
    |coeff f a| ≤ (fair ι).avg (fun z ↦ |f z|) := by
  simpa only [coeff, abs_mul, abs_char, mul_one] using
    abs_avg_le (fair ι) (fun z ↦ f z * char a z)

theorem coeff_avg (m : Mass α) (f : α → (ι → Bool) → ℝ) (a : Finset ι) :
    coeff (fun z ↦ m.avg fun x ↦ f x z) a = m.avg (fun x ↦ coeff (f x) a) := by
  simp only [coeff, ← Mass.avg_mul]
  exact Mass.avg_comm _ _ _

theorem coeff_mul (f g : (ι → Bool) → ℝ) (a : Finset ι) :
    coeff (fun z ↦ f z * g z) a =
      ∑ b, coeff f b * coeff g (b ∆ a) := by
  have h (z) : f z * g z * char a z =
      ∑ b : Finset ι, coeff f b * (g z * char (b ∆ a) z) := by
    simp_rw [char_mul]
    rw [← expand f z, Finset.sum_mul, Finset.sum_mul]
    exact Finset.sum_congr rfl fun _ _ ↦ by ring
  simp only [coeff, h, Mass.avg_sum, ← Mass.mul_avg]

theorem coeff_sq (f : (ι → Bool) → ℝ) :
    (fair ι).avg (fun z ↦ f z ^ 2) = ∑ a, (coeff f a) ^ 2 := by
  have h := coeff_mul f f ∅
  simpa [sq, symmDiff_def] using h

/-- A bound on degree and on the sum of absolute coefficients. -/
structure Limited (f : (ι → Bool) → ℝ) (d : ℕ) (C : ℝ) : Prop where
  /-- Degree bound. -/
  degree : ∀ a, d < a.card → coeff f a = 0
  /-- Absolute norm bound. -/
  cost : ∑ a, |coeff f a| ≤ C

namespace Limited

theorem nonneg (h : Limited f d C) : 0 ≤ C :=
  le_trans (Finset.sum_nonneg fun _ _ ↦ abs_nonneg _) h.cost

theorem mono (h : Limited f d C) (hd : d ≤ e) (hc : C ≤ D) : Limited f e D :=
  ⟨fun _ h' ↦ h.degree _ (hd.trans_lt h'), h.cost.trans hc⟩

theorem abs_le (h : Limited f d C) (z : ι → Bool) : |f z| ≤ C := by
  rw [← expand f z]
  refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
  simpa only [abs_mul, abs_char, mul_one] using h.cost

theorem sq_le (h : Limited f d C) (hD : 0 ≤ D) (he : ∀ a, |coeff f a| ≤ D) :
    (fair ι).avg (fun z ↦ f z ^ 2) ≤ C * D := by
  rw [coeff_sq]
  refine le_trans ?_ (mul_le_mul_of_nonneg_right h.cost hD)
  rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun a _ ↦ ?_
  rw [← sq_abs, sq]
  exact mul_le_mul_of_nonneg_left (he a) (abs_nonneg _)

theorem scale (h : Limited f d C) (r : ℝ) :
    Limited (fun z ↦ r * f z) d (|r| * C) := by
  have he (a) : coeff (fun z ↦ r * f z) a = r * coeff f a := by
    simp only [coeff, mul_assoc, Mass.mul_avg]
  refine ⟨fun a ha ↦ by rw [he, h.degree _ ha, mul_zero], ?_⟩
  simp only [he, abs_mul, ← Finset.mul_sum]
  exact mul_le_mul_of_nonneg_left h.cost (abs_nonneg _)

theorem add (hf : Limited f d C) (hg : Limited g d D) :
    Limited (fun z ↦ f z + g z) d (C + D) := by
  have he (a) : coeff (fun z ↦ f z + g z) a = coeff f a + coeff g a := by
    simp only [coeff, add_mul, Mass.avg_add]
  refine ⟨fun a ha ↦ by rw [he, hf.degree _ ha, hg.degree _ ha, zero_add], ?_⟩
  refine le_trans ?_ (add_le_add hf.cost hg.cost)
  rw [← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun a _ ↦ by rw [he]; exact abs_add_le _ _

theorem mul (hf : Limited f d C) (hg : Limited g e D) :
    Limited (fun z ↦ f z * g z) (d + e) (C * D) := by
  constructor
  · intro a ha
    rw [coeff_mul]
    refine Finset.sum_eq_zero fun b _ ↦ ?_
    by_cases h : d < b.card
    · rw [hf.degree b h, zero_mul]
    have hh : a.card ≤ b.card + (b ∆ a).card := by
      simpa only [show b ∆ (b ∆ a) = a from symmDiff_right_involutive b a] using card_mul b (b ∆ a)
    rw [hg.degree _ (by omega), mul_zero]
  · simp_rw [coeff_mul]
    calc
      _ ≤ ∑ a, ∑ b, |coeff f b * coeff g (b ∆ a)| :=
        Finset.sum_le_sum fun _ _ ↦ Finset.abs_sum_le_sum_abs _ _
      _ = ∑ b, |coeff f b| * ∑ a, |coeff g a| := by
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun b _ ↦ ?_
        simp only [abs_mul, ← Finset.mul_sum]
        congr 1
        exact Fintype.sum_equiv (toggle b) _ _ fun a ↦ by
          change |coeff g (b ∆ a)| = |coeff g (a ∆ b)|
          rw [symmDiff_comm]
      _ ≤ C * D := by
        rw [← Finset.sum_mul]
        exact mul_le_mul hf.cost hg.cost (Finset.sum_nonneg fun _ _ ↦ abs_nonneg _) hf.nonneg

theorem avg (m : Mass α) {F : α → (ι → Bool) → ℝ} (h : ∀ a, Limited (F a) d C) :
    Limited (fun z ↦ m.avg fun a ↦ F a z) d C := by
  constructor
  · intro a ha
    rw [coeff_avg]
    exact (m.congr fun x _ ↦ (h x).degree a ha).trans (m.avg_const _)
  · simp_rw [coeff_avg]
    calc
      _ ≤ ∑ a, m.avg (fun x ↦ |coeff (F x) a|) :=
        Finset.sum_le_sum fun _ _ ↦ abs_avg_le _ _
      _ = m.avg (fun x ↦ ∑ a, |coeff (F x) a|) := (m.avg_sum _ _).symm
      _ ≤ C := (m.mono fun x _ ↦ (h x).cost).trans (m.avg_const _).le

theorem const (c : ℝ) (d : ℕ) : Limited (fun _ : ι → Bool ↦ c) d |c| := by
  have hh (a : Finset ι) :
      coeff (fun _ : ι → Bool ↦ c) a = if ∅ = a then c else 0 := by
    have h := congrArg (c * ·) (coeff_char (ι := ι) ∅ a)
    simpa [coeff, ← Mass.mul_avg, mul_ite] using h
  refine ⟨fun a ha ↦ ?_, ?_⟩
  · rw [hh, ite_eq_right (show ∅ ≠ a by rintro rfl; simp at ha)]
  simp [hh, apply_ite abs]

theorem monomial (a : Finset ι) : Limited (char a) a.card 1 := by
  refine ⟨fun b h ↦ by rw [coeff_char, ite_eq_right (by rintro rfl; omega)], ?_⟩
  simp [coeff_char, apply_ite abs]

theorem prod {β : Type*} (s : Finset β) (F : β → (ι → Bool) → ℝ)
    (h : ∀ i ∈ s, Limited (F i) d C) :
    Limited (fun z ↦ ∏ i ∈ s, F i z) (s.card * d) (C ^ s.card) := by
  classical
  induction s using Finset.induction_on with
  | empty => simpa using (const (ι := ι) 1 0)
  | @insert i s hi ih =>
    simp only [Finset.prod_insert hi, Finset.card_insert_of_notMem hi, pow_succ', Nat.succ_mul]
    rw [Nat.add_comm]
    exact (h i (Finset.mem_insert_self ..)).mul (ih fun j hj ↦ h j (Finset.mem_insert_of_mem hj))

end Limited

end Walsh

end TopologyByExample.Forcing.CaptureSmall
