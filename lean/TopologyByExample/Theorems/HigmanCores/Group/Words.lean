/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
import Mathlib.Tactic.FinCases

/-!
# Short words in the four Higman generators

The four families of words used to label the coned crowns are
a⁻¹, a⁻¹b⁻¹, ba⁻¹b⁻¹ and aba⁻¹b⁻¹, with a and b consecutive
generators. Two more words account for the common torus. All but four
of the triangle equations hold freely. The remaining four read
a⁻¹ = aba⁻¹b⁻¹ and are exactly Higman's relators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores.EdgeLabels

open GroupTheory

variable {G : Type*} [Group G]

/-- The four cyclic Higman relations. -/
def Relations (a : Fin 4 → G) : Prop :=
  ∀ i, a (i + 1) * a i * (a (i + 1))⁻¹ = a i ^ 2

/-- The value of a short word. Word zero and unused indices give the identity. -/
def evaluate (a : Fin 4 → G) (k : ℕ) : G :=
  let i : Fin 4 := ⟨(k - 1) % 4, Nat.mod_lt _ (by decide)⟩
  let x := a i
  let y := a (i + 1)
  if k = 0 then 1
  else if k ≤ 4 then x⁻¹
  else if k ≤ 8 then x⁻¹ * y⁻¹
  else if k ≤ 12 then y * (x⁻¹ * y⁻¹)
  else if k ≤ 16 then x * (y * (x⁻¹ * y⁻¹))
  else if k = 17 then (a 0)⁻¹ * (a 0)⁻¹
  else if k = 18 then a 0
  else 1

theorem evaluate_one (a : Fin 4 → G) : evaluate a 0 = 1 := rfl

theorem evaluate_trivial (a : Fin 4 → G) (h : ∀ i, a i = 1) (k : ℕ) :
    evaluate a k = 1 := by
  simp [evaluate, h]

theorem evaluate_gen (a : Fin 4 → G) (i : Fin 4) :
    evaluate a (i.val + 1) = (a i)⁻¹ := by fin_cases i <;> rfl

private theorem evaluate_pair (a : Fin 4 → G) (i : Fin 4) :
    evaluate a (i.val + 5) = (a i)⁻¹ * (a (i + 1))⁻¹ := by fin_cases i <;> rfl

private theorem evaluate_three (a : Fin 4 → G) (i : Fin 4) :
    evaluate a (i.val + 9) = a (i + 1) * ((a i)⁻¹ * (a (i + 1))⁻¹) := by fin_cases i <;> rfl

private theorem evaluate_four (a : Fin 4 → G) (i : Fin 4) :
    evaluate a (i.val + 13) = a i * (a (i + 1) * ((a i)⁻¹ * (a (i + 1))⁻¹)) := by
  fin_cases i <;> rfl

theorem closing (a : Fin 4 → G) (i : Fin 4) :
    evaluate a (i.val + 1) * evaluate a 0 = evaluate a (i.val + 13) ↔
      a (i + 1) * a i * (a (i + 1))⁻¹ = a i ^ 2 := by
  rw [evaluate_one, mul_one, evaluate_gen, evaluate_four, ← inv_inj, inv_inv, mul_inv_rev,
    mul_inv_rev, mul_inv_rev, inv_inv, inv_inv, eq_mul_inv_iff_mul_eq, pow_two, eq_comm]

/-- Check a Boolean predicate on at least one of four generators. -/
def someIndex (p : Fin 4 → Bool) := p 0 || p 1 || p 2 || p 3

theorem someIndex_sound {p : Fin 4 → Bool} (h : someIndex p = true) : ∃ i, p i = true := by
  simp only [someIndex, Bool.or_eq_true] at h
  rcases h with ((h | h) | h) | h
  · exact ⟨0, h⟩
  · exact ⟨1, h⟩
  · exact ⟨2, h⟩
  exact ⟨3, h⟩

/-- Three word numbers agree with three specified indices. -/
def triple (a b c i j k : ℕ) :=
  Nat.beq a i && Nat.beq b j && Nat.beq c k

