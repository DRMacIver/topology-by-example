/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Transposition
public import TopologyByExample.Theorems.CellLike.FrobeniusOps

/-!
# Looping operations

Integrating around the universal loop defines a linear map on
operation spaces. Every word in the target is obtained from the
word with all indices shifted up by one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace SqOp

variable {X : SSet.{0}} {p q : ℕ}

/-- Integration on the universal loop. -/
def sigma (p : ℕ) : H (Space (p + 1)) →ₗ[F] H (Space p) :=
  integrate (Space.traverse (Space.normal_generator p))

theorem sigma_word (w : SqWord (p + 1) (q + 1)) :
    sigma p (ofWord w).val = Iterated.descent w.word (Space.fundamental p) :=
  Space.traverse_word (Space.normal_generator p) (Space.closed_generator p) w.word

theorem sigma_mem (a : SqOp (p + 1) (q + 1)) : sigma p a.val ∈ generated p q := by
  induction a using induction_on with
  | zero => rw [Submodule.coe_zero, map_zero]; exact (generated p q).zero_mem
  | add a b ha hb => rw [Submodule.coe_add, map_add]; exact (generated p q).add_mem ha hb
  | word w =>
    rw [sigma_word]
    rcases Iterated.descent_cases w.word with ⟨u, e⟩ | h
    · have hv := w.valid
      have hd := w.degree
      rw [e] at hv hd
      have h := Iterated.valid_of_shift hv
      rw [h.degree_shift] at hd
      rw [e, Iterated.descent_shift]
      exact (ofWord (⟨u, h, Nat.succ.inj hd⟩ : SqWord p q)).property
    · rw [h]
      exact (generated p q).zero_mem

/-- Lower both degrees by one. -/
def loop : SqOp (p + 1) (q + 1) →ₗ[F] SqOp p q :=
  ((sigma p).comp (generated (p + 1) (q + 1)).subtype).codRestrict _ sigma_mem

theorem loop_val (a : SqOp (p + 1) (q + 1)) : (loop a).val = sigma p a.val := rfl

theorem loop_word (w : SqWord (p + 1) (q + 1)) :
    (loop (ofWord w)).val = Iterated.descent w.word (Space.fundamental p) :=
  sigma_word w

theorem run_loop_word (w : SqWord (p + 1) (q + 1)) {x : H X} (hx : Pure p x.val) :
    (loop (ofWord w)).run x = Iterated.descent w.word x := by
  rw [run_def, loop_word]
  rcases Iterated.descent_cases w.word with ⟨u, e⟩ | h
  · rw [e, Iterated.descent_shift, Iterated.descent_shift, Space.read_word, hx.grade_eq]
  · rw [h, h, map_zero]

theorem loop_shift (w : SqWord p q) : loop (ofWord w.shift) = ofWord w := by
  apply Subtype.ext
  rw [loop_word]
  exact Iterated.descent_shift w.word (Space.fundamental p)

theorem loop_surjective (p q : ℕ) : Surjective (@loop p q) := by
  intro a
  induction a using induction_on with
  | zero => exact ⟨0, map_zero _⟩
  | word w => exact ⟨ofWord w.shift, loop_shift _⟩
  | add a b ha hb =>
    obtain ⟨a', rfl⟩ := ha
    obtain ⟨b', rfl⟩ := hb
    exact ⟨a' + b', map_add _ _ _⟩

theorem loop_run (a : SqOp (p + 1) (q + 1)) {x : Co X}
    (hx : Normal p x) (hd : d x = 0) :
    (loop a).run (cl x) = integrate (Space.traverse hx) a.val := by
  induction a using induction_on with
  | zero => rw [map_zero, run_zero, Submodule.coe_zero, map_zero]
  | add a b ha hb => rw [map_add, run_add, Submodule.coe_add, map_add, ha, hb]
  | word w =>
    rw [run_loop_word _ hx.pure.on_cl]
    exact (Space.traverse_word hx hd w.word).symm

end SqOp

end TopologyByExample.CellLike
