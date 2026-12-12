/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Lifting
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Scalar

/-!
# Construction and uniqueness on cycles

Lifting a scalar cocycle produces a natural operation with the prescribed boundary
sign. For uniqueness on cycles it suffices that the augmentation of the difference
vanish on pairs of cycles in the base space.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- A bilinear operation with the indicated boundary sign. -/
def ChainRule (T : Op K X j) (s : K) : Prop :=
  ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
    (g : C(B, X)) (x : Total K A) (y : Total K B),
    bd (T.app f g x y) = s • diff (T.app f g) x y

/-- Construct a natural operation from an augmented cocycle on the base. -/
theorem chain_op (j : Target) (s : K) (u : Total K X →ₗ[K] Total K X →ₗ[K] K)
    (hu : ∀ x y, diff u x y = 0) :
    ∃ T : Op K X j, ChainRule T s ∧
      ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
        (g : C(B, X)) (x : Total K A) (y : Total K B),
        aug (T.app f g x y) = u (push f x) (push g y) := by
  let Z : Op K X j := ⟨fun _ _ ↦ 0, by intros; simp⟩
  obtain ⟨H, hd, ha⟩ := lift_op Z s u (by intros; simp [Z, diff_apply]) (by intros; simp [Z, hu])
  refine ⟨H, ?_, ha⟩
  intro A B _ _ f g x y
  simpa [Z] using hd f g x y

/-- A natural operation with trivial scalar pairing on cycles takes pairs of
cycles to boundaries. -/
theorem null_op (T : Op K X j) (s : K) (hs : s * s = 1) (hd : ChainRule T s)
    (hz : ∀ x y, bd x = 0 → bd y = 0 →
      aug (T.app (ContinuousMap.id X) (ContinuousMap.id X) x y) = 0)
    (x y : Total K X) (hx : bd x = 0) (hy : bd y = 0) :
    ∃ z, T.app (ContinuousMap.id X) (ContinuousMap.id X) x y = bd z := by
  let i := ContinuousMap.id X
  let F := (T.app i i).compr₂ aug
  have hf (a b : Total K X) : F (bd a) b + F (parity a) (bd b) = 0 := by
    change aug (T.app i i (bd a) b) + aug (T.app i i (parity a) (bd b)) = 0
    rw [← map_add, ← diff_apply]
    have h := aug_bd (T.app i i a b)
    rw [hd, map_smul, smul_eq_mul] at h
    exact (mul_eq_zero.mp h).resolve_left (fun h0 ↦ by simp [h0] at hs)
  obtain ⟨G, hG⟩ := scalar_homotopy F hf hz
  have haug (a b : Total K X) :
      aug (T.app i i a b) + -s * diff (s • G) a b = 0 := by
    change F a b + _ = 0
    rw [hG, diff_apply, LinearMap.smul_apply, LinearMap.smul_apply, LinearMap.smul_apply,
      LinearMap.smul_apply, ← smul_add, smul_eq_mul, ← mul_assoc, neg_mul, hs, neg_one_mul,
      add_neg_cancel]
  obtain ⟨H, hH, -⟩ := lift_op T (-s) (s • G) (by
    intro A B _ _ f g a b
    rw [neg_neg, hd]) haug
  refine ⟨H.app i i x y, ?_⟩
  rw [hH, diff_apply, hx, hy]
  simp [i]

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
