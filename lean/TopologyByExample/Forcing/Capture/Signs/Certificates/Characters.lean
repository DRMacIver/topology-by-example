/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Finset.SymmDiff
public import Mathlib.Data.Fintype.BigOperators
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Fintype.Powerset
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Energy
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Mass
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Sign monomials

Finite sets of indices give the characters of the sign space. Flipping one
sign proves their orthogonality and allows calculation of the coefficients
of a polynomial in finitely many signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open scoped symmDiff

variable {ι : Type*} {a b : Finset ι} {α : Type*} [Fintype α]

/-- Read a Boolean as a sign. -/
def sign (b : Bool) : ℝ := if b then -1 else 1

theorem sign_cases (b : Bool) : sign b = 1 ∨ sign b = -1 := by cases b <;> simp [sign]

@[simp] theorem sign_not (b : Bool) : sign (!b) = -sign b := by cases b <;> simp [sign]

@[simp] theorem sign_sq (b : Bool) : sign b * sign b = 1 := by
  rcases sign_cases b with h | h <;> simp [h]

@[simp] theorem abs_sign (b : Bool) : |sign b| = 1 := by
  rcases sign_cases b with h | h <;> simp [h]

/-- A square-free monomial in the signs. -/
def char (a : Finset ι) (z : ι → Bool) : ℝ := ∏ i ∈ a, sign (z i)

@[simp] theorem char_empty (z : ι → Bool) : char ∅ z = 1 := by simp [char]

@[simp] theorem char_singleton (i : ι) (z : ι → Bool) : char {i} z = sign (z i) := by
  simp [char]

@[simp] theorem abs_char (a : Finset ι) (z : ι → Bool) : |char a z| = 1 := by
  simp [char, Finset.abs_prod]

@[simp] theorem char_sq (a : Finset ι) (z : ι → Bool) : char a z * char a z = 1 := by
  simp [char, ← Finset.prod_mul_distrib]

theorem char_mul [DecidableEq ι] (a b : Finset ι) (z : ι → Bool) :
    char (a ∆ b) z = char a z * char b z := by
  have h (u v : Finset ι) : char u z = char (u ∩ v) z * char (u \ v) z :=
    (Finset.prod_inter_mul_prod_sdiff _ _ _).symm
  have hd : Disjoint (a \ b) (b \ a) := by
    exact Finset.disjoint_left.mpr fun _ h₁ h₂ ↦
      (Finset.mem_sdiff.mp h₁).2 (Finset.mem_sdiff.mp h₂).1
  rw [show a ∆ b = a \ b ∪ b \ a from rfl, h a b, h b a, Finset.inter_comm b a]
  have hh : char (a \ b ∪ b \ a) z = char (a \ b) z * char (b \ a) z :=
    Finset.prod_union hd
  rw [hh, mul_mul_mul_comm, char_sq, one_mul]

theorem card_mul [DecidableEq ι] (a b : Finset ι) :
    (a ∆ b).card ≤ a.card + b.card := by
  change (a \ b ∪ b \ a).card ≤ _
  exact (Finset.card_union_le _ _).trans (Nat.add_le_add
    (Finset.card_le_card Finset.sdiff_subset) (Finset.card_le_card Finset.sdiff_subset))

/-- Change a single sign. -/
def flip [DecidableEq ι] (i : ι) (z : ι → Bool) : ι → Bool :=
  fun j ↦ if j = i then !z j else z j

@[simp] theorem flip_apply [DecidableEq ι] (i : ι) (z : ι → Bool) : flip i z i = !z i := by
  simp [flip]

@[simp] theorem flip_other [DecidableEq ι] {i j : ι} (z : ι → Bool) (h : j ≠ i) :
    flip i z j = z j := by simp [flip, h]

