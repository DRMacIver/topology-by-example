/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Operation

/-!
# Acyclic models for cochain operations

A closed natural operation vanishing at the unit is the boundary of a
natural operation, again vanishing at the unit. No fixed degree or number
of arguments has to be specified.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

section

variable {M : Type*} [AddCommGroup M] [Module F M] {a b c : M}

theorem cancel_left (a b : M) : a + (a + b) = b := by
  rw [← add_assoc, twice_zero, zero_add]

theorem cancel_right (a b : M) : a + b + b = a := by
  rw [add_assoc, twice_zero, add_zero]

theorem eq_of_sum_zero (h : a + b = 0) : a = b := by
  rw [← cancel_right a b, h, zero_add]

theorem sum_cancel_iff : a + b = c ↔ a = c + b :=
  ⟨fun h ↦ by rw [← h, cancel_right], fun h ↦ by rw [h, cancel_right]⟩

end

namespace Op

variable {A : Test} {X : SSet.{0}} (T : Op A)

/-- The error after subtracting the coboundary on the output side. -/
def residual : Op A where
  app := T.app + d.comp T.primitive.app
  natural f a := by simp [Op.natural]

theorem residual_app (a : A.V X) :
    T.residual.app a = T.app a + d (T.primitive.app a) := rfl

theorem residual_e (hr : T.Reduced) {m} (a : A.V (Simplex m)) :
    T.residual.app (A.e a) = 0 := by
  obtain ⟨t, ht⟩ := A.e_scalar a
  rw [ht, map_smul, residual_app, hr, T.reduced_primitive]
  simp

private theorem residual_zero (hc : T.Closed) {x : X.S} (a : A.V X)
    (h : ∀ y : X.S, y.dim + 1 = x.dim → T.primitive.app (A.D a) y = T.residual.app a y) :
    T.residual.app (A.D a) x = 0 := by
  rw [residual_app, ← hc a, Pi.add_apply, d_eq_on x h, residual_app,
    map_add, d_d, add_zero, twice_zero]

theorem primitive_D (hr : T.Reduced) (hc : T.Closed) (a : A.V X) :
    T.primitive.app (A.D a) = T.residual.app a := by
  funext x
  suffices ∀ n {Y : SSet.{0}} (b : A.V Y) (y : Y.S), y.dim = n →
      T.primitive.app (A.D b) y = T.residual.app b y from this _ _ _ rfl
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro Y b y hy
    let z := atCell y b
    have hz : T.residual.app (A.D (A.s z)) (top y.dim) = 0 := by
      refine T.residual_zero hc _ fun t ht ↦ ih _ ?_ _ _ rfl
      rw [top_dim] at ht
      omega
    rw [primitive_step, step_app, atCell_D, ← residual_app, ← T.residual.app_atCell b y]
    change T.residual.app (A.s (A.D z)) (top y.dim) = T.residual.app z (top y.dim)
    rw [← add_zero (T.residual.app _ _), ← hz, ← Pi.add_apply, ← map_add, A.contract,
      map_add, T.residual_e hr, add_zero]

/-- Acyclic models theorem, in its natural cochain homotopy form. -/
theorem primitive_boundary (hr : T.Reduced) (hc : T.Closed) (a : A.V X) :
    d (T.primitive.app a) + T.primitive.app (A.D a) = T.app a := by
  rw [T.primitive_D hr hc, residual_app, add_comm _ (d _), cancel_left]

end Op

end TopologyByExample.CellLike
