/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.BooleanAxes

/-!
# A distinguished coordinate and countably many Boolean coordinates

Keep a prescribed model in direction zero. For every other direction there
are two candidate Boolean labels, distinguished by the first bit. At most one
of them gives a space homeomorphic to the prescribed model. The remaining bits
record the direction.

The resulting restricted product is countable. All new factors have exponent
two, so the original group determines commutativity, periodicity and whether
every element is its own inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Spaces.Incidence.FanLabels

open Axes

variable (M : Model)

/-- Encode a direction and one freely chosen bit. -/
def code (i : ℕ) (b : Bool) : ℕ → Bool
  | 0 => b
  | n + 1 => decide (i = n)

/-- At most one choice of the bit can collide with the prescribed model. -/
theorem choice (i : ℕ) :
    ∃ b, ¬ Nonempty (M.X ≃ₜ (family (code i b)).X) := by
  by_cases h : Nonempty (M.X ≃ₜ (family (code i false)).X)
  · refine ⟨true, ?_⟩
    rintro ⟨e⟩
    obtain ⟨f⟩ := h
    have he := congrFun (family_distinct _ _ (f.symm.trans e)) 0
    simp [code] at he
  exact ⟨false, h⟩

/-- The prescribed model followed by distinct Boolean models. -/
def models : ℕ → Model
  | 0 => M
  | i + 1 => family (code i (choice M i).choose)

/-- The first direction carries the prescribed model. -/
theorem zero : models M 0 = M := rfl

/-- A homeomorphism between two direction spaces forces equality of directions. -/
theorem distinct (i j : ℕ) (e : (models M i).X ≃ₜ (models M j).X) : i = j := by
  cases i with
  | zero =>
    cases j with
    | zero => rfl
    | succ j => exact ((choice M j).choose_spec ⟨e⟩).elim
  | succ i =>
    cases j with
    | zero => exact ((choice M i).choose_spec ⟨e.symm⟩).elim
    | succ j =>
      have he := congrFun (family_distinct (code i (choice M i).choose)
        (code j (choice M j).choose) e) (i + 1)
      simp [code] at he
      exact congrArg Nat.succ he.symm

/-- All coordinates except zero have exponent two. -/
theorem inv (i : ℕ) (hi : i ≠ 0) (a : (models M i).G) : a⁻¹ = a := by
  cases i with
  | zero => exact (hi rfl).elim
  | succ i => exact neg_two a

/-- Every tuple is a finite word in a countable alphabet of coordinate insertions. -/
instance : Countable (GroupOf (models M)) := by
  let letter (p : Σ i, (models M i).G) := put (M := models M) p.1 p.2
  let eval (l : List (Σ i, (models M i).G)) := (l.map letter).prod
  have onto : Function.Surjective eval := by
    intro x
    refine induction_put (M := models M) (P := fun y ↦ ∃ l, eval l = y)
      ⟨[], rfl⟩ ?_ x
    rintro y ⟨l, rfl⟩ i a
    exact ⟨l ++ [⟨i, a⟩], by simp [eval, letter]⟩
  exact onto.countable

/-- The restricted product of commutative factors is commutative. -/
theorem comm (h : ∀ a b : M.G, a * b = b * a) :
    ∀ a b : GroupOf (models M), a * b = b * a := by
  intro a b
  apply Subtype.ext
  funext i
  change a.val i * b.val i = b.val i * a.val i
  by_cases hi : i = 0
  · subst i
    exact h _ _
  rw [← inv M i hi (a.val i * b.val i), mul_inv_rev, inv M i hi, inv M i hi]

private def first : M.G →* GroupOf (models M) where
  toFun := put (M := models M) 0
  map_one' := put_one 0
  map_mul' := fun a b ↦ put_mul (M := models M) 0 a b

private theorem first_injective : Function.Injective (first M) :=
  fun _ _ he ↦ put_inj (M := models M) 0 he

/-- Insert a noncommuting pair at coordinate zero. -/
theorem noncomm (h : ∃ a b : M.G, a * b ≠ b * a) :
    ∃ a b : GroupOf (models M), a * b ≠ b * a := by
  obtain ⟨a, b, hab⟩ := h
  refine ⟨first M a, first M b, fun he ↦ hab (first_injective M ?_)⟩
  rwa [map_mul, map_mul]

/-- Twice a period of coordinate zero is a period of the whole tuple. -/
theorem torsion (h : ∀ a : M.G, ∃ n : ℕ, 0 < n ∧ a ^ n = 1) :
    ∀ a : GroupOf (models M), ∃ n : ℕ, 0 < n ∧ a ^ n = 1 := by
  intro a
  obtain ⟨n, hn, ha⟩ := h (a.val 0)
  refine ⟨n * 2, Nat.mul_pos hn (by decide), Subtype.ext ?_⟩
  funext i
  rw [Subgroup.coe_pow, Pi.pow_apply]
  change a.val i ^ (n * 2) = 1
  by_cases hi : i = 0
  · subst i
    have he : a.val 0 ^ n = 1 := ha
    rw [pow_mul, he, one_pow]
  have he : a.val i * a.val i = 1 := by simpa only [inv M i hi] using inv_mul_cancel (a.val i)
  rw [Nat.mul_comm, pow_mul, sq, he, one_pow]

/-- An element of infinite order at coordinate zero remains of infinite order. -/
theorem aperiodic (h : ∃ a : M.G, ∀ n : ℕ, 0 < n → a ^ n ≠ 1) :
    ∃ a : GroupOf (models M), ∀ n : ℕ, 0 < n → a ^ n ≠ 1 := by
  obtain ⟨a, ha⟩ := h
  refine ⟨first M a, fun n hn he ↦ ha n hn (first_injective M ?_)⟩
  rwa [map_pow, map_one]

/-- Inversion fixes a tuple when it fixes every coordinate. -/
theorem boolean (h : ∀ a : M.G, a⁻¹ = a) :
    ∀ a : GroupOf (models M), a⁻¹ = a := by
  intro a
  apply Subtype.ext
  funext i
  by_cases hi : i = 0
  · subst i
    exact h (a.val 0)
  exact inv M i hi (a.val i)

/-- A noninvolutory element at coordinate zero remains noninvolutory. -/
theorem nonbool (h : ∃ a : M.G, a⁻¹ ≠ a) :
    ∃ a : GroupOf (models M), a⁻¹ ≠ a := by
  obtain ⟨a, ha⟩ := h
  refine ⟨first M a, fun he ↦ ha (first_injective M ?_)⟩
  rwa [map_inv]

end TopologyByExample.Spaces.Incidence.FanLabels
