/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Bridge
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Comparison
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Graded
public import Mathlib.Topology.Homotopy.HSpaces

/-!
# The homotopy unit on singular chains

After projecting to one factor, the cross product induces multiplication by the augmentation
of the other factor on homology. Combining this with the unit homotopies gives a two-sided
unit for the induced product.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X A B : Type} [Field K] [TopologicalSpace X] [TopologicalSpace A] [TopologicalSpace B]

/-- Multiply chains by taking their cross product and pushing forward along the multiplication. -/
def mulChain (F : Cross K X) (μ : C(X × X, X)) : Total K X →ₗ[K] Total K X →ₗ[K] Total K X :=
  (F.app (ContinuousMap.id X) (ContinuousMap.id X)).compr₂ (push μ)

/-- The zero-chain of a point. -/
def pt (e : X) : Total K X := gen (ContinuousMap.const (Delta 0) e)

@[simp] theorem bd_pt (e : X) : bd (pt e : Total K X) = 0 := bd_gen_zero _

@[simp] theorem aug_pt (e : X) : aug (pt e : Total K X) = 1 := by simp [pt]

private def projectedRight (F : Cross K X) : Op K X .right where
  app f g := (F.app f g).compr₂ (push ContinuousMap.snd) - aug.smulRight LinearMap.id
  nat f g p q x y := by
    simp only [LinearMap.sub_apply, LinearMap.compr₂_apply, LinearMap.smulRight_apply,
      LinearMap.smul_apply, LinearMap.id_apply, F.nat, aug_push, map_sub, map_smul, push_push]
    rfl

private def projectedLeft (F : Cross K X) : Op K X .left where
  app f g := (F.app f g).compr₂ (push ContinuousMap.fst) - (aug.smulRight LinearMap.id).flip
  nat f g p q x y := by
    simp only [LinearMap.sub_apply, LinearMap.compr₂_apply, LinearMap.flip_apply,
      LinearMap.smulRight_apply, LinearMap.smul_apply, LinearMap.id_apply, F.nat, aug_push,
      map_sub, map_smul, push_push]
    rfl

private theorem projectedRight_apply (F : Cross K X) (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B) :
    (projectedRight F).app f g x y = push ContinuousMap.snd (F.app f g x y) - aug x • y := rfl

private theorem projectedLeft_apply (F : Cross K X) (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B) :
    (projectedLeft F).app f g x y = push ContinuousMap.fst (F.app f g x y) - aug y • x := rfl

private theorem hc_projectedRight (F : Cross K X) (n : ℕ) (x y : Total K X)
    (hx : bd x = 0) (hy : bd y = 0) :
    hc n (push ContinuousMap.snd (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
      aug x • hc n y := by
  have hd : ChainRule (projectedRight F) 1 := by
    intro A B _ _ f g a b
    simp only [one_smul, diff_apply, projectedRight_apply, map_sub, bd_push, F.boundary, map_add,
      map_smul, aug_bd, aug_parity, zero_smul, sub_zero]
    abel
  have ha (a b : Total K X) :
      aug ((projectedRight F).app (ContinuousMap.id X) (ContinuousMap.id X) a b) = 0 := by
    simp [projectedRight_apply, F.augmentation, smul_eq_mul]
  obtain ⟨z, hz⟩ := null_op (projectedRight F) 1 (one_mul 1) hd (fun a b _ _ ↦ ha a b) x y hx hy
  have h := congrArg (hc n) hz
  simpa only [projectedRight_apply, map_sub, map_smul, hc_bd, sub_eq_zero] using h

private theorem hc_projectedLeft (F : Cross K X) (n : ℕ) (x y : Total K X)
    (hx : bd x = 0) (hy : bd y = 0) :
    hc n (push ContinuousMap.fst (F.app (ContinuousMap.id X) (ContinuousMap.id X) x y)) =
      aug y • hc n x := by
  have hd : ChainRule (projectedLeft F) 1 := by
    intro A B _ _ f g a b
    simp only [one_smul, diff_apply, projectedLeft_apply, map_sub, bd_push, F.boundary, map_add,
      map_smul, aug_bd, zero_smul, sub_zero]
    abel
  have ha (a b : Total K X) :
      aug ((projectedLeft F).app (ContinuousMap.id X) (ContinuousMap.id X) a b) = 0 := by
    simp only [projectedLeft_apply, map_sub, aug_push, F.augmentation, map_smul, smul_eq_mul]
    exact sub_eq_zero.mpr (mul_comm _ _)
  obtain ⟨z, hz⟩ := null_op (projectedLeft F) 1 (one_mul 1) hd (fun a b _ _ ↦ ha a b) x y hx hy
  have h := congrArg (hc n) hz
  simpa only [projectedLeft_apply, map_sub, map_smul, hc_bd, sub_eq_zero] using h

/-- Multiplication by the homotopy unit on the left induces the identity on homology. -/
theorem left_unit (F : Cross K X) [HSpace X] (k : ℕ) (x : Total K X) (hx : bd x = 0) :
    hc k (mulChain F HSpace.hmul (pt HSpace.e) x) = hc k x := by
  let i := ContinuousMap.id X
  let c := ContinuousMap.const X (HSpace.e : X)
  let f : C(X, X) := HSpace.hmul.comp (c.prodMk i)
  let w : Total K (X × X) := F.app i i (pt HSpace.e) x
  have hw : bd w = 0 := by
    simp [w, F.boundary, diff_apply, hx]
  have hnat : w = push (Target.both.map c i) (F.app c i (pt HSpace.e) x) := by
    simpa [w, i, c, pt] using F.nat i i c i (pt HSpace.e) x
  have hpush : push HSpace.hmul w = push f (push ContinuousMap.snd w) := by
    simp only [hnat, push_push]
    rfl
  change hc k (push HSpace.hmul w) = hc k x
  rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero])]
  rw [show hc k (push ContinuousMap.snd w) = hc k x by
    simpa [w, i] using hc_projectedRight F k (pt HSpace.e) x (bd_pt _) hx]
  rw [singularHomologyMap_congr_homotopic K ⟨HSpace.eHmul.toHomotopy⟩,
    singularHomologyMap_id]
  rfl

/-- Multiplication by the homotopy unit on the right induces the identity on homology. -/
theorem right_unit (F : Cross K X) [HSpace X] (k : ℕ) (x : Total K X) (hx : bd x = 0) :
    hc k (mulChain F HSpace.hmul x (pt HSpace.e)) = hc k x := by
  let i := ContinuousMap.id X
  let c := ContinuousMap.const X (HSpace.e : X)
  let f : C(X, X) := HSpace.hmul.comp (i.prodMk c)
  let w : Total K (X × X) := F.app i i x (pt HSpace.e)
  have hw : bd w = 0 := by
    simp [w, F.boundary, diff_apply, hx]
  have hnat : w = push (Target.both.map i c) (F.app i c x (pt HSpace.e)) := by
    simpa [w, i, c, pt] using F.nat i i i c x (pt HSpace.e)
  have hpush : push HSpace.hmul w = push f (push ContinuousMap.fst w) := by
    simp only [hnat, push_push]
    rfl
  change hc k (push HSpace.hmul w) = hc k x
  rw [hpush, hc_push _ _ _ (by rw [bd_push, hw, map_zero])]
  rw [show hc k (push ContinuousMap.fst w) = hc k x by
    simpa [w, i] using hc_projectedLeft F k x (pt HSpace.e) hx (bd_pt _)]
  rw [singularHomologyMap_congr_homotopic K ⟨HSpace.hmulE.toHomotopy⟩,
    singularHomologyMap_id]
  rfl

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