/-- Word equations used in eliminating a label by a triangle equation. -/
def free (x y z : ℕ) : Bool :=
  (Nat.beq x 0 && Nat.beq y z) || (Nat.beq y 0 && Nat.beq x z) ||
    triple x y z 1 1 17 || triple x y z 18 1 0 ||
    someIndex (fun i ↦
      triple x y z (i.val + 1) ((i + 1).val + 1) (i.val + 5) ||
      triple x y z ((i + 1).val + 1) (i.val + 9) (i.val + 5) ||
      triple x y z (i.val + 1) (i.val + 13) (i.val + 9))

theorem free_sound (a : Fin 4 → G) {x y z : ℕ} (h : free x y z = true) :
    evaluate a x * evaluate a y = evaluate a z := by
  rw [free] at h
  simp only [triple, Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq] at h
  rcases h with (((⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) | ⟨⟨rfl, rfl⟩, rfl⟩) | ⟨⟨rfl, rfl⟩, rfl⟩) | h
  · rw [evaluate_one, one_mul]
  · rw [evaluate_one, mul_one]
  · rfl
  · exact mul_inv_cancel (a 0)
  obtain ⟨i, hi⟩ := someIndex_sound h
  simp only [Bool.or_eq_true, Bool.and_eq_true, Nat.beq_eq] at hi
  rcases hi with (⟨⟨rfl, rfl⟩, rfl⟩ | ⟨⟨rfl, rfl⟩, rfl⟩) | ⟨⟨rfl, rfl⟩, rfl⟩
  · rw [evaluate_gen, evaluate_gen, evaluate_pair]
  · rw [evaluate_gen, evaluate_three, evaluate_pair, inv_mul_cancel_left]
  rw [evaluate_gen, evaluate_four, evaluate_three, inv_mul_cancel_left]

/-- The additional triangle equations forced by the four relators. -/
def holds (x y z : ℕ) : Bool :=
  free x y z || someIndex (fun i ↦ triple x y z (i.val + 1) 0 (i.val + 13))

theorem holds_sound {a : Fin 4 → G} (ha : Relations a) {x y z : ℕ} (h : holds x y z = true) :
    evaluate a x * evaluate a y = evaluate a z := by
  rw [holds, Bool.or_eq_true] at h
  rcases h with e | e
  · exact free_sound a e
  obtain ⟨i, hi⟩ := someIndex_sound e
  simp only [triple, Bool.and_eq_true, Nat.beq_eq] at hi
  obtain ⟨⟨rfl, rfl⟩, rfl⟩ := hi
  exact (closing _ i).mpr (ha i)

theorem Relations.trivialize {a : Fin 4 → G} (h : Relations a) {i : Fin 4} (hi : a i = 1) :
    ∀ j, a j = 1 := by
  have step (k : Fin 4) (hk : a (k + 1) = 1) : a k = 1 := by
    have he := h k
    rw [hk, one_mul, inv_one, mul_one, pow_two] at he
    exact mul_left_cancel (he.symm.trans (mul_one _).symm)
  have h₁ : a (i + 3) = 1 := step _ (by rwa [show i + 3 + 1 = i by fin_cases i <;> rfl])
  have h₂ : a (i + 2) = 1 := step _ (by simpa [add_assoc] using h₁)
  have h₃ : a (i + 1) = 1 := step _ (by simpa [add_assoc] using h₂)
  intro j
  have hh : ∀ k l : Fin 4, l = k ∨ l = k + 1 ∨ l = k + 2 ∨ l = k + 3 := by decide +kernel
  rcases hh i j with rfl | rfl | rfl | rfl <;> assumption

/-- A four-tuple obeying the relations induces a homomorphism out of Higman's group. -/
def lift {a : Fin 4 → G} (h : Relations a) : HigmanGroup →* G :=
  PresentedGroup.toGroup (f := a) (by
    rintro _ ⟨i, rfl⟩
    rw [higmanRelator, map_mul, map_mul, map_mul, map_mul, map_inv, map_inv,
      FreeGroup.lift_apply_of, FreeGroup.lift_apply_of, h i, pow_two, mul_inv_cancel_right,
      mul_inv_cancel])

theorem lift_apply {a : Fin 4 → G} (h : Relations a) (i : Fin 4) :
    lift h (HigmanGroup.x i) = a i := PresentedGroup.toGroup.of _

end TopologyByExample.FinitePoset.HigmanCores.EdgeLabels
