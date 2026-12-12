/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Leibniz

/-!
# Evaluating a cup square on a product

Let a map from X × X to Y restrict to the same map on both axes.
Suppose a cocycle on Y pairs with products as the sum of its restrictions
to the axes, weighted by augmentation. Its square then pairs with a
product of two copies of a positive-degree cycle as twice the square
of the pairing on a single axis.

We compute the square by applying the cocycle to its own cap operator.
The comparison of natural operations takes place over X even though
the cap operator is defined over Y.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ComplexPlane

open OpenProblems.Solutions.HSpaceObstruction

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {a : Total ℚ Y →ₗ[ℚ] ℚ} (D : Cap a 1) (F : Cross ℚ X)
  (μ : C(X × X, Y)) (i : C(X, Y))

private def defectMap {U V : Type} [TopologicalSpace U] [TopologicalSpace V]
    (f : C(U, X)) (g : C(V, X)) :
    Total ℚ U →ₗ[ℚ] Total ℚ V →ₗ[ℚ] Total ℚ (U × V) :=
  (F.app f g).compr₂ (D.app (μ.comp (f.prodMap g))) -
    ((F.app f g).comp (D.app (i.comp f)) + (F.app f g).compl₂ (D.app (i.comp g)))

private theorem defectMap_apply {U V : Type} [TopologicalSpace U] [TopologicalSpace V]
    (f : C(U, X)) (g : C(V, X)) (x : Total ℚ U) (y : Total ℚ V) :
    defectMap D F μ i f g x y =
      D.app (μ.comp (f.prodMap g)) (F.app f g x y) -
        (F.app f g (D.app (i.comp f) x) y + F.app f g x (D.app (i.comp g) y)) := rfl

private def defectOp : Op ℚ X .both where
  app := defectMap D F μ i
  nat f g p q x y := by
    rw [defectMap_apply, defectMap_apply, F.nat, D.nat, D.nat, D.nat,
      F.nat, F.nat, map_sub, map_add]
    rfl

private theorem chainRule_defect : ChainRule (defectOp D F μ i) 1 := by
  intro U V _ _ f g x y
  change bd (defectMap D F μ i f g x y) = 1 • diff (defectMap D F μ i f g) x y
  simp only [diff_apply, defectMap_apply, map_sub, map_add, D.boundary, F.boundary,
    D.sign, one_smul]
  abel

/-- The square of an even cocycle evaluated on a product of cycles. -/
theorem square_pairing (ha : ∀ w, a (bd w) = 0)
    (hp : ∀ x y, bd x = 0 → bd y = 0 →
      a (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
        aug y * a (push i x) + aug x * a (push i y))
    (x : Total ℚ X) (hx : bd x = 0) (h0 : aug x = 0) :
    a (D.app (ContinuousMap.id Y)
      (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x x))) =
        2 * (a (push i x)) ^ 2 := by
  let j := ContinuousMap.id X
  have he : μ.comp (j.prodMap j) = μ := rfl
  have h (u v : Total ℚ X) (hu : bd u = 0) (hv : bd v = 0) :
      aug ((defectOp D F μ i).app j j u v) = 0 := by
    change aug (defectMap D F μ i j j u v) = 0
    rw [defectMap_apply, he, show i.comp j = i from rfl, map_sub, map_add,
      D.augmentation, F.augmentation, F.augmentation, D.augmentation,
      D.augmentation, hp u v hu hv]
    ring
  obtain ⟨z, hz⟩ := null_op (defectOp D F μ i) 1 (one_mul 1)
    (chainRule_defect D F μ i) h x x hx hx
  change defectMap D F μ i j j x x = bd z at hz
  rw [defectMap_apply, he, show i.comp j = i from rfl] at hz
  have hd : bd (D.app i x) = 0 := by rw [D.boundary, hx, map_zero, smul_zero]
  have hw := congrArg (fun c ↦ a (push μ c)) hz
  rw [map_sub, map_add, map_sub, map_add, ← bd_push, ha, hp _ _ hd hx, hp _ _ hx hd,
    D.augmentation, h0, sub_eq_zero] at hw
  rw [D.nat, ContinuousMap.id_comp, hw]
  ring

end TopologyByExample.ComplexPlane
