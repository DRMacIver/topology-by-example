/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveLaws
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination

/-!
# Finite obstructions to solving graph equations

A dedicated basis vector represents the constant term. Extending a
linear functional on the span of the augmented rows gives a global
solution unless a finite combination already equals that vector.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

noncomputable section

/-- A law and a triple on which it imposes a height equation. -/
structure Row (A : Set Law) where
  /-- Law imposed here. -/
  l : Law
  mem : l ∈ A
  /-- First real coordinate. -/
  x : ℝ
  /-- Second real coordinate. -/
  y : ℝ
  /-- Third real coordinate. -/
  z : ℝ
  test : l.test x y z = 0

namespace Row

variable {A : Set Law}

/-- The free space on the real inputs together with a constant symbol. -/
abbrev Space := Option ℝ →₀ ℝ

/-- Vector for the constant one. -/
def unit : Space := Finsupp.single none 1

/-- Vector for evaluation at one input. -/
def atom (x : ℝ) : Space := Finsupp.single (some x) 1

/-- Coefficients and constant term of one height equation. -/
def vector (r : Row A) : Space :=
  match r.l with
  | .add => atom r.x + atom r.y - atom r.z
  | .pin p => atom r.x - p.2 • unit
  | .move m => atom r.y - m.h.slope r.x • atom r.x - m.b r.x • unit

theorem apply_vector (r : Row A) (L : Space →ₗ[ℝ] ℝ) (h : L unit = 1) :
    L r.vector = r.l.residual r.x (L (atom r.x)) (L (atom r.y)) (L (atom r.z)) := by
  cases h' : r.l <;> simp [vector, Law.residual, Law.linear, Law.offset, h', h]

/-- Evaluate an augmented row against a tentative height function. -/
def evaluate (f : ℝ → ℝ) : Space →ₗ[ℝ] ℝ :=
  Finsupp.linearCombination ℝ (fun x ↦ x.elim 1 f)

theorem evaluate_unit (f : ℝ → ℝ) : evaluate f unit = 1 := by
  simp [evaluate, unit]

theorem evaluate_atom (f : ℝ → ℝ) (x : ℝ) : evaluate f (atom x) = f x := by
  simp [evaluate, atom]

theorem evaluate_vector (r : Row A) (f : ℝ → ℝ) :
    evaluate f r.vector = r.l.residual r.x (f r.x) (f r.y) (f r.z) := by
  rw [r.apply_vector _ (evaluate_unit f)]
  simp only [evaluate_atom]

theorem obstruction (hn : ¬Solvable A) :
    unit ∈ Submodule.span ℝ (range (vector (A := A))) := by
  by_contra he
  obtain ⟨L, hl, hu⟩ := LinearMap.exists_extend_of_notMem (0 : _ →ₗ[ℝ] ℝ) he 1
  apply hn
  refine ⟨fun x ↦ L (atom x), ?_⟩
  intro l hm x y z ht
  let r : Row A := ⟨l, hm, x, y, z, ht⟩
  have hr : r.vector ∈ Submodule.span ℝ (range (vector (A := A))) :=
    Submodule.subset_span (mem_range_self _)
  have hz : L r.vector = 0 := DFunLike.congr_fun hl ⟨r.vector, hr⟩
  exact (r.apply_vector L hu).symm.trans hz

/-- An inconsistent family gives a finite list with constant residual sum one. -/
theorem finite_obstruction (hn : ¬Solvable A) :
    ∃ (k : ℕ) (r : Fin k → Row A) (a : Fin k → ℝ), ∀ f : ℝ → ℝ,
      ∑ i, a i * (r i).l.residual (r i).x (f (r i).x) (f (r i).y) (f (r i).z) = 1 := by
  classical
  obtain ⟨c, hc⟩ := Finsupp.mem_span_range_iff_exists_finsupp.mp (obstruction hn)
  let e := (Fintype.equivFin c.support).symm
  let r := fun i ↦ (e i).val
  have h : ∑ i, c (r i) • (r i).vector = unit := by
    rw [← hc]
    refine (Equiv.sum_comp e (fun i ↦ c i.val • i.val.vector)).trans ?_
    exact Finset.sum_attach c.support (fun i ↦ c i • i.vector)
  refine ⟨_, r, fun i ↦ c (r i), fun f ↦ ?_⟩
  have he := congrArg (evaluate f) h
  simpa only [map_sum, map_smul, smul_eq_mul, evaluate_vector, evaluate_unit] using he

end Row

end

end TopologyByExample.JonesAdditive
