/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Mass
public import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Conditionally independent draws

Two independent samples conditioned to share a given observation provide a common majorant
for the squared correlation with every sign determined by that observation. A uniform
bound for the probability of a section of an event costs at most the number of values
of the observation when passing from independent to coupled draws.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open Classical in
/-- The real indicator of a proposition. -/
def bit (p : Prop) : ℝ := if p then 1 else 0

@[simp] theorem bit_true {p : Prop} (hp : p) : bit p = 1 := ite_eq_left hp

@[simp] theorem bit_false {p : Prop} (hp : ¬p) : bit p = 0 := ite_eq_right hp

theorem bit_nonneg (p : Prop) : 0 ≤ bit p := by
  by_cases hp : p <;> simp [hp]

namespace Mass

variable {α γ : Type*} [Fintype α] [DecidableEq γ] (m : Mass α) (h : α → γ)

/-- The mass of points with observation `x`. -/
def fiber (x : γ) : ℝ := ∑ a, if h a = x then m.wt a else 0

theorem fiber_nonneg (x : γ) : 0 ≤ m.fiber h x :=
  Finset.sum_nonneg fun a _ ↦ by split <;> first | exact m.nonneg _ | exact le_rfl

theorem le_fiber (a : α) : m.wt a ≤ m.fiber h (h a) := by
  simpa [fiber] using Finset.single_le_sum (s := Finset.univ)
    (f := fun b ↦ if h b = h a then m.wt b else 0)
    (fun b _ ↦ by split <;> first | exact m.nonneg _ | exact le_rfl) (Finset.mem_univ a)

