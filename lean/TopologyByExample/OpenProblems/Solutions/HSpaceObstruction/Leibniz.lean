/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Cap
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Twist
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Graded

/-!
# A cap operator acts as a graded derivation

Let a cocycle pair primitively with the product of cycles. Subtracting the two
terms of the graded Leibniz rule from the cap of the product gives a natural
operation with trivial scalar pairing. Its values on cycles are boundaries.
The argument does not require associativity of the multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- Existence of a natural cross product over a base, preserving total degree. -/
theorem exists_cross (K X : Type) [Field K] [TopologicalSpace X] :
    Nonempty (Cross K X) := by
  let u : Total K X →ₗ[K] Total K X →ₗ[K] K := aug.smulRight aug
  obtain ⟨F, hd, ha⟩ := chain_op .both 1 u (by intros; simp [diff_apply, u])
  apply graded_cross F
  · intro A B _ _ f g x y
    rw [hd, one_smul]
  · intro A B _ _ f g x y
    rw [ha]
    simp [u]

variable {a : Total K X →ₗ[K] K} {k : ℕ}
  (F : Cross K X) (μ : C(X × X, X)) (D : Cap a ((-1 : K) ^ k))

private def errorApp (f : C(A, X)) (g : C(B, X)) :
    Total K A →ₗ[K] Total K B →ₗ[K] Total K (A × B) :=
  (F.app f g).compr₂ (D.app (μ.comp (f.prodMap g))) -
    ((F.app f g).comp (D.app f) + ((F.app f g).comp (twist k)).compl₂ (D.app g))

private theorem errorApp_apply (f : C(A, X)) (g : C(B, X)) (x : Total K A) (y : Total K B) :
    errorApp F μ D f g x y =
      D.app (μ.comp (f.prodMap g)) (F.app f g x y) -
        (F.app f g (D.app f x) y + F.app f g (twist k x) (D.app g y)) := rfl

private def errorOp : Op K X .both where
  app := errorApp F μ D
  nat f g p q x y := by
    rw [errorApp_apply, errorApp_apply, F.nat, D.nat, D.nat, D.nat, twist_push,
      F.nat, F.nat, map_sub, map_add]
    rfl

private theorem chain_rule_error : ChainRule (errorOp F μ D) ((-1 : K) ^ k) := by
  intro A B _ _ f g x y
  change bd (errorApp F μ D f g x y) = (-1 : K) ^ k • diff (errorApp F μ D f g) x y
  have hs : (-1 : K) ^ k * (-1 : K) ^ k = 1 := by simp [← mul_pow]
  simp only [diff_apply, errorApp_apply, map_sub, map_add, D.boundary, F.boundary,
    D.sign, parity_twist, twist_bd, map_smul, LinearMap.smul_apply,
    smul_sub, smul_add, smul_smul, hs, one_smul]
  abel

/-- The cap of a product of cycles is homologous to the signed sum of the
two products with a capped factor. -/
theorem leibniz
    (hp : ∀ x y, bd x = 0 → bd y = 0 →
      a (push μ (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
        a x * aug y + aug x * a y)
    (x y : Total K X) (hx : bd x = 0) (hy : bd y = 0) :
    let i := ContinuousMap.id X
    ∃ z, D.app i (push μ (F.app i i x y)) -
      (push μ (F.app i i (D.app i x) y) + push μ (F.app i i (twist k x) (D.app i y))) =
        bd z := by
  let i := ContinuousMap.id X
  have he : μ.comp (i.prodMap i) = μ := rfl
  have h (u v : Total K X) (hu : bd u = 0) (hv : bd v = 0) :
      aug ((errorOp F μ D).app i i u v) = 0 := by
    change aug (errorApp F μ D i i u v) = 0
    rw [errorApp_apply, he, map_sub, map_add, D.augmentation, F.augmentation, F.augmentation,
      aug_twist, D.augmentation, D.augmentation, push_id, push_id, hp u v hu hv, sub_self]
  obtain ⟨z, hz⟩ := null_op (errorOp F μ D) _ (by simp [← mul_pow])
    (chain_rule_error F μ D) h x y hx hy
  change errorApp F μ D i i x y = bd z at hz
  rw [errorApp_apply, he] at hz
  refine ⟨push μ z, ?_⟩
  rw [bd_push, ← hz, map_sub, map_add, D.nat, ContinuousMap.id_comp]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
