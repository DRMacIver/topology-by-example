/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.8: addition, multiplication and exponentiation of ordinals

The item says that the three ordinal operations are well-defined binary operations on the ordinals. Each
operation is defined by recursion on its second argument, through the book's clauses (the glossary
predicates `IsOrdinalAddClauses`, `IsOrdinalMulClauses` and `IsOrdinalPowClauses`). We read "well-defined"
as existence and uniqueness of an operation satisfying those clauses. For addition and multiplication the
statements say that this unique operation is Mathlib's `+` and `*`. For exponentiation the book's clauses
give `0 ^ ω = 1` (the limit clause takes the supremum of the values `0 ^ n`, which include `0 ^ 0 = 1`),
whereas Mathlib's `^` gives `0` at base `0` and a limit. So the statements say that the book's operation is
unique and agrees with Mathlib's `^` whenever the base is non-zero, and do not claim that Mathlib's `^`
satisfies the clauses at base `0`. The class of all ordinals is the type `Ordinal.{u}` here, as in the
glossary. Existence and uniqueness are proved here by transfinite induction on the second argument, which
is the content of the book's appeal to the Transfinite Recursion Theorem: two operations satisfying the
clauses agree at every second argument. Existence for addition and multiplication is witnessed by Mathlib's
operations, and existence for exponentiation by an explicit operation that agrees with Mathlib's `^` at
non-zero base. No part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Two binary operations on the ordinals are equal as soon as they agree at a second argument whenever they
agree at all smaller second arguments (transfinite induction on the second argument). -/
private theorem eq_of_step {f g : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hstep : ∀ a b, (∀ d, d < b → f a d = g a d) → f a b = g a b) : f = g := by
  funext a b
  induction b using WellFoundedLT.induction with
  | ind j ih => exact hstep a j ih

/-- Two operations satisfying the addition clauses are equal. -/
private theorem add_clauses_unique {f g : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hf : IsOrdinalAddClauses f) (hg : IsOrdinalAddClauses g) : f = g := by
  refine eq_of_step fun a j ih => ?_
  obtain ⟨hf0, hfs, hfl⟩ := hf
  obtain ⟨hg0, hgs, hgl⟩ := hg
  rcases Ordinal.zero_or_succ_or_isSuccLimit j with rfl | ⟨c, rfl⟩ | hj
  · rw [hf0, hg0]
  · rw [hfs, hgs, ih c (Order.lt_succ c)]
  · rw [hfl a j hj, hgl a j hj]
    exact iSup_congr fun d => ih _ d.2

/-- Two operations satisfying the multiplication clauses are equal. -/
private theorem mul_clauses_unique {f g : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hf : IsOrdinalMulClauses f) (hg : IsOrdinalMulClauses g) : f = g := by
  refine eq_of_step fun a j ih => ?_
  obtain ⟨hf0, hfs, hfl⟩ := hf
  obtain ⟨hg0, hgs, hgl⟩ := hg
  rcases Ordinal.zero_or_succ_or_isSuccLimit j with rfl | ⟨c, rfl⟩ | hj
  · rw [hf0, hg0]
  · rw [hfs, hgs, ih c (Order.lt_succ c)]
  · rw [hfl a j hj.isSuccPrelimit, hgl a j hj.isSuccPrelimit]
    exact iSup_congr fun d => ih _ d.2

/-- Two operations satisfying the exponentiation clauses are equal. -/
private theorem pow_clauses_unique {f g : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hf : IsOrdinalPowClauses f) (hg : IsOrdinalPowClauses g) : f = g := by
  refine eq_of_step fun a j ih => ?_
  obtain ⟨hf0, hfs, hfl⟩ := hf
  obtain ⟨hg0, hgs, hgl⟩ := hg
  rcases Ordinal.zero_or_succ_or_isSuccLimit j with rfl | ⟨c, rfl⟩ | hj
  · rw [hf0, hg0]
  · rw [hfs, hgs, ih c (Order.lt_succ c)]
  · rw [hfl a j hj, hgl a j hj]
    exact iSup_congr fun d => ih _ d.2

open scoped Classical in
/-- The operation used as the witness for exponentiation: it is Mathlib's `^` at non-zero base, and at
base `0` it takes the value `0` at successors and `1` at zero and at limits, as the book's clauses require. -/
private noncomputable def powWitness (a b : Ordinal.{u}) : Ordinal.{u} :=
  if a = 0 then (if ∃ c : Ordinal.{u}, Order.succ c = b then 0 else 1) else a ^ b

/-- The witness satisfies the book's clauses for exponentiation. -/
private theorem powWitness_of_ne_zero (a b : Ordinal.{u}) (ha : a ≠ 0) : powWitness a b = a ^ b := by
  simp [powWitness, ha]

/-- No successor is the zero ordinal. -/
private theorem succ_ne_zero_ordinal (c : Ordinal.{u}) : Order.succ c ≠ 0 :=
  fun hc => Order.succ_ne_bot c (hc.trans Ordinal.bot_eq_zero.symm)

/-- No ordinal `c` has successor `0`, so the zero ordinal is not a successor. -/
private theorem not_exists_succ_eq_zero : ¬ ∃ c : Ordinal.{u}, Order.succ c = 0 :=
  fun ⟨c, hc⟩ => succ_ne_zero_ordinal c hc

