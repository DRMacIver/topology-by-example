/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Differential
public import Mathlib.AlgebraicTopology.SimplicialSet.StdSimplex
import Mathlib.Algebra.BigOperators.Fin

/-!
# The standard simplex as a cochain model

Prefix vertex zero to contract the simplicial cochain complex onto constants
in degree zero. This formula needs neither orientations nor a choice of generators.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open scoped CharTwo

/-- The standard simplex in the ground universe. -/
abbrev Simplex (m : ℕ) : SSet.{0} := Δ[m]

namespace Simplex

open SSet

variable {m n : ℕ}

theorem face_apply (i : Fin (n + 2)) (x : Simplex m _⦋n + 1⦌) (j : Fin (n + 1)) :
    (Simplex m).δ i x j = x (i.succAbove j) := rfl

/-- Prefix the initial vertex. -/
def cone (x : Simplex m _⦋n⦌) : Simplex m _⦋n + 1⦌ := by
  refine stdSimplex.objMk ⟨Fin.cons 0 (fun i ↦ x i), ?_⟩
  intro i j hij
  induction i using Fin.cases with
  | zero => simp
  | succ i =>
    induction j using Fin.cases with
    | zero => exact (not_lt_of_ge hij (Fin.succ_pos _)).elim
    | succ j =>
      simpa using stdSimplex.monotone_apply x (show i ≤ j by simpa using hij)

@[simp] theorem cone_zero (x : Simplex m _⦋n⦌) : cone x 0 = 0 := rfl

@[simp] theorem cone_succ (x : Simplex m _⦋n⦌) (j : Fin (n + 1)) : cone x j.succ = x j :=
  rfl

@[simp] theorem face_cone (x : Simplex m _⦋n⦌) : (Simplex m).δ 0 (cone x) = x := by
  apply stdSimplex.ext
  intro i
  rw [face_apply, Fin.zero_succAbove, cone_succ]

theorem face_cone_succ (x : Simplex m _⦋n + 1⦌) (i : Fin (n + 2)) :
    (Simplex m).δ i.succ (cone x) = cone ((Simplex m).δ i x) := by
  apply stdSimplex.ext
  intro j
  induction j using Fin.cases <;> simp [face_apply]

/-- Initial vertex in the model. -/
def origin (m : ℕ) : Simplex m _⦋0⦌ := stdSimplex.const m 0 _

@[simp] theorem cone_vertex (x : Simplex m _⦋0⦌) :
    (Simplex m).δ (1 : Fin 2) (cone x) = origin m := by
  apply stdSimplex.obj₀Equiv.injective
  rfl

/-- Cochain contraction induced by prefixing. -/
def hom : Co (Simplex m) →ₗ[F] Co (Simplex m) where
  toFun b x := b (.mk (cone x.simplex))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem hom_apply (b : Co (Simplex m)) (x : Simplex m _⦋n⦌) :
    hom b (.mk x) = b (.mk (cone x)) := rfl

/-- The retraction onto degree-zero constants. -/
def retract : Co (Simplex m) →ₗ[F] Co (Simplex m) where
  toFun b x := if x.dim = 0 then b (.mk (origin m)) else 0
  map_add' _ _ := by funext x; by_cases h : x.dim = 0 <;> simp [h]
  map_smul' _ _ := by funext x; by_cases h : x.dim = 0 <;> simp [h]

theorem retract_apply (b : Co (Simplex m)) (x : Simplex m _⦋n⦌) :
    retract b (.mk x) = if n = 0 then b (.mk (origin m)) else 0 := rfl

theorem contraction (b : Co (Simplex m)) :
    hom (d b) + d (hom b) = b + retract b := by
  funext z
  obtain ⟨n, x, rfl⟩ := z.mk_surjective
  rw [Pi.add_apply, Pi.add_apply, hom_apply, d_mk, Fin.sum_univ_succ, face_cone,
    retract_apply]
  cases n with
  | zero => simp
  | succ n =>
    rw [d_mk]
    simp [face_cone_succ, hom_apply]

end Simplex

end TopologyByExample.CellLike
