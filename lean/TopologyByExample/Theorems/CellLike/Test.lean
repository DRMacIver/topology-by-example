/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SimplexCone
public import TopologyByExample.Theorems.CellLike.Cohomology

/-!
# Cochain inputs to the method of acyclic models

A system of inputs consists of a contravariant complex on simplicial sets
with a distinguished invariant cocycle. On each standard simplex we require
a contraction onto that cocycle. Tensor products will give multiple inputs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

/-- The constant cochain in degree zero. -/
def unitCo (X : SSet.{0}) : Co X := part 0 (fun _ ↦ 1)

theorem unitCo_mk {X : SSet.{0}} {n : ℕ} (x : X _⦋n⦌) :
    unitCo X (.mk x) = if n = 0 then 1 else 0 := rfl

@[simp] theorem pull_unitCo {X Y : SSet.{0}} (f : X ⟶ Y) :
    pull f (unitCo Y) = unitCo X := rfl

@[simp] theorem d_unitCo (X : SSet.{0}) : d (unitCo X) = 0 := by
  funext z
  obtain ⟨n, x, rfl⟩ := z.mk_surjective
  rcases n with _ | _ | n
  · rfl
  · suffices (2 : F) = 0 by simpa [d_mk, unitCo_mk]
    decide
  · simp [d_mk, unitCo_mk]

theorem nrm_unitCo (X : SSet.{0}) : Nrm (unitCo X) := by
  intro x hx
  obtain ⟨m, hm, -⟩ := hx
  exact pure_part 0 _ x (by omega)

/-- A system of test inputs for natural simplicial cochain operations. -/
structure Test where
  /-- Input space at a simplicial set. -/
  V : SSet.{0} → Type
  [add : ∀ X, AddCommGroup (V X)]
  [mod : ∀ X, Module F (V X)]
  /-- Input associated to the point. -/
  one : ∀ X, V X
  /-- Differential on inputs. -/
  D : ∀ {X}, V X →ₗ[F] V X
  D_D : ∀ {X} (a : V X), D (D a) = 0
  D_one : ∀ X, D (one X) = 0
  /-- Pullback on inputs. -/
  res : ∀ {X Y}, (X ⟶ Y) → V Y →ₗ[F] V X
  res_one : ∀ {X Y} (f : X ⟶ Y), res f (one Y) = one X
  res_comp : ∀ {X Y Z} (f : X ⟶ Y) (g : Y ⟶ Z) (a : V Z), res (f ≫ g) a = res f (res g a)
  res_id : ∀ {X} (a : V X), res (𝟙 X) a = a
  D_res : ∀ {X Y} (f : X ⟶ Y) (a : V Y), D (res f a) = res f (D a)
  /-- Contraction on the standard simplex. -/
  s : ∀ {m}, V (Simplex m) →ₗ[F] V (Simplex m)
  /-- Retraction to the vertex. -/
  e : ∀ {m}, V (Simplex m) →ₗ[F] V (Simplex m)
  s_one : ∀ m, s (one (Simplex m)) = 0
  e_scalar : ∀ {m} (a : V (Simplex m)), ∃ t : F, e a = t • one (Simplex m)
  contract : ∀ {m} (a : V (Simplex m)), s (D a) + D (s a) = a + e a

attribute [instance] Test.add Test.mod
attribute [simp] Test.D_D Test.D_one Test.s_one Test.res_one Test.res_id Test.D_res

namespace Test

theorem D_e (A : Test) {m} (a : A.V (Simplex m)) : A.D (A.e a) = 0 := by
  obtain ⟨t, h⟩ := A.e_scalar a
  simp [h]

theorem e_D (A : Test) {m} (a : A.V (Simplex m)) : A.e (A.D a) = 0 := by
  have h := congrArg A.D (A.contract a)
  simp [A.D_e] at h
  simpa [h] using (A.contract (A.D a)).symm

/-- One cochain input. -/
@[implicit_reducible] def single : Test where
  V := Co
  one := unitCo
  D := d
  D_D := d_d
  D_one := d_unitCo
  res := pull
  res_one := pull_unitCo
  res_comp := pull_comp
  res_id := pull_id
  D_res := d_pull
  s := Simplex.hom
  e := Simplex.retract
  s_one _ := by
    funext x
    obtain ⟨n, x, rfl⟩ := x.mk_surjective
    simp [Simplex.hom_apply, unitCo_mk]
  e_scalar {m} a := by
    refine ⟨a (.mk (Simplex.origin m)), ?_⟩
    funext z
    obtain ⟨n, x, rfl⟩ := z.mk_surjective
    by_cases hn : n = 0 <;> simp [Simplex.retract_apply, unitCo_mk, hn]
  contract := Simplex.contraction

end Test

end TopologyByExample.CellLike
