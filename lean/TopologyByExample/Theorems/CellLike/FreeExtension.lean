/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.GeneratorMap

/-!
# The universal property of a free system

An arbitrary degree-preserving assignment on the generators
extends uniquely to a map. At a fixed degree only the generators
below that degree are involved in the defining sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Generators

variable {P Q R : Generators} {p q : ℕ}

/-- Evaluate a linear combination of operations on prescribed vectors. -/
def substitute (v : ∀ i, Q.V (P.deg i)) (p : ℕ) : P.V p →ₗ[F] Q.V p where
  toFun x := ∑ i ∈ P.active p, Q.apply (x i) (v i)
  map_add' x y := by simp only [Pi.add_apply, apply_add, sum_add_distrib]
  map_smul' c x := by simp only [Pi.smul_apply, apply_smul, RingHom.id_apply, smul_sum]

theorem substitute_formula (v : ∀ i, Q.V (P.deg i)) (x : P.V p) :
    substitute v p x = ∑ i ∈ P.active p, Q.apply (x i) (v i) := rfl

theorem substitute_gen (v : ∀ i, Q.V (P.deg i)) (i : P.I) :
    substitute v _ (P.gen i) = v i := by
  rw [substitute_formula, sum_eq_single_of_mem i (mem_active.mpr le_rfl)]
  · rw [gen_self, apply_id]
  · exact fun j _ h ↦ by rw [gen_other h, apply_zero]

theorem substitute_natural (v : ∀ i, Q.V (P.deg i)) (a : SqOp p q) (x : P.V p) :
    substitute v q (P.apply a x) = Q.apply a (substitute v p x) := by
  by_cases h : p ≤ q
  · rw [substitute_formula, substitute_formula, map_sum,
      ← sum_subset (P.active_mono h) (f := fun i ↦ Q.apply (P.apply a x i) (v i)) (by
        intro i _ hi
        rw [apply_def, inactive x hi, SqOp.comp_zero, apply_zero])]
    exact sum_congr rfl fun i _ ↦ apply_comp a (x i) (v i)
  · rw [a.zero_of_lt (not_le.mp h), apply_zero, apply_zero, map_zero]

/-- The unique map extending an assignment of images of the generators. -/
def extend (v : ∀ i, Q.V (P.deg i)) : P.Map Q :=
  ⟨substitute v, substitute_natural v⟩

theorem column_extend (v : ∀ i, Q.V (P.deg i)) (i : P.I) :
    (extend v).column i = v i := substitute_gen v i

theorem extend_column (f : P.Map Q) : extend f.column = f :=
  Map.column_ext (column_extend _)

theorem extend_formula (v : ∀ i, Q.V (P.deg i)) (x : P.V p) :
    (extend v).atDegree p x = ∑ i ∈ P.active p, Q.apply (x i) (v i) := rfl

theorem extend_gen (v : ∀ i, Q.V (P.deg i)) (i : P.I) :
    (extend v).atDegree _ (P.gen i) = v i := substitute_gen v i

theorem extend_op (v : ∀ i, Q.V (P.deg i)) (i : P.I) (a : SqOp (P.deg i) q) :
    (extend v).atDegree q (P.apply a (P.gen i)) = Q.apply a (v i) :=
  ((extend v).natural _ _).trans (congrArg (Q.apply a) (extend_gen v i))

end Generators

end TopologyByExample.CellLike
