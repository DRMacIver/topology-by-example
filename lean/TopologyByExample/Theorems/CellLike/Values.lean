/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FreeExtension
public import TopologyByExample.Theorems.CellLike.GradedSpan

/-!
# Realizing a free system in cohomology

Assign homogeneous classes to the free generators and evaluate
all operations. This gives a degreewise linear map commuting with
the operations. The image is closed under squaring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

namespace Generators

variable {P Q R : Generators} {X Y : SSet.{0}} {p q : ℕ}

/-- A realization in the cohomology of a simplicial set. -/
structure Values (P : Generators) (X : SSet.{0}) where
  /-- Linear evaluation in each degree. -/
  val : ∀ n, P.V n →ₗ[F] H X
  pure : ∀ n x, Pure n (val n x).val
  natural : ∀ {p q} (a : SqOp p q) (x : P.V p),
    val q (P.apply a x) = a.run (val p x)

namespace Values

variable (A : P.Values X)

/-- Value of the generators. -/
def gen : Family X P.I :=
  ⟨P.deg, fun i ↦ A.val _ (P.gen i), fun _ ↦ A.pure _ _⟩

theorem formula (x : P.V p) :
    A.val p x = ∑ i ∈ P.active p, (x i).run (A.gen.val i) := by
  have h := congrArg (A.val p) (expansion x)
  rw [map_sum] at h
  exact h.symm.trans (sum_congr rfl fun _ _ ↦ A.natural _ _)

theorem square (x : P.V p) :
    A.val _ (P.apply (SqOp.top p) x) = A.val p x * A.val p x := by
  rw [A.natural, SqOp.run_top (A.pure _ _)]

/-- Pull back all the classes. -/
def pull (f : Y ⟶ X) : P.Values Y where
  val p := (act f).comp (A.val p)
  pure p x := pure_act f (A.pure p x)
  natural a x := by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, A.natural, SqOp.run_act]

/-- Substitute the columns of a map in the realization. -/
def pre (f : Q.Map P) : Q.Values X where
  val p := (A.val p).comp (f.atDegree p)
  pure _ _ := A.pure _ _
  natural a x := by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, f.natural, A.natural]

theorem pre_val (f : Q.Map P) (x : Q.V p) :
    (A.pre f).val _ x = A.val _ (f.atDegree _ x) := rfl

theorem pull_val (f : Y ⟶ X) (x : P.V p) :
    (A.pull f).val _ x = act f (A.val _ x) := rfl

theorem gen_ext {A B : P.Values X} (e : ∀ i, A.gen.val i = B.gen.val i) (x : P.V p) :
    A.val _ x = B.val _ x := by
  rw [A.formula, B.formula]
  exact sum_congr rfl fun i _ ↦ by rw [e i]

variable (v : P.I → H X)

/-- The defining linear sum of operations. -/
def eval (P : Generators) (v : P.I → H X) (p : ℕ) : P.V p →ₗ[F] H X where
  toFun x := ∑ i ∈ P.active p, (x i).run (v i)
  map_add' x y := by simp only [Pi.add_apply, SqOp.run_add, sum_add_distrib]
  map_smul' r x := by simp only [Pi.smul_apply, SqOp.run_smul, RingHom.id_apply, smul_sum]

theorem eval_def (x : P.V p) :
    eval P v p x = ∑ i ∈ P.active p, (x i).run (v i) := rfl

theorem eval_gen (hv : ∀ i, Pure (P.deg i) (v i).val) (i : P.I) :
    eval P v _ (P.gen i) = v i := by
  rw [eval_def, sum_eq_single_of_mem i (mem_active.mpr le_rfl)]
  · rw [gen_self, SqOp.run_id, (hv i).grade_eq]
  · exact fun j _ h ↦ by rw [gen_other h, SqOp.run_zero]

theorem eval_natural (a : SqOp p q) (x : P.V p) :
    eval P v q (P.apply a x) = a.run (eval P v p x) := by
  by_cases h : p ≤ q
  · rw [eval_def, eval_def, map_sum,
      ← sum_subset (P.active_mono h) (f := fun i ↦ (P.apply a x i).run (v i)) (by
        intro i _ hi
        rw [apply_def, inactive x hi, SqOp.comp_zero, SqOp.run_zero])]
    exact sum_congr rfl fun i _ ↦ a.run_comp (x i) (v i)
  · rw [a.zero_of_lt (not_le.mp h), apply_zero, SqOp.run_zero, map_zero]

/-- The canonical extension of the assigned classes, taking the
homogeneous part of the assigned degree first. -/
def of (P : Generators) (v : P.I → H X) : P.Values X where
  val := eval P v
  pure _ x := H.pure_sum fun i _ ↦ (x i).run_pure (v i)
  natural := eval_natural v

theorem of_gen (hv : ∀ i, Pure (P.deg i) (v i).val) (i : P.I) :
    (of P v).gen.val i = v i := eval_gen _ hv i

end Values

end Generators

end TopologyByExample.CellLike