private theorem sum_kernel (a : α) :
    (∑ b, if h a = h b then m.wt a * m.wt b / m.fiber h (h a) else 0) = m.wt a := by
  rcases (m.nonneg a).eq_or_lt with ha | ha
  · simp [← ha]
  · have hp := ha.trans_le (m.le_fiber h a)
    refine Eq.trans ?_ (mul_div_cancel_right₀ (m.wt a) hp.ne')
    unfold fiber
    rw [Finset.mul_sum, Finset.sum_div]
    refine Finset.sum_congr rfl fun b _ ↦ ?_
    by_cases he : h a = h b <;> simp [he, eq_comm (a := h b)]

/-- The law of a pair sampled independently given the observation. -/
def couple : Mass (α × α) where
  wt p := if h p.1 = h p.2 then m.wt p.1 * m.wt p.2 / m.fiber h (h p.1) else 0
  nonneg p := by
    split
    · exact div_nonneg (mul_nonneg (m.nonneg _) (m.nonneg _)) (m.fiber_nonneg _ _)
    · exact le_rfl
  total := by
    rw [Fintype.sum_prod_type, ← m.total]
    refine Finset.sum_congr rfl fun a _ ↦ ?_
    exact m.sum_kernel h a

theorem couple_wt (a b : α) :
    (m.couple h).wt (a, b) =
      if h a = h b then m.wt a * m.wt b / m.fiber h (h a) else 0 := rfl

theorem couple_swap (a b : α) :
    (m.couple h).wt (a, b) = (m.couple h).wt (b, a) := by
  simp only [couple_wt]
  by_cases he : h a = h b
  · rw [ite_eq_left he, ite_eq_left he.symm, he, mul_comm]
  · rw [ite_eq_right he, ite_eq_right (Ne.symm he)]

theorem sum_couple_wt (a : α) : ∑ b, (m.couple h).wt (a, b) = m.wt a := by
  exact m.sum_kernel h a

theorem couple_fst (f : α → ℝ) :
    (m.couple h).avg (fun p ↦ f p.1) = m.avg f := by
  simp only [avg, Fintype.sum_prod_type, ← Finset.sum_mul, sum_couple_wt]

theorem couple_snd (f : α → ℝ) :
    (m.couple h).avg (fun p ↦ f p.2) = m.avg f := by
  rw [avg, Fintype.sum_prod_type, Finset.sum_comm]
  simp only [couple_swap m h, ← Finset.sum_mul, sum_couple_wt, avg]

section Nonnegative

variable [Finite γ]

theorem couple_prod_nonneg (f : α → ℝ) :
    0 ≤ (m.couple h).avg (fun p ↦ f p.1 * f p.2) := by
  let _ := Fintype.ofFinite γ
  let t (x : γ) (a : α) := if h a = x then m.wt a * f a else (0 : ℝ)
  suffices (m.couple h).avg (fun p ↦ f p.1 * f p.2) =
      ∑ x, (∑ a, t x a) ^ 2 / m.fiber h x by
    rw [this]
    exact Finset.sum_nonneg fun x _ ↦ div_nonneg (sq_nonneg _) (m.fiber_nonneg h _)
  simp only [avg, Fintype.sum_prod_type, sq, Finset.sum_mul_sum, Finset.sum_div]
  rw [Finset.sum_comm (f := fun x a ↦ ∑ b, t x a * t x b / m.fiber h x)]
  refine Finset.sum_congr rfl fun a _ ↦ ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ ↦ ?_
  rw [Finset.sum_eq_single (h a)]
  · rw [couple_wt]
    by_cases he : h a = h b
    · simp only [t, ite_eq_left he, ite_eq_left he.symm, ite_eq_left rfl]
      ring
    · simp [t, he, Ne.symm he]
  · intro x _ hne
    simp [t, Ne.symm hne]
  · simp

/-- Every sign constant on fibres gives a lower bound for the coupled product. -/
theorem correlation (f g : α → ℝ)
    (hg : ∀ a b, h a = h b → g a * g b = 1) :
    m.avg (fun a ↦ f a * g a) ^ 2 ≤ (m.couple h).avg (fun p ↦ f p.1 * f p.2) := by
  let t a := f a * g a
  let c := m.avg t
  have H : 0 ≤ (m.couple h).avg (fun p ↦
      f p.1 * f p.2 - t p.1 * c - t p.2 * c + c ^ 2) := by
    refine (m.couple_prod_nonneg h (fun a ↦ t a - c)).trans_eq
      ((m.couple h).congr ?_)
    rintro ⟨a, b⟩ hp
    have he : h a = h b := by
      by_contra hne
      simp [couple_wt, hne] at hp
    have ht : t a * t b = f a * f b := by
      rw [show t a * t b = f a * f b * (g a * g b) from by unfold t; ring, hg a b he, mul_one]
    change (t a - c) * (t b - c) = f a * f b - t a * c - t b * c + c ^ 2
    rw [← ht]
    ring
  rw [avg_add, avg_sub, avg_sub, avg_mul, avg_mul, avg_const, couple_fst, couple_snd] at H
  change c ^ 2 ≤ _
  change 0 ≤ _ - c * c - c * c + c ^ 2 at H
  nlinarith

end Nonnegative

variable [Fintype γ]

private theorem cost : (∑ a, m.wt a / m.fiber h (h a)) ≤ Fintype.card γ := by
  let t (x : γ) (a : α) := if h a = x then m.wt a else (0 : ℝ)
  calc
    _ = ∑ a, ∑ x, t x a / m.fiber h x := by
      refine Finset.sum_congr rfl fun a _ ↦ ?_
      rw [Finset.sum_eq_single (h a)]
      · simp [t]
      · intro x _ hne
        simp [t, Ne.symm hne]
      · simp
    _ = ∑ x, m.fiber h x / m.fiber h x := by
      rw [Finset.sum_comm]
      simp only [← Finset.sum_div]
      rfl
    _ ≤ ∑ _x : γ, (1 : ℝ) := by
      refine Finset.sum_le_sum fun x _ ↦ ?_
      by_cases hz : m.fiber h x = 0 <;> simp [hz]
    _ = _ := by simp

/-- A uniform bound on the measure of each horizontal section passes to the
coupled pair, with a factor for the size of the observation alphabet. -/
theorem couple_le {u : α × α → ℝ} {c : ℝ} (hc : 0 ≤ c) (hu : ∀ p, 0 ≤ u p)
    (havg : ∀ b, m.avg (fun a ↦ u (a, b)) ≤ c) :
    (m.couple h).avg u ≤ Fintype.card γ * c := by
  rw [avg, Fintype.sum_prod_type_right]
  refine le_trans ?_ (mul_le_mul_of_nonneg_right (m.cost h) hc)
  rw [Finset.sum_mul]
  refine Finset.sum_le_sum fun b _ ↦ ?_
  have hd := div_nonneg (m.nonneg b) (m.fiber_nonneg h (h b))
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (havg b) hd)
  rw [avg, Finset.mul_sum]
  refine Finset.sum_le_sum fun a _ ↦ ?_
  rw [couple_swap, couple_wt]
  split
  · exact le_of_eq (by ring)
  · rw [zero_mul]
    exact mul_nonneg hd (mul_nonneg (m.nonneg a) (hu _))

end Mass

end TopologyByExample.Forcing.CaptureSmall
