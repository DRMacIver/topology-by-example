/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PolynomialSquare
public import TopologyByExample.Theorems.CellLike.LoopKernel
public import Mathlib.Algebra.BigOperators.Fin

/-!
# Products of degree-one classes

Every product of this kind is pulled back from a universal
product on an elementary abelian classifying space. In particular
a nonvanishing operation on such products can be detected on
a space with polynomial cohomology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y : SSet.{0}} {p q : ℕ} {x y : H X}

theorem act_prod {I : Type*} (f : X ⟶ Y) (x : I → H Y) (s : Finset I) :
    act f (∏ i ∈ s, x i) = ∏ i ∈ s, act f (x i) :=
  map_prod (actAlg f) x s

/-- A product of p classes of degree one. -/
def LineProduct (p : ℕ) (x : H X) : Prop :=
  ∃ z : Fin p → H X, (∀ i, Pure 1 (z i).val) ∧ ∏ i, z i = x

namespace LineProduct

theorem unit (X : SSet.{0}) : LineProduct 0 (1 : H X) :=
  ⟨Fin.elim0, fun i ↦ Fin.elim0 i, Fin.prod_univ_zero _⟩

theorem eq_one (h : LineProduct 0 x) : x = 1 := by
  obtain ⟨z, _, rfl⟩ := h
  exact Fin.prod_univ_zero _

theorem cons (hx : Pure 1 x.val) (hy : LineProduct p y) : LineProduct (p + 1) (x * y) := by
  obtain ⟨z, hz, rfl⟩ := hy
  refine ⟨Fin.cons x z, ?_, ?_⟩
  · intro i
    cases i using Fin.cases with
    | zero => simpa using hx
    | succ i => simpa using hz i
  · rw [Fin.prod_univ_succ]
    simp

theorem split (h : LineProduct (p + 1) x) :
    ∃ y z : H X, Pure 1 y.val ∧ LineProduct p z ∧ y * z = x := by
  obtain ⟨z, hz, rfl⟩ := h
  exact ⟨z 0, _, hz 0, ⟨fun i ↦ z i.succ, fun _ ↦ hz _, rfl⟩, (Fin.prod_univ_succ _).symm⟩

theorem pure (h : LineProduct p x) : Pure p x.val := by
  obtain ⟨z, hz, rfl⟩ := h
  simpa using H.pure_prod (g := fun _ ↦ 1) (s := Finset.univ) (v := z) fun i _ ↦ hz i

theorem pull (h : LineProduct p x) (f : Y ⟶ X) : LineProduct p (act f x) := by
  obtain ⟨z, hz, rfl⟩ := h
  exact ⟨_, fun i ↦ pure_act f (hz i), (act_prod _ _ _).symm⟩

theorem pow (hx : Pure 1 x.val) (p : ℕ) : LineProduct p (x ^ p) := by
  induction p with
  | zero => rw [pow_zero]; exact unit X
  | succ p ih => rw [pow_succ']; exact cons hx ih

/-- The universal product. -/
def lines (p : ℕ) : H (EM (fun _ : Fin p ↦ 1)) :=
  ∏ i, (Classifier.fundamental (fun _ : Fin p ↦ 1)).val i

theorem universal (p : ℕ) : LineProduct p (lines p) :=
  ⟨_, (Classifier.fundamental (fun _ : Fin p ↦ 1)).pure, rfl⟩

theorem classify (h : LineProduct p x) :
    ∃ f : X ⟶ EM (fun _ : Fin p ↦ 1), act f (lines p) = x := by
  obtain ⟨z, hz, rfl⟩ := h
  let g := fun _ : Fin p ↦ 1
  have ha : Admissible g True (fun i ↦ (z i).val) :=
    fun i ↦ ⟨Normal.from_class (hz i), fun _ ↦ H.d_val _⟩
  refine ⟨Classifier.classify ha, ?_⟩
  rw [lines, act_prod]
  apply Finset.prod_congr rfl
  intro i _
  simp only [Classifier.fundamental]
  rw [act_cl _ (Classifier.cycle _ _), Classifier.pull_classify, H.cl_val_eq]

theorem vanish_lift (a : SqOp p q) (h : a.run (lines p) = 0) (hx : LineProduct p x) :
    a.run x = 0 := by
  obtain ⟨f, rfl⟩ := hx.classify
  rw [SqOp.run_act, h, map_zero]

end LineProduct

end TopologyByExample.CellLike
