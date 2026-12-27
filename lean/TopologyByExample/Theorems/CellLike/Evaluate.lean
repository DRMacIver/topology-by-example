/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Operations

/-!
# Natural evaluation of additive operations

Read the value of a universal class at a homogeneous cohomology class
by pullback. This gives an additive operation on the completed graded
space by first projecting to the input degree. A single word acts by
its prescribed sequence of squares.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace SqOp

variable {X Y : SSet.{0}} {p q : ℕ}

theorem word_pull (w : SqWord p q) (x : H X) :
    act (Space.read p x) (ofWord w).val = Iterated.eval w.word (grade p x) :=
  Space.read_word p w.word x

theorem pull_add (a : SqOp p q) (x y : H X) :
    act (Space.read p (x + y)) a.val =
      act (Space.read p x) a.val + act (Space.read p y) a.val := by
  induction a using SqOp.induction_on with
  | zero => rw [Submodule.coe_zero, map_zero, map_zero, map_zero, add_zero]
  | word w => rw [word_pull, word_pull, word_pull, map_add, map_add]
  | add a b ha hb =>
    rw [Submodule.coe_add, map_add, map_add, map_add, ha, hb, add_add_add_comm]

theorem pull_zero (a : SqOp p q) (X : SSet.{0}) :
    act (Space.read p (0 : H X)) a.val = 0 := by
  have h := pull_add a (0 : H X) 0
  rwa [add_zero, twice_zero] at h

/-- Evaluate the indicated operation, extended by zero on other degrees. -/
def run (a : SqOp p q) : H X →ₗ[F] H X where
  toFun x := act (Space.read p x) a.val
  map_add' := a.pull_add
  map_smul' r x := by
    rcases F_cases r with e | e
    · rw [e, zero_smul, RingHom.id_apply, zero_smul, pull_zero]
    · rw [e, one_smul, RingHom.id_apply, one_smul]

theorem run_def (a : SqOp p q) (x : H X) : a.run x = act (Space.read p x) a.val := rfl

theorem run_word (w : SqWord p q) (x : H X) :
    (ofWord w).run x = Iterated.eval w.word (grade p x) := word_pull _ _

theorem run_pure (a : SqOp p q) (x : H X) : Pure q (a.run x).val :=
  pure_act (Space.read p x) a.pure

theorem run_add (a b : SqOp p q) (x : H X) :
    (a + b).run x = a.run x + b.run x := by
  rw [run_def, run_def, run_def, Submodule.coe_add, map_add]

theorem run_zero (x : H X) : (0 : SqOp p q).run x = 0 := by
  rw [run_def, Submodule.coe_zero, map_zero]

theorem run_smul (a : SqOp p q) (r : F) (x : H X) :
    (r • a).run x = r • a.run x := by
  rw [run_def, run_def, Submodule.coe_smul_of_tower, map_smul]

/-- Evaluation on a fixed cohomology class, linear in the operation. -/
def atClass (x : H X) : SqOp p q →ₗ[F] H X :=
  (act (Space.read p x)).comp (generated p q).subtype

theorem run_sum {I : Type*} (s : Finset I) (a : I → SqOp p q) (x : H X) :
    (∑ i ∈ s, a i).run x = ∑ i ∈ s, (a i).run x :=
  map_sum (atClass x) a s

theorem run_act (a : SqOp p q) (f : X ⟶ Y) (x : H Y) :
    a.run (act f x) = act f (a.run x) := by
  induction a using SqOp.induction_on with
  | zero => rw [run_zero, run_zero, map_zero]
  | word w => rw [run_word, run_word, grade_act, Iterated.eval_act]
  | add a b ha hb => rw [run_add, run_add, map_add, ha, hb]

theorem run_grade (a : SqOp p q) (x : H X) : a.run (grade p x) = a.run x := by
  induction a using SqOp.induction_on with
  | zero => rw [run_zero, run_zero]
  | word w => rw [run_word, run_word, (pure_grade _ _).grade_eq]
  | add a b ha hb => rw [run_add, run_add, ha, hb]

theorem run_fundamental (a : SqOp p q) : a.run (Space.fundamental p) = a.val := by
  induction a using SqOp.induction_on with
  | zero => rw [run_zero]; rfl
  | word w => rw [run_word, (Space.pure_fundamental _).grade_eq]; rfl
  | add a b ha hb => rw [run_add, ha, hb, Submodule.coe_add]

theorem run_classify (a : SqOp p q) {c : Co X} (hc : Normal p c) (hd : d c = 0) :
    act (Space.classify hc hd) a.val = a.run (cl c) := by
  rw [← Space.act_classify hc hd, run_act, run_fundamental]

theorem ext {a b : SqOp p q} (h : a.run (Space.fundamental p) = b.run (Space.fundamental p)) :
    a = b := Subtype.ext (a.run_fundamental.symm.trans (h.trans b.run_fundamental))

end SqOp

end TopologyByExample.CellLike
