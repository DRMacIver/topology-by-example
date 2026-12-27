/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Frame
public import TopologyByExample.Theorems.CellLike.PrimitiveBasis

/-!
# Universal evaluation and addition

Pulling the fundamental class back by the map associated to a
cohomology class recovers its homogeneous component. The fundamental
class is primitive under the simplicial sum of cocycles, and so are
all iterated squares.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X : SSet.{0}} {n : ℕ} {a : Co X} {x : H X}

theorem pure_grade (n : ℕ) (x : H X) : Pure n (grade n x).val := by
  rw [grade_val]
  exact pure_part _ _

theorem Pure.grade_eq (hx : Pure n x.val) : grade n x = x := by
  rw [grade_def, hx.part_eq, H.cl_val_eq]

namespace Space

/-- The simplicial map determined by a single normalized cocycle. -/
def classify (ha : Normal n a) (hd : d a = 0) : X ⟶ Space n :=
  Classifier.classify (g := fun _ : Unit ↦ n) (P := True) (a := fun _ ↦ a)
    fun _ ↦ ⟨ha, fun _ ↦ hd⟩

theorem pull_classify (ha : Normal n a) (hd : d a = 0) :
    pull (classify ha hd) (generator n) = a := Classifier.pull_classify _ ()

theorem act_classify (ha : Normal n a) (hd : d a = 0) :
    act (classify ha hd) (fundamental n) = cl a := by
  rw [fundamental, act_cl _ (closed_generator _), pull_classify]

theorem ext {u v : X ⟶ Space n} (h : pull u (generator n) = pull v (generator n)) : u = v :=
  Classifier.ext_em fun _ ↦ h

/-- Classify the fixed representative of a homogeneous component. -/
def read (n : ℕ) (x : H X) : X ⟶ Space n :=
  classify (Normal.from_class (pure_grade n x)) (H.d_val _)

theorem read_fundamental (n : ℕ) (x : H X) :
    act (read n x) (fundamental n) = grade n x := by
  rw [read, act_classify, H.cl_val_eq]

theorem read_word (n : ℕ) (w : List ℕ) (x : H X) :
    act (read n x) (Iterated.eval w (fundamental n)) = Iterated.eval w (grade n x) := by
  rw [← Iterated.eval_act, read_fundamental]

theorem fundamental_ne_zero (n : ℕ) : fundamental n ≠ 0 := by
  cases n with
  | zero =>
    intro he
    have e := act_classify (Normal.one (Simplex 0)) (d_unitCo _)
    rw [he, map_zero] at e
    exact H.one_ne_zero (Simplex.origin 0) e.symm
  | succ n =>
    let A := frame n
    obtain ⟨i, hi⟩ := A.empty
    have h := A.simple.nonzero
      (A.simple.independent_of_simple (A.simple_basis.independent _)) (i := (0, i)) rfl
    have e : A.simpleWord (0, i) = [] := by simp [Frame.simpleWord, Iterated.dyadic, hi]
    rw [evaluate_value, e, Iterated.eval_nil] at h
    exact h

/-- Simplicial addition of two cocycles. -/
def plus (n : ℕ) : Space n ⊗ Space n ⟶ Space n :=
  let h := normal_generator n
  classify ((h.pull (fst _ _)).add (h.pull (snd _ _)))
    (by rw [map_add, d_pull, d_pull, closed_generator, map_zero, map_zero, add_zero])

theorem fundamental_primitive (n : ℕ) : Primitive (plus n) (fundamental n) := by
  unfold Primitive plus
  rw [act_classify, map_add, fundamental, act_cl _ (closed_generator _),
    act_cl _ (closed_generator _)]

theorem Frame.primitive (A : Frame n) (i : ℕ × A.Index) :
    Primitive (plus n) (A.simple.val i) := by
  rw [evaluate_value]
  exact (fundamental_primitive n).iterated _

end Space

end TopologyByExample.CellLike
