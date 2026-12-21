/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Prod
public import Mathlib.Algebra.Group.TypeTags.Basic
public import Mathlib.GroupTheory.Finiteness
import Mathlib.Tactic.TypeStar

/-!
# The kernel of a shift projection

Record a word in a group and the total exponent of its shift generator.
Cancelling the shift leaves a product of translates of the other generators.
The translates in a single word belong to a common stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

variable {P : Type*} [Group P] {s : P} {a b : ℤ → P}

/-- The one-step conjugation rule determines every integer translate. -/
theorem conjugate_shift (ha : ∀ i, s * a i * s⁻¹ = a (i + 1)) (n : ℤ) :
    s ^ n * a 0 * (s ^ n)⁻¹ = a n := by
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih =>
    rw [← ha, ← ih, add_comm (n : ℤ) 1, zpow_one_add]
    simp only [mul_inv_rev, mul_assoc]
  | pred n ih =>
    have he : s * a (-(n : ℤ) - 1) * s⁻¹ = a (-(n : ℤ)) := by
      simpa using ha (-(n : ℤ) - 1)
    have hs : s ^ (-(n : ℤ) - 1) = s⁻¹ * s ^ (-(n : ℤ)) := by
      rw [sub_eq_add_neg, add_comm, zpow_add, zpow_neg_one]
    calc
      _ = s⁻¹ * (s ^ (-(n : ℤ)) * a 0 * (s ^ (-(n : ℤ)))⁻¹) * s := by
        rw [hs]
        simp only [mul_inv_rev, inv_inv, mul_assoc]
      _ = _ := by rw [ih, ← he]; simp [mul_assoc]

private def residual (s : P) (g : P × Multiplicative ℤ) (n : ℤ) :=
  s ^ n * g.1 * (s ^ (n + g.2.toAdd))⁻¹

private theorem residual_mul (x y : P × Multiplicative ℤ) (n : ℤ) :
    residual s (x * y) n = residual s x n * residual s y (n + x.2.toAdd) := by
  simp [residual, mul_assoc, add_assoc]

private theorem residual_inv (x : P × Multiplicative ℤ) (n : ℤ) :
    residual s x⁻¹ n = (residual s x (n - x.2.toAdd))⁻¹ := by
  simp [residual, sub_eq_add_neg, mul_assoc]

/-- Every word of shift exponent zero belongs in its first coordinate to a
single stage, provided the translates of both generators belong to the stages. -/
theorem shift_kernel (sa : ∀ i, s * a i * s⁻¹ = a (i + 1))
    (sb : ∀ i, s * b i * s⁻¹ = b (i + 1)) {L : ℤ → Subgroup P} (mono : Monotone L)
    (ha : ∀ i, a i ∈ L (i + 1)) (hb : ∀ i, b i ∈ L (i + 1))
    {g : P × Multiplicative ℤ} (hg : g ∈ Subgroup.closure
      {(s, Multiplicative.ofAdd 1), (a 0, 1), (b 0, 1)}) (hk : g.2 = 1) :
    ∃ i : ℕ, g.1 ∈ L i := by
  have key : ∀ n : ℤ, ∃ i : ℤ, residual s g n ∈ L i := by
    clear hk
    induction hg using Subgroup.closure_induction with
    | mem x hx =>
      intro n
      rcases hx with rfl | rfl | rfl
      · exact ⟨0, by simp [residual, zpow_add_one]⟩
      · exact ⟨n + 1, by simpa [residual, conjugate_shift sa] using ha n⟩
      · exact ⟨n + 1, by simpa [residual, conjugate_shift sb] using hb n⟩
    | one => exact fun n ↦ ⟨0, by simp [residual]⟩
    | mul x y _ _ ih jh =>
      intro n
      obtain ⟨i, hi⟩ := ih n
      obtain ⟨j, hj⟩ := jh (n + x.2.toAdd)
      rw [residual_mul]
      exact ⟨max i j, (L _).mul_mem (mono (le_max_left i j) hi) (mono (le_max_right i j) hj)⟩
    | inv x _ ih =>
      intro n
      obtain ⟨i, hi⟩ := ih (n - x.2.toAdd)
      rw [residual_inv]
      exact ⟨i, (L _).inv_mem hi⟩
  obtain ⟨i, hi⟩ := key 0
  exact ⟨i.toNat, mono (Int.self_le_toNat i) (by simpa [residual, hk] using hi)⟩

end TopologyByExample.Copies
