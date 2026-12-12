/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Bridge
public import TopologyByExample.OpenProblems.Solutions.HSpaceObstruction.Recursion

/-!
# Acyclic models with prescribed augmentation

The lifting equation is ∂H = R + c H∂. We solve it on pairs of standard
simplices with a prescribed scalar part. The same equation constructs chain
operations and the homotopies comparing them.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Convexity

namespace TopologyByExample.OpenProblems.Solutions.HSpaceObstruction

variable {K X Y Z : Type} [Field K] [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z]

variable {A B A' B' : Type} [TopologicalSpace A] [TopologicalSpace B]
  [TopologicalSpace A'] [TopologicalSpace B'] {j : Target}

/-- Evaluate a bilinear form after mapping both inputs into the base space. -/
def pull (u : Total K X →ₗ[K] Total K X →ₗ[K] K) (f : C(A, X)) (g : C(B, X)) :
    Total K A →ₗ[K] Total K B →ₗ[K] K := (u.comp (push f)).compl₂ (push g)

private theorem model_contractible (j : Target) (m n : ℕ) :
    ContractibleSpace (j.obj (Delta m) (Delta n)) := by
  cases j
  · exact stdSimplex_contractibleSpace m
  · exact stdSimplex_contractibleSpace n
  · exact inferInstanceAs (ContractibleSpace (Delta m × Delta n))

private theorem exists_filler (j : Target) (m n : ℕ) (a : K)
    (x : Total K (j.obj (Delta m) (Delta n))) :
    ∃ y, aug y = a ∧ (bd x = 0 → aug x = 0 → bd y = x) := by
  let := model_contractible j m n
  let b : j.obj (Delta m) (Delta n) := Classical.arbitrary _
  let p : Total K (j.obj (Delta m) (Delta n)) := a • gen (ContinuousMap.const (Delta 0) b)
  have hp : aug p = a := by simp [p]
  by_cases h : bd x = 0 ∧ aug x = 0
  · obtain ⟨z, hz, ha⟩ := fill x h.1 h.2
    exact ⟨z + p, by simp [hp, ha], fun _ _ ↦ by simp [p, hz]⟩
  exact ⟨p, hp, fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩

/-- The boundary equation for an operation with inhomogeneous term `R`. -/
def Equation (H R : Op K X j) (c : K) : Prop :=
  ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B),
    bd (H.app f g x y) = R.app f g x y + c • diff (H.app f g) x y

/-- Residual of the lifting equation. -/
def defect (H R : Op K X j) (c : K) : Op K X j where
  app f g := (H.app f g).compr₂ bd - (R.app f g + c • diff (H.app f g))
  nat f g p q x y := by
    simp only [LinearMap.sub_apply, LinearMap.add_apply, LinearMap.smul_apply,
      LinearMap.compr₂_apply, H.nat, R.nat, H.diff_nat, bd_push, map_sub, map_add, map_smul]

theorem defect_apply (H R : Op K X j) (c : K) (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B) :
    (defect H R c).app f g x y =
      bd (H.app f g x y) - (R.app f g x y + c • diff (H.app f g) x y) := rfl

private theorem diff_defect (H R : Op K X j) (c : K) (f : C(A, X)) (g : C(B, X))
    (x : Total K A) (y : Total K B) :
    diff ((defect H R c).app f g) x y =
      bd (diff (H.app f g) x y) - diff (R.app f g) x y := by
  have h := diff_diff (H.app f g) x y
  rw [diff_apply] at h
  rw [diff_apply, defect_apply, defect_apply, sub_add_sub_comm, ← map_add, add_add_add_comm,
    ← smul_add, h, smul_zero, add_zero]
  rfl

/-- Acyclic-model lifting for natural bilinear operations. -/
theorem lift_op (R : Op K X j) (c : K) (u : Total K X →ₗ[K] Total K X →ₗ[K] K)
    (hd : ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
      (g : C(B, X)) (x : Total K A) (y : Total K B),
      bd (R.app f g x y) = -c • diff (R.app f g) x y)
    (ha : ∀ x y, aug (R.app (ContinuousMap.id X) (ContinuousMap.id X) x y) +
      c * diff u x y = 0) :
    ∃ H : Op K X j, Equation H R c ∧
      ∀ {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X)) (g : C(B, X))
        (x : Total K A) (y : Total K B), aug (H.app f g x y) = u (push f x) (push g y) := by
  choose φ hφ using (fun m n (a : K) ↦ exists_filler j m n a)
  obtain ⟨H, eq⟩ := exists_recursive_op (K := K) (j := j) (X := X) fun m n f g w ↦
    φ m n (u (gen f) (gen g)) (R.values m n f g + c • w)
  have he {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, X))
      (g : C(B, X)) (x : Total K A) (y : Total K B) :
      aug (H.app f g x y) = u (push f x) (push g y) := by
    refine bilinear_ext (F := (H.app f g).compr₂ aug) (G := pull u f g) ?_ x y
    intro m n p q
    change aug (H.app f g (gen p) (gen q)) = u (push f (gen p)) (push g (gen q))
    rw [H.on_gen, aug_push, push_gen, push_gen]
    change aug (H.values m n _ _) = _
    rw [eq]
    exact (hφ ..).1
  refine ⟨H, ?_, he⟩
  have hv (m n : ℕ) (f : C(Delta m, X)) (g : C(Delta n, X))
      (h : diff ((defect H R c).app f g) (top m) (top n) = 0) :
      (defect H R c).values m n f g = 0 := by
    rw [diff_defect, sub_eq_zero] at h
    change (defect H R c).app f g _ _ = 0
    rw [defect_apply, sub_eq_zero]
    change bd (H.values m n f g) = _
    rw [eq]
    apply (hφ ..).2
    · rw [Op.values, map_add, hd, map_smul, h, neg_smul, neg_add_cancel]
    · have hn := ha (push f (top m)) (push g (top n))
      rw [R.nat, ContinuousMap.id_comp, ContinuousMap.id_comp, aug_push] at hn
      simpa only [Op.values, map_add, map_smul, smul_eq_mul, diff_apply, he, bd_push,
        parity_push] using hn
  intro A B _ _ f g x y
  exact sub_eq_zero.mp ((defect H R c).vanish hv f g x y)

end TopologyByExample.OpenProblems.Solutions.HSpaceObstruction