theorem char_flip [DecidableEq ι] {i : ι} (hi : i ∈ a) (z : ι → Bool) :
    char a (flip i z) = -char a z := by
  have hh : ∏ j ∈ a.erase i, sign (flip i z j) = ∏ j ∈ a.erase i, sign (z j) :=
    Finset.prod_congr rfl fun _ h ↦ congrArg sign (flip_other z (Finset.mem_erase.mp h).1)
  rw [char, char, ← Finset.mul_prod_erase _ _ hi,
    ← Finset.mul_prod_erase _ (fun j ↦ sign (z j)) hi,
    hh, flip_apply, sign_not, neg_mul]

variable [DecidableEq ι] [Fintype ι]

/-- The fair product of all signs. -/
abbrev fair (ι : Type*) [DecidableEq ι] [Fintype ι] := Mass.uniform (ι → Bool)

theorem avg_flip (i : ι) (f : (ι → Bool) → ℝ) :
    (fair ι).avg (fun z ↦ f (flip i z)) = (fair ι).avg f := by
  have h : Function.Involutive (flip i) := by
    intro z
    funext j
    by_cases he : j = i <;> simp [flip, he]
  exact Fintype.sum_equiv h.toPerm _ _ fun _ ↦ rfl

theorem avg_char (ha : a.Nonempty) : (fair ι).avg (char a) = 0 := by
  classical
  obtain ⟨i, hi⟩ := ha
  have h := avg_flip i (char a)
  simp only [char_flip hi, Mass.avg, mul_neg, Finset.sum_neg_distrib] at h
  unfold Mass.avg
  linarith

/-- The coefficient at a monomial, obtained by averaging. -/
def coeff (f : (ι → Bool) → ℝ) (a : Finset ι) :=
  (fair ι).avg fun z ↦ f z * char a z

@[simp] theorem coeff_empty (f : (ι → Bool) → ℝ) : coeff f ∅ = (fair ι).avg f := by
  simp [coeff]

theorem coeff_char (a b : Finset ι) :
    coeff (char a) b = if a = b then 1 else 0 := by
  by_cases h : a = b
  · simp [coeff, h]
  rw [coeff, ite_eq_right h]
  simp_rw [← char_mul]
  exact avg_char (Finset.ne_empty_iff_nonempty.mp (symmDiff_eq_bot.not.mpr h))

/-- Swapping a single bit is a permutation of the monomials. -/
def toggle (a : Finset ι) : Equiv.Perm (Finset ι) :=
  (symmDiff_left_involutive a).toPerm

omit [DecidableEq ι] in
private theorem kernel_ne {z y : ι → Bool} (h : z ≠ y) :
    ∑ a : Finset ι, char a z * char a y = 0 := by
  classical
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  have hh : sign (z i) * sign (y i) = -1 := by
    cases hz : z i <;> cases hy : y i <;> simp_all [sign]
  let f (a : Finset ι) := char a z * char a y
  have hx : ∑ a, -f a = ∑ a, f a := by
    refine Fintype.sum_equiv (toggle {i}) _ _ fun a ↦ ?_
    change -f a = f (a ∆ {i})
    unfold f
    rw [char_mul, char_mul, char_singleton, char_singleton,
      mul_mul_mul_comm (char a z) (sign (z i)), hh, mul_neg_one]
  rw [Finset.sum_neg_distrib] at hx
  change ∑ a, f a = 0
  linarith

private theorem kernel (z y : ι → Bool) :
    ∑ a : Finset ι, char a z * char a y =
      if z = y then (Fintype.card (ι → Bool) : ℝ) else 0 := by
  by_cases h : z = y
  · simp [h]
  rw [ite_eq_right h, kernel_ne h]

/-- Fourier inversion on a finite cube. -/
theorem expand (f : (ι → Bool) → ℝ) (z : ι → Bool) :
    ∑ a : Finset ι, coeff f a * char a z = f z := by
  simp only [coeff, ← Mass.avg_mul, ← Mass.avg_sum, mul_assoc, ← Finset.mul_sum, kernel]
  rw [Mass.avg, Finset.sum_eq_single z]
  · have hh : (Fintype.card (ι → Bool) : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    simp only [fair, Mass.uniform, ite_true]
    field_simp
  · intro y _ hy
    simp [hy]
  · simp

end Walsh

end TopologyByExample.Forcing.CaptureSmall
