/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Energy
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Fintype.Pi
import Mathlib.Algebra.Group.Equiv.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The binary character table

Letters and columns lie in the same finite vector space over the two-element field.
A letter in the coding forcing answers a bit request at each column by the sign of
their scalar product. Multiplication of the signs amounts to addition of columns.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

/-- A symmetric character table on a group of exponent two. -/
structure Table (G : Type*) [AddCommGroup G] where
  /-- Entry at column `a` and letter `b`. -/
  val : G → G → ℝ
  /-- The entries are signs. -/
  sign : ∀ a b, val a b = 1 ∨ val a b = -1
  /-- Character law in the column argument. -/
  add : ∀ a b c, val (a + b) c = val a c * val b c
  /-- The same group indexes the columns and the letters. -/
  symm : ∀ a b, val a b = val b a
  /-- Nonzero columns are nonconstant. -/
  separate : ∀ a, a ≠ 0 → ∃ b, val a b = -1
  /-- Every group element is its own inverse. -/
  two : ∀ a : G, a + a = 0

namespace Table

variable {G α : Type*} [AddCommGroup G] (T : Table G)

@[simp] theorem val_mul_self (a b : G) : T.val a b * T.val a b = 1 := by
  rcases T.sign a b with h | h <;> simp [h]

@[simp] theorem abs_val (a b : G) : |T.val a b| = 1 := by
  rcases T.sign a b with h | h <;> simp [h]

@[simp] theorem zero_val (a : G) : T.val 0 a = 1 := by
  rw [← T.two a, T.add, val_mul_self]

@[simp] theorem val_zero (a : G) : T.val a 0 = 1 := by rw [T.symm, T.zero_val]

theorem val_add (a b c : G) : T.val a (b + c) = T.val a b * T.val a c := by
  rw [T.symm, T.add, T.symm b, T.symm c]

theorem sum_val {ι : Type*} (s : Finset ι) (g : ι → G) (a : G) :
    T.val (∑ i ∈ s, g i) a = ∏ i ∈ s, T.val (g i) a := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s hi ih => rw [Finset.sum_insert hi, Finset.prod_insert hi, T.add, ih]

theorem val_sum {ι : Type*} (s : Finset ι) (g : ι → G) (a : G) :
    T.val a (∑ i ∈ s, g i) = ∏ i ∈ s, T.val a (g i) := by
  rw [T.symm, T.sum_val]
  exact Finset.prod_congr rfl fun i _ ↦ T.symm _ _

/-- Every nonconstant character has mean zero. -/
theorem balanced [Fintype G] {a : G} (ha : a ≠ 0) :
    (Mass.uniform G).avg (T.val a) = 0 := by
  obtain ⟨b, hb⟩ := T.separate a ha
  have hh : ∑ x, T.val a x = ∑ x, -T.val a x := by
    refine Fintype.sum_equiv (Equiv.addRight b) _ _ fun x ↦ ?_
    change T.val a x = -T.val a (x + b)
    rw [val_add, hb]
    ring
  rw [Finset.sum_neg_distrib] at hh
  have hz : ∑ x, T.val a x = 0 := by linarith
  simp only [Mass.avg, Mass.uniform, ← Finset.mul_sum, hz, mul_zero]

/-- One coupled-product estimate works for every character. -/
theorem correlation [Fintype α] [DecidableEq G] [Finite G] (m : Mass α) (g : α → G)
    (r : ℕ) (f : α → ℝ) (a : G) :
    m.avg (fun x ↦ f x * T.val a (g x)) ^ (r * 2) ≤
      m.energy (fun u : Fin r → α ↦ ∑ i, g (u i)) f := by
  refine m.power_le_energy _ _ (fun x ↦ T.val a (g x)) ?_
  intro u v he
  simp only [Mass.onSample, ← T.val_sum, he, val_mul_self]

end Table

/-- The space of binary words of length `k`. -/
abbrev Words (k : ℕ) := Fin k → ZMod 2

namespace Words

theorem size (k : ℕ) : Fintype.card (Words k) = 2 ^ k := by
  simp [Words, ZMod.card]

/-- The sign character of the binary field. -/
def parity (a : ZMod 2) : ℝ := if a = 0 then 1 else -1

theorem parity_add (a b : ZMod 2) : parity (a + b) = parity a * parity b := by
  have h (x : ZMod 2) : x = 0 ∨ x = 1 := by revert x; decide
  rcases h a with rfl | rfl <;> rcases h b with rfl | rfl <;>
    simp [parity, show (1 : ZMod 2) + 1 = 0 by decide]

/-- The table of the ordinary scalar product. -/
def table (k : ℕ) : Table (Words k) where
  val a b := parity (∑ i, a i * b i)
  sign _ _ := by unfold parity; split <;> simp
  add a b c := by simp only [Pi.add_apply, add_mul, Finset.sum_add_distrib, parity_add]
  symm a b := by simp only [mul_comm (a _) (b _)]
  separate a ha := by
    obtain ⟨i, hi⟩ := Function.ne_iff.mp ha
    change a i ≠ 0 at hi
    refine ⟨fun j ↦ if j = i then 1 else 0, ?_⟩
    simp [parity, hi]
  two a := by
    funext i
    exact (show ∀ x : ZMod 2, x + x = 0 by decide) (a i)

end Words

end TopologyByExample.Forcing.CaptureSmall
