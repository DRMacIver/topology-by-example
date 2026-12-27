/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Generators

/-!
# Maps of free unstable modules

Specify a linear transformation in each degree, commuting with
all operations. Such a transformation is determined by its
values on the distinguished generators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Generators

variable {P Q R : Generators} {p q : ℕ}

/-- Generator corresponding to an index. -/
def gen (P : Generators) (i : P.I) : P.V (P.deg i) := by
  classical
  exact Pi.single i (SqOp.id _)

theorem gen_self (P : Generators) (i : P.I) : P.gen i i = SqOp.id (P.deg i) := by
  classical
  exact Pi.single_eq_same _ _

theorem gen_other {i j : P.I} (h : j ≠ i) : P.gen i j = 0 := by
  classical
  exact Pi.single_eq_of_ne h _

theorem sum_coord {I : Type*} (s : Finset I) (x : I → P.V p) (j : P.I) :
    (∑ i ∈ s, x i) j = ∑ i ∈ s, x i j :=
  map_sum (LinearMap.proj (R := F) (φ := fun i ↦ SqOp (P.deg i) p) j) x s

theorem expansion (x : P.V p) : ∑ i ∈ P.active p, P.apply (x i) (P.gen i) = x := by
  funext j
  rw [sum_coord, sum_eq_single j]
  · rw [apply_def, gen_self, SqOp.comp_id]
  · intro i _ hi
    rw [apply_def, gen_other hi.symm, SqOp.comp_zero]
  · intro hj
    rw [inactive x hj, apply_zero, Pi.zero_apply]

/-- A map of free unstable modules. -/
structure Map (P Q : Generators) where
  /-- A linear map in each degree. -/
  atDegree : ∀ p, P.V p →ₗ[F] Q.V p
  natural : ∀ {p q} (a : SqOp p q) (x : P.V p),
    atDegree q (P.apply a x) = Q.apply a (atDegree p x)

namespace Map

/-- The image of a single generator. -/
def column (f : P.Map Q) (i : P.I) : Q.V (P.deg i) :=
  f.atDegree _ (P.gen i)

theorem formula (f : P.Map Q) (x : P.V p) :
    f.atDegree p x = ∑ i ∈ P.active p, Q.apply (x i) (f.column i) := by
  have h := congrArg (f.atDegree p) (expansion x)
  rw [map_sum] at h
  exact h.symm.trans (sum_congr rfl fun _ _ ↦ f.natural _ _)

@[ext] theorem ext {f g : P.Map Q} (h : ∀ p x, f.atDegree p x = g.atDegree p x) : f = g := by
  cases f with
  | mk u hu =>
    cases g with
    | mk v hv =>
      have he : u = v := funext fun p ↦ LinearMap.ext (h p)
      subst v
      rfl

theorem column_ext {f g : P.Map Q} (h : ∀ i, f.column i = g.column i) : f = g := by
  apply ext
  intro p x
  rw [f.formula, g.formula]
  exact sum_congr rfl fun i _ ↦ by rw [h i]

instance : Zero (P.Map Q) := ⟨⟨fun _ ↦ 0, fun _ _ ↦ (map_zero _).symm⟩⟩

theorem zero_at (x : P.V p) : (0 : P.Map Q).atDegree p x = 0 := rfl

/-- Identity map. -/
def id (P : Generators) : P.Map P := ⟨fun _ ↦ LinearMap.id, fun _ _ ↦ rfl⟩

/-- Composition on free systems. -/
def comp (g : Q.Map R) (f : P.Map Q) : P.Map R where
  atDegree p := (g.atDegree p).comp (f.atDegree p)
  natural a x := by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, f.natural, g.natural]

theorem comp_at (g : Q.Map R) (f : P.Map Q) (x : P.V p) :
    (g.comp f).atDegree _ x = g.atDegree _ (f.atDegree _ x) := rfl

theorem comp_column (g : Q.Map R) (f : P.Map Q) (i : P.I) :
    (g.comp f).column i = g.atDegree _ (f.column i) := rfl

end Map

end Generators

end TopologyByExample.CellLike
