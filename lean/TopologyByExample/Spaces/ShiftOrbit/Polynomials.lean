/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Tuples
public import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Data.Finsupp.Encodable

/-!
# Simultaneously dense integer polynomial coordinates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open Multiplicative Polynomial
open RigidTraces (Free)

/-- One representative for each nonconstant integer polynomial up
to translation of its values. -/
abbrev Parameter := {P : ℤ[X] // P.eval 0 = 0 ∧ P ≠ 0}

theorem countable_parameter : Countable Parameter := by
  have : Countable ℤ[X] :=
    (show AddMonoidAlgebra ℤ ℕ ≃ (ℕ →₀ ℤ) from AddMonoidAlgebra.coeffEquiv).injective.countable
  infer_instance

/-- The tuple of all evaluations at a given integer. -/
def values (n : ℤ) (P : Parameter) : Multiplicative ℤ := ofAdd (P.val.eval n)

private theorem apart (P Q : ℤ[X]) (hp : P.eval 0 = 0) (hq : Q.eval 0 = 0) (hne : P ≠ Q)
    (g h : Multiplicative ℤ) :
    ∀ᶠ n in cofinite, g * ofAdd (P.eval n) ≠ h * ofAdd (Q.eval n) := by
  apply eventually_cofinite.mpr
  by_contra hi
  have he : C g.toAdd + P = C h.toAdd + Q := by
    apply Polynomial.eq_of_infinite_eval_eq
    refine Set.Infinite.mono ?_ hi
    intro n hn
    have hx := congrArg toAdd (not_not.mp hn)
    simp only [mem_ofPred_eq, eval_add, eval_C]
    exact hx
  have hg := congrArg (Polynomial.eval 0) he
  simp only [eval_add, eval_C, hp, hq, add_zero] at hg
  rw [hg] at he
  exact hne (add_left_cancel he)

theorem values_escape : Escapes values where
  single P g h := by
    simpa only [values, eval_zero, ofAdd_zero, mul_one] using
      apart _ 0 P.property.1 (eval_zero) P.property.2 g h
  pair P Q he g h := apart _ _ P.property.1 Q.property.1 (Subtype.val_injective.ne he) g h

theorem labels_countable : Countable (Multiplicative ℤ) := ofAdd.surjective.countable

theorem labels_infinite : Infinite (Multiplicative ℤ) := Infinite.of_injective _ ofAdd.injective

theorem natural_escape : Escapes (fun n : ℕ ↦ values n) where
  single i g h := Nat.cast_injective (R := ℤ) |>.tendsto_cofinite.eventually
    (values_escape.single i g h)
  pair i k he g h := Nat.cast_injective (R := ℤ) |>.tendsto_cofinite.eventually
    (values_escape.pair i k he g h)

theorem polynomial_action :
    ∃ a : Action (Multiplicative ℤ), (∃ e : Multiplicative ℤ ≃ ℕ, a.move = shift e) ∧
      DenseRange (fun (n : ℕ) P ↦ a.orbit (values n P)) ∧
      ∀ r, DenseRange (fun (n : ℕ) P ↦ a.pt r (values n P)) := by
  have := countable_parameter
  have := labels_countable
  have := labels_infinite
  let e : Multiplicative ℤ ≃ ℕ := Classical.choice nonempty_equiv_of_countable
  obtain ⟨a, hm, _, hd, ha⟩ := natural_escape.exists_shift e countable_empty (by simp)
  exact ⟨a, ⟨e, hm⟩, hd, fun r ↦ (ha r).2⟩

/-- The chosen integer action. -/
def action := polynomial_action.choose

/-- The chosen action is the shift, for some enumeration of the integers. -/
theorem action_shift : ∃ e : Multiplicative ℤ ≃ ℕ, action.move = shift e :=
  polynomial_action.choose_spec.1

/-- The tuples of polynomial shifts of the starting point are dense in the power of Baire space. -/
theorem action_dense : DenseRange (fun (n : ℕ) P ↦ action.orbit (values n P)) :=
  polynomial_action.choose_spec.2.1

/-- Fix one free shell ultrafilter for the concrete orbit. -/
def prescription : Free := ⟨Ultrafilter.of atTop, Ultrafilter.of_le _⟩

/-- The countable extremally disconnected integer orbit. -/
abbrev Space := action.Lift prescription

/-- Integer labels of points. -/
def point : ℤ ≃ Space := ofAdd.trans (action.pt prescription)

/-- Translation through an arbitrary integer. -/
def translation (k : ℤ) : Space ≃ₜ Space := action.left prescription (ofAdd k)

@[simp] theorem translation_point (k n : ℤ) : translation k (point n) = point (k + n) :=
  action.left_pt prescription _ _

/-- Nonnegative integer times already densely sample every normalized
polynomial simultaneously. -/
theorem dense_natural_values :
    DenseRange (fun (n : ℕ) (P : Parameter) ↦ point (P.val.eval n)) :=
  polynomial_action.choose_spec.2.2 prescription

/-- A starting point for the shift with dense polynomial tuples, and the density of the
corresponding tuples of labels in the lift. -/
theorem polynomial_tuples :
    (∃ a : Action (Multiplicative ℤ), (∃ e : Multiplicative ℤ ≃ ℕ, a.move = shift e) ∧
      DenseRange (fun (n : ℕ) P ↦ a.orbit (values n P))) ∧
    DenseRange (fun (n : ℕ) (P : Parameter) ↦ point (P.val.eval n)) :=
  ⟨⟨action, action_shift, action_dense⟩, dense_natural_values⟩

/-- The corresponding statement at all integer times. -/
theorem dense_values :
    DenseRange (fun (n : ℤ) (P : Parameter) ↦ point (P.val.eval n)) := by
  refine dense_natural_values.mono ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨n, rfl⟩

end TopologyByExample.ShiftOrbit
