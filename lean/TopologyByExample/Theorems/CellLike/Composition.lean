/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Evaluate

/-!
# Composition of square operations

Evaluate an operation on a second operation's universal class.
Concatenating words shows this class belongs to the prescribed
subspace. Naturality then identifies its action on all spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace SqOp

variable {X : SSet.{0}} {n p q r : ℕ}

theorem word_comp (v : SqWord q r) (w : SqWord p q) :
    (ofWord v).run (ofWord w).val = (ofWord (v.comp w)).val := by
  rw [run_word, (ofWord w).pure.grade_eq, value_ofWord, value_ofWord]
  change Iterated.eval v.word (Iterated.eval w.word (Space.fundamental p)) =
    Iterated.eval (v.word ++ w.word) (Space.fundamental p)
  rw [Iterated.eval_append]

theorem comp_mem (a : SqOp q r) (b : SqOp p q) : a.run b.val ∈ generated p r := by
  induction a using induction_on with
  | zero => rw [run_zero]; exact (generated p r).zero_mem
  | add u v hu hv => rw [run_add]; exact (generated p r).add_mem hu hv
  | word v =>
    induction b using induction_on with
    | zero => rw [Submodule.coe_zero, map_zero]; exact (generated p r).zero_mem
    | word w => rw [word_comp]; exact (ofWord _).property
    | add x y hx hy =>
      rw [Submodule.coe_add, map_add]
      exact (generated p r).add_mem hx hy

/-- Composition, applying the right-hand operation first. -/
def comp (a : SqOp q r) (b : SqOp p q) : SqOp p r := ⟨_, a.comp_mem b⟩

theorem comp_val (a : SqOp q r) (b : SqOp p q) : (a.comp b).val = a.run b.val := rfl

theorem run_comp (a : SqOp q r) (b : SqOp p q) (x : H X) :
    (a.comp b).run x = a.run (b.run x) := by
  rw [run_def (a.comp b), comp_val, run_def b, run_act]

theorem comp_word (v : SqWord q r) (w : SqWord p q) :
    (ofWord v).comp (ofWord w) = ofWord (v.comp w) :=
  Subtype.ext (word_comp v w)

theorem assoc (a : SqOp q r) (b : SqOp p q) (c : SqOp n p) :
    (a.comp b).comp c = a.comp (b.comp c) := by
  apply Subtype.ext
  rw [comp_val, run_comp, comp_val, comp_val]

/-- The operation acting as the identity in its degree. -/
def id (p : ℕ) : SqOp p p := ofWord (SqWord.id p)

theorem id_val (p : ℕ) : (id p).val = Space.fundamental p := rfl

theorem run_id (x : H X) : (id p).run x = grade p x := run_word (SqWord.id p) _

theorem id_comp (a : SqOp p q) : (id q).comp a = a := by
  apply Subtype.ext
  rw [comp_val, run_id, a.pure.grade_eq]

theorem comp_id (a : SqOp p q) : a.comp (id p) = a := by
  apply Subtype.ext
  rw [comp_val, id_val, run_fundamental]

theorem add_comp (a b : SqOp q r) (c : SqOp p q) :
    (a + b).comp c = a.comp c + b.comp c := by
  apply Subtype.ext
  rw [Submodule.coe_add, comp_val, comp_val, comp_val, run_add]

theorem comp_add (a : SqOp q r) (b c : SqOp p q) :
    a.comp (b + c) = a.comp b + a.comp c := by
  apply Subtype.ext
  rw [Submodule.coe_add, comp_val, comp_val, comp_val, Submodule.coe_add, map_add]

theorem zero_comp (b : SqOp p q) : (0 : SqOp q r).comp b = 0 := by
  apply Subtype.ext
  rw [comp_val, run_zero, Submodule.coe_zero]

theorem comp_zero (a : SqOp q r) : a.comp (0 : SqOp p q) = 0 := by
  apply Subtype.ext
  rw [comp_val, Submodule.coe_zero, map_zero, Submodule.coe_zero]

end SqOp

end TopologyByExample.CellLike