/-- The witness takes only the values `0` and `1` at base `0`. -/
private theorem powWitness_zero_base_le_one (x : Ordinal.{u}) : powWitness 0 x ≤ 1 := by
  unfold powWitness
  split_ifs <;> simp_all

private theorem powWitness_clauses : IsOrdinalPowClauses (powWitness.{u}) := by
  have hp : ∀ a b : Ordinal.{u}, a ≠ 0 → powWitness a b = a ^ b := powWitness_of_ne_zero
  refine ⟨fun a => ?_, fun a b => ?_, fun a b hb => ?_⟩
  · by_cases ha : a = 0
    · subst ha
      simp only [powWitness, ↓reduceIte, not_exists_succ_eq_zero]
    · rw [hp a 0 ha]
      exact (ordinal_pow_clauses_of_ne_zero ha).1
  · by_cases ha : a = 0
    · subst ha
      have hex : ∃ c : Ordinal.{u}, Order.succ c = Order.succ b := ⟨b, rfl⟩
      have h1 : powWitness 0 (Order.succ b) = 0 := by
        simp only [powWitness, ↓reduceIte, hex]
      rw [h1, mul_zero]
    · rw [hp a _ ha, hp a b ha]
      exact (ordinal_pow_clauses_of_ne_zero ha).2.1 b
  · by_cases ha : a = 0
    · subst ha
      have hnot : ¬ ∃ c : Ordinal.{u}, Order.succ c = b := by
        rintro ⟨c, rfl⟩
        exact Order.not_isSuccLimit_succ c hb
      have hval : powWitness 0 b = 1 := by
        simp only [powWitness, ↓reduceIte, hnot]
      have h00 : powWitness 0 0 = 1 := by
        simp only [powWitness, ↓reduceIte, not_exists_succ_eq_zero]
      have hbdd : BddAbove (Set.range fun d : Set.Iio b => powWitness 0 (d : Ordinal.{u})) :=
        ⟨1, by rintro _ ⟨d, rfl⟩; exact powWitness_zero_base_le_one _⟩
      rw [hval]
      refine le_antisymm ?_ ?_
      · exact le_ciSup_of_le hbdd (⟨0, hb.pos⟩ : Set.Iio b) h00.symm.le
      · exact ciSup_le' fun d => powWitness_zero_base_le_one _
    · simp only [hp _ _ ha]
      exact (ordinal_pow_clauses_of_ne_zero ha).2.2 b hb

/-- Two operations satisfying the exponentiation clauses are equal to the witness. -/
private theorem pow_clauses_eq_witness {f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}}
    (hf : IsOrdinalPowClauses f) : f = powWitness.{u} :=
  pow_clauses_unique hf powWitness_clauses

/-- Halbeisen 3.8 (addition). There is exactly one binary operation on the ordinals that satisfies the
book's clauses for addition. -/
theorem ordinal_addition_exists_unique_operation :
    ∃! f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalAddClauses f :=
  ⟨(· + ·), ordinal_add_clauses, fun _ hf => add_clauses_unique hf ordinal_add_clauses⟩

/-- Halbeisen 3.8 (addition). The operation with the book's clauses for addition is Mathlib's addition,
and no other operation satisfies those clauses. -/
theorem ordinal_addition_is_mathlib_addition :
    IsOrdinalAddClauses (· + ·) ∧
      ∀ f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalAddClauses f → f = (· + ·) :=
  ⟨ordinal_add_clauses, fun _ hf => add_clauses_unique hf ordinal_add_clauses⟩

/-- Halbeisen 3.8 (multiplication). There is exactly one binary operation on the ordinals that satisfies
the book's clauses for multiplication. -/
theorem ordinal_multiplication_exists_unique_operation :
    ∃! f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalMulClauses f :=
  ⟨(· * ·), ordinal_mul_clauses, fun _ hf => mul_clauses_unique hf ordinal_mul_clauses⟩

/-- Halbeisen 3.8 (multiplication). The operation with the book's clauses for multiplication is Mathlib's
multiplication, and no other operation satisfies those clauses. -/
theorem ordinal_multiplication_is_mathlib_multiplication :
    IsOrdinalMulClauses (· * ·) ∧
      ∀ f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalMulClauses f → f = (· * ·) :=
  ⟨ordinal_mul_clauses, fun _ hf => mul_clauses_unique hf ordinal_mul_clauses⟩

/-- Halbeisen 3.8 (exponentiation). There is exactly one binary operation on the ordinals that satisfies
the book's clauses for exponentiation. -/
theorem ordinal_exponentiation_exists_unique_operation :
    ∃! f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalPowClauses f :=
  ⟨powWitness, powWitness_clauses, fun _ hf => pow_clauses_eq_witness hf⟩

/-- Halbeisen 3.8 (exponentiation). Every operation satisfying the book's clauses for exponentiation agrees
with Mathlib's exponentiation whenever the base is non-zero. -/
theorem ordinal_exponentiation_agrees_with_mathlib_of_ne_zero :
    ∀ f : Ordinal.{u} → Ordinal.{u} → Ordinal.{u}, IsOrdinalPowClauses f →
      ∀ a b : Ordinal.{u}, a ≠ 0 → f a b = a ^ b := by
  intro f hf a b ha
  rw [pow_clauses_eq_witness hf]
  exact powWitness_of_ne_zero a b ha

end Halbeisen
