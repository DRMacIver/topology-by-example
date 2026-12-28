/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GradedSpan

/-!
# Algebras spanned by square-free monomials

Suppose the span of the generators is closed under squaring.
Then the span of their square-free products is a subalgebra.
Replacing the generators by another family with the same span
therefore leaves this subalgebra unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Family

variable {X : SSet.{0}} {I J : Type*} {p q : ℕ} {x y : H X} (U : Family X I)

/-- Squaring preserves the span of the generators. -/
def SquareClosed : Prop :=
  ∀ ⦃p⦄ ⦃x⦄, x ∈ U.span p → x * x ∈ U.span (p + p)

theorem simple_unit : (1 : H X) ∈ U.simple.span 0 := by
  have h := U.simple.val_mem ∅
  rwa [U.simple_deg_empty, U.simple_val_empty] at h

theorem span_le_simple (p : ℕ) : U.span p ≤ U.simple.span p := by
  apply span_le
  intro i hi
  have h := U.simple.val_mem {i}
  simpa only [simple, sum_singleton, prod_singleton, hi] using h

variable {U} {V : Family X J}

namespace SquareClosed

theorem val_word (h : U.SquareClosed) (i : I) (s : Finset I) :
    U.val i * U.simple.val s ∈ U.simple.span (U.deg i + U.simple.deg s) := by
  classical
  induction s using Finset.strongInductionOn generalizing i with
  | _ s ih =>
    by_cases hi : i ∈ s
    · rw [U.simple_deg_erase hi, U.simple_val_erase hi, ← mul_assoc, ← add_assoc]
      have hz := h (U.val_mem i)
      refine span_induction (motive := fun x ↦ x * U.simple.val (s.erase i) ∈
        U.simple.span (U.deg i + U.deg i + U.simple.deg (s.erase i))) hz ?_ ?_ ?_
      · rw [zero_mul]; exact Submodule.zero_mem _
      · intro j hj
        rw [← hj]
        exact ih _ (erase_ssubset hi) _
      · intro x y hx hy
        rw [add_mul]; exact Submodule.add_mem _ hx hy
    · have hz := U.simple.val_mem (s.cons i hi)
      rwa [U.simple_deg_cons, U.simple_val_cons] at hz

theorem val_mul (h : U.SquareClosed) (i : I) (hy : y ∈ U.simple.span q) :
    U.val i * y ∈ U.simple.span (U.deg i + q) := by
  refine span_induction (motive := fun y ↦ U.val i * y ∈ U.simple.span (U.deg i + q))
    hy ?_ ?_ ?_
  · rw [mul_zero]; exact Submodule.zero_mem _
  · intro s hs; rw [← hs]; exact h.val_word i s
  · intro _ _ hu hv; rw [mul_add]; exact Submodule.add_mem _ hu hv

theorem word_mul (h : U.SquareClosed) (s : Finset I) (hy : y ∈ U.simple.span q) :
    U.simple.val s * y ∈ U.simple.span (U.simple.deg s + q) := by
  induction s using Finset.cons_induction with
  | empty => rwa [U.simple_deg_empty, U.simple_val_empty, one_mul, zero_add]
  | cons i s hi ih =>
    rw [U.simple_deg_cons, U.simple_val_cons, add_assoc, mul_assoc]
    exact h.val_mul i ih

theorem mul (h : U.SquareClosed) (hx : x ∈ U.simple.span p) (hy : y ∈ U.simple.span q) :
    x * y ∈ U.simple.span (p + q) := by
  refine span_induction (motive := fun x ↦ x * y ∈ U.simple.span (p + q)) hx ?_ ?_ ?_
  · rw [zero_mul]; exact Submodule.zero_mem _
  · intro s hs; rw [← hs]; exact h.word_mul s hy
  · intro _ _ hu hv; rw [add_mul]; exact Submodule.add_mem _ hu hv

theorem contains (h : U.SquareClosed) (hv : ∀ j, V.val j ∈ U.simple.span (V.deg j))
    (p : ℕ) : V.simple.span p ≤ U.simple.span p := by
  apply span_mono
  intro s
  induction s using Finset.cons_induction with
  | empty => rw [V.simple_deg_empty, V.simple_val_empty]; exact U.simple_unit
  | cons i s hi ih =>
    rw [V.simple_deg_cons, V.simple_val_cons]
    exact h.mul (hv i) ih

theorem simple_mono (h : U.SquareClosed) (hv : ∀ n, V.span n ≤ U.span n) (p : ℕ) :
    V.simple.span p ≤ U.simple.span p :=
  h.contains (fun i ↦ U.span_le_simple _ (hv _ (V.val_mem i))) _

theorem transfer (h : U.SquareClosed) (e : ∀ n, U.span n = V.span n) : V.SquareClosed := by
  intro p x hx
  rw [← e] at hx ⊢
  exact h hx

theorem simple_eq (h : U.SquareClosed) (e : ∀ n, U.span n = V.span n) (p : ℕ) :
    U.simple.span p = V.simple.span p :=
  le_antisymm ((h.transfer e).simple_mono (fun n ↦ (e n).le) _)
    (h.simple_mono (fun n ↦ (e n).ge) _)

end SquareClosed

end Family

end TopologyByExample.CellLike
