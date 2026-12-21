/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Zigzag.Base
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.Algebra.Order.Archimedean

/-!
# Strong connectedness from dyadic periods

A continuous real function restricts to a family of functions on circles
compatible with squaring. The periods on any one level then include the
dyadic fractions of a full turn, so the function is constant.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Real Function Set

namespace TopologyByExample

private theorem constant_of_dyadic_periods (F : ℝ → ℝ) (hc : Continuous F)
    (hp : ∀ n : ℕ, Periodic F (2 * π / 2 ^ n)) (t : ℝ) : F t = F 0 := by
  let P : AddSubgroup ℝ := {
    carrier := {u | Periodic F u}
    zero_mem' := fun x ↦ by simp
    add_mem' := fun ha hb ↦ Periodic.add_period ha hb
    neg_mem' := fun ha ↦ Periodic.neg ha }
  have hd : Dense (P : Set ℝ) := by
    apply P.dense_of_not_isolated_zero
    intro ε hε
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (2 * π / ε) (one_lt_two : (1 : ℝ) < 2)
    exact ⟨_, hp n, by positivity, (div_lt_comm₀ (by positivity) hε).mpr hn⟩
  have he : (P : Set ℝ) ⊆ {x | F x = F 0} := fun _ h ↦ Periodic.eq h
  exact closure_minimal he (isClosed_eq hc continuous_const) (hd t)

private theorem constant_of_squaring (F : ℤ → Circle → ℝ) (hc : ∀ i, Continuous (F i))
    (h : ∀ i z, F i z = F (i + 1) (z ^ 2)) (i : ℤ) (z : Circle) :
    F i z = F 0 1 := by
  have hp (n : ℕ) (j : ℤ) : Periodic (F j ∘ Circle.exp) (2 * π / 2 ^ n) := by
    induction n generalizing j with
    | zero =>
      intro u
      simp only [comp_apply, pow_zero, div_one, Circle.exp_add_two_pi]
    | succ n ih =>
      have step (u : ℝ) : F j (Circle.exp u) = F (j + 1) (Circle.exp (u * 2)) := by
        rw [h j, mul_two, Circle.exp_add, sq]
      intro u
      simp only [comp_apply]
      rw [step, step u, add_mul, pow_succ, ← div_div,
        div_mul_cancel₀ _ (two_ne_zero : (2 : ℝ) ≠ 0)]
      exact ih (j + 1) (u * 2)
  obtain ⟨u, rfl⟩ := Circle.exp_surjective z
  have he := constant_of_dyadic_periods _ ((hc i).comp Circle.exp.continuous)
    (fun n ↦ hp n i) u
  simp only [comp_apply, Circle.exp_zero] at he
  refine he.trans ?_
  clear he
  have one (j : ℤ) : F j 1 = F (j + 1) 1 := by simpa using h j 1
  induction i using Int.induction_on with
  | zero => rfl
  | succ n ih => exact (one n).symm.trans ih
  | pred n ih => exact (one (-(n : ℤ) - 1)).trans (by rwa [sub_add_cancel])

/-- A real function on the circle tower is constant by compatibility with all squarings. -/
theorem CircleTower.strong : StronglyConnectedSpace CircleTower.Space := by
  constructor
  intro f x y
  have step (i : ℤ) (z : Circle) : CircleTower.Space.mk i z ⤳
      CircleTower.Space.mk (i + 1) (z ^ 2) :=
    specializes_iff_forall_open.mpr fun _ h ↦ h.2 i z
  have he := constant_of_squaring (fun i z ↦ f ⟨i, z⟩)
    (fun i ↦ f.continuous.comp (CircleTower.level i).continuous)
    (fun i z ↦ ((step i z).map f.continuous).eq)
  exact (he x.index x.point).trans (he y.index y.point).symm

namespace Zigzag

/-- Each link has the same value as both its endpoints under any continuous real function. -/
theorem circle_strong : StronglyConnectedSpace (Zigzag sq) := by
  constructor
  intro f x y
  have he := constant_of_squaring (fun i z ↦ f (v i z))
    (fun i ↦ f.continuous.comp (continuous_v sq i))
    (fun i z ↦ ((left sq i z).map f.continuous).eq.symm.trans
      ((right sq i z).map f.continuous).eq)
  have hv (w : Zigzag sq) : f w = f (v 0 1) := by
    cases w with
    | v i z => exact he i z
    | e i z => exact ((left sq i z).map f.continuous).eq.trans (he i z)
  exact (hv x).trans (hv y).symm

end Zigzag

end TopologyByExample
