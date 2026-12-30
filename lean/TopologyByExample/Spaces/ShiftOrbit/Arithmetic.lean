/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ShiftOrbit.Graphs
import Mathlib.Tactic.NormNum

/-!
# Separate continuity and dense graphs of integer arithmetic

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open Polynomial

/-- An operation on integer labels transported to the orbit. -/
def operation (f : ℤ → ℤ → ℤ) (u : Space × Space) : Space :=
  point (f (point.symm u.1) (point.symm u.2))

@[simp] theorem operation_point (f : ℤ → ℤ → ℤ) (m n : ℤ) :
    operation f (point m, point n) = point (f m n) := by simp [operation]

/-- Addition is separately continuous. -/
theorem separate_add (x : Space) :
    Continuous (fun y ↦ operation (· + ·) (x, y)) ∧
      Continuous (fun y ↦ operation (· + ·) (y, x)) := by
  obtain ⟨k, rfl⟩ := point.surjective x
  have hl : (fun y ↦ operation (· + ·) (point k, y)) = translation k := by
    funext y
    obtain ⟨n, rfl⟩ := point.surjective y
    simp
  have hr : (fun y ↦ operation (· + ·) (y, point k)) = translation k := by
    funext y
    obtain ⟨n, rfl⟩ := point.surjective y
    simp [add_comm]
  rw [hl, hr]
  exact ⟨(translation k).continuous, (translation k).continuous⟩

/-- A polynomial parametrization of a dense subset of a graph. -/
private theorem binary (f : ℤ → ℤ → ℤ) (R : ℤ[X])
    (h : ∀ n, R.eval n = f n (2 * n))
    (hz : R.eval 0 = 0) (h0 : R.eval 2 ≠ 0) (h2 : R.eval 2 ≠ 2) (h4 : R.eval 2 ≠ 4) :
    DenseRange (fun z ↦ (z, operation f z)) := by
  classical
  let p : Parameter := ⟨X, by simp, X_ne_zero⟩
  let q : Parameter := ⟨C 2 * X, by simp, by simp⟩
  let r : Parameter := ⟨R, hz, fun he ↦ h0 (by rw [he, eval_zero])⟩
  have hq : q ≠ p := by
    intro he
    have hh := congrArg (fun w : Parameter ↦ w.val.eval 2) he
    norm_num [p, q] at hh
  have hr : r ≠ p := by
    intro he
    exact h2 (by simpa [p, r] using congrArg (fun w : Parameter ↦ w.val.eval 2) he)
  have ht : r ≠ q := by
    intro he
    have hh := congrArg (fun w : Parameter ↦ w.val.eval 2) he
    apply h4
    norm_num [r, q] at hh
    exact hh
  let g (u : Parameter → Space) := ((u p, u q), u r)
  have hg : Continuous g := ((continuous_apply p).prodMk (continuous_apply q)).prodMk
    (continuous_apply r)
  have hs : Surjective g := by
    rintro ⟨⟨x, y⟩, z⟩
    exact ⟨fun i ↦ if i = p then x else if i = q then y else z, by simp [g, hq, hr, ht]⟩
  refine (hs.denseRange.comp dense_values hg).mono ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨(point n, point (2 * n)), by simp [g, p, q, r, h]⟩

/-- The graph of addition is dense, even along pairs of the form
(n, 2n). -/
theorem dense_add : DenseRange (fun z ↦ (z, operation (· + ·) z)) := by
  apply binary _ (X + C 2 * X) <;> norm_num

/-- The analogous density holds for multiplication. -/
theorem dense_mul : DenseRange (fun z ↦ (z, operation (· * ·) z)) := by
  apply binary _ (X * (C 2 * X)) <;> norm_num

/-- Additive inversion is nowhere continuous. -/
theorem dense_neg : DenseRange (fun z ↦ (z, point (-(point.symm z)))) := by
  have hd : DenseRange (fun z ↦ (z, polynomial (-X) z)) := by
    apply dense_graph
    · intro a he
      have ha := congrArg (Polynomial.eval 0) he
      have hb := congrArg (Polynomial.eval 1) he
      simp at ha hb
      omega
    intro a he
    have ha := congrArg (Polynomial.eval 0) he
    have hb := congrArg (Polynomial.eval 1) he
    simp at ha hb
    omega
  simpa only [polynomial, eval_neg, eval_X] using hd

/-- Ordinary arithmetic fails joint continuity at every point, and
inversion fails continuity everywhere. -/
theorem nowhere_continuous :
    (∀ z, ¬ ContinuousAt (operation (· + ·)) z) ∧
    (∀ z, ¬ ContinuousAt (operation (· * ·)) z) ∧
      ∀ z, ¬ ContinuousAt (fun x ↦ point (-(point.symm x))) z := by
  have : Infinite Space := Infinite.of_injective _ point.injective
  exact ⟨nowhere_of_dense_graph dense_add, nowhere_of_dense_graph dense_mul,
    nowhere_of_dense_graph dense_neg⟩

/-- Separate continuity of addition, the failures of continuity, and the dense graphs. -/
theorem arithmetic :
    (∀ x, Continuous (fun y ↦ operation (· + ·) (x, y)) ∧
      Continuous (fun y ↦ operation (· + ·) (y, x))) ∧
    ((∀ z, ¬ ContinuousAt (operation (· + ·)) z) ∧
      (∀ z, ¬ ContinuousAt (operation (· * ·)) z) ∧
      ∀ z, ¬ ContinuousAt (fun x ↦ point (-(point.symm x))) z) ∧
    DenseRange (fun z ↦ (z, operation (· + ·) z)) ∧
    DenseRange (fun z ↦ (z, operation (· * ·) z)) ∧
    DenseRange (fun z ↦ (z, point (-(point.symm z)))) :=
  ⟨separate_add, nowhere_continuous, dense_add, dense_mul, dense_neg⟩

end TopologyByExample.ShiftOrbit
