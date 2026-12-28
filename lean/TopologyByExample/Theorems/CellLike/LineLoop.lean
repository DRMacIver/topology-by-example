/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LineProduct

/-!
# Extracting the linear term by a loop

Multiply by the first degree-one class on a product with the
degree-one classifier. A natural operation on this product has
linear coefficient its loop applied to the remaining class. We
only need to extract the coefficient, via the degree-one loop.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y B : SSet.{0}} {p q : ℕ} {x : Co X}

theorem integrate_comp {γ : Simplex 1 ⊗ X ⟶ Y}
    (hγ : along (0 : Fin 2) X ≫ γ = along (1 : Fin 2) X ≫ γ) (f : Y ⟶ B) (a : H B) :
    integrate (γ ≫ f) a = integrate γ (act f a) := by
  rw [act_def, integrate_cl hγ (by rw [d_pull, H.d_val, map_zero])]
  rfl

namespace Space

/-- One circuit in the first variable. -/
def circuit (X : SSet.{0}) : Simplex 1 ⊗ X ⟶ Space 1 ⊗ X :=
  classify normal_endpoint.diff (d_d _) ▷ X

theorem circuit_fst (X : SSet.{0}) :
    circuit X ≫ fst _ _ = fst _ X ≫ classify normal_endpoint.diff (d_d _) := rfl

theorem circuit_snd (X : SSet.{0}) :
    circuit X ≫ snd _ _ = snd _ X := rfl

theorem circuit_ends (X : SSet.{0}) :
    along (0 : Fin 2) X ≫ circuit X = along (1 : Fin 2) X ≫ circuit X := by
  apply CartesianMonoidalCategory.hom_ext
  · rw [Category.assoc, Category.assoc, circuit_fst]
    apply ext
    simp only [pull_comp, pull_classify, ← d_pull, endpoint_zero, endpoint_one, map_zero,
      d_unitCo]
  · rw [Category.assoc, Category.assoc, circuit_snd, along_snd, along_snd]

/-- Cup with the universal cocycle, in a new variable. -/
def cross (x : Co X) : Co (Space 1 ⊗ X) :=
  cup (pull (fst _ X) (generator 1)) (pull (snd _ X) x)

theorem cross_normal (hx : Normal p x) : Normal (p + 1) (cross x) := by
  rw [Nat.add_comm]
  exact ((normal_generator 1).pull _).cup (hx.pull _)

theorem cross_cycle (hx : d x = 0) : d (cross x) = 0 :=
  cycle_cup (by rw [d_pull, closed_generator, map_zero]) (by rw [d_pull, hx, map_zero])

theorem cross_cl (hx : d x = 0) : cl (cross x) =
    act (fst _ X) (fundamental 1) * act (snd _ X) (cl x) := by
  rw [fundamental, act_cl _ (closed_generator _), act_cl _ hx,
    H.cl_mul (by rw [d_pull, closed_generator, map_zero]) (by rw [d_pull, hx, map_zero])]
  rfl

theorem circuit_cross (hx : Normal p x) (hd : d x = 0) :
    circuit X ≫ classify (cross_normal hx) (cross_cycle hd) = traverse hx := by
  apply ext
  rw [pull_comp, pull_classify, traverse, pull_classify, cross, ← cup_pull, ← pull_comp,
    ← pull_comp, circuit_fst, circuit_snd, pull_comp, pull_classify, interpolate,
    d_cup, d_pull, d_pull, hd, map_zero, map_zero, add_zero]

end Space

theorem SqOp.line_loop (a : SqOp (p + 1) (q + 1)) {y : H X} (hy : Pure p y.val) :
    (loop a).run y = integrate (Space.circuit X)
      (a.run (act (fst (Space 1) X) (Space.fundamental 1) * act (snd (Space 1) X) y)) := by
  have hn := Normal.from_class hy
  have hd := H.d_val y
  have h := loop_run a hn hd
  rw [H.cl_val_eq, ← Space.circuit_cross hn hd, integrate_comp (Space.circuit_ends _),
    run_classify, Space.cross_cl hd, H.cl_val_eq] at h
  rw [h]

end TopologyByExample.CellLike
