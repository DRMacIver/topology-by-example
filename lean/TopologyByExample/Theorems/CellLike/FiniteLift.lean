/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Functional
public import TopologyByExample.Theorems.CellLike.LinearExtension

/-!
# Lifting a functional in a finite range

Given a pair of successive maps which is exact above a bound,
lift the functional in a single large dyadic degree by linear
algebra. Conjugate squares then extend this lift down through
any prescribed finite range, preserving compatibility.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P Q R : Generators} {p q r s : ℕ}

/-- Every cycle in the middle at degree p is a boundary. -/
def Fills (u : P.Map Q) (v : Q.Map R) (p : ℕ) : Prop :=
  ∀ x, v.atDegree p x = 0 → ∃ y, u.atDegree p y = x

/-- The cycles are boundaries in all sufficiently high degrees. -/
def Bounded (u : P.Map Q) (v : Q.Map R) : Prop := ∃ k, ∀ n, k ≤ n → Fills u v n

/-- Restriction through a map vanishes. -/
def Kills (f : Q.Functional) (u : P.Map Q) : Prop :=
  ∀ p x, f.form p (u.atDegree p x) = 0

/-- A sequence of forms lifting a functional through the specified bound. -/
structure Approximate (f : Q.Functional) (v : Q.Map R) (s : ℕ) (a : R.Forms) : Prop where
  zero : ∀ x, a 0 x = 0
  compatible : ∀ p j, p + j ≤ s → ∀ x,
    a (p + j) (R.apply (SqOp.square p j) x) = p.choose j • a p x
  lift : ∀ p, p ≤ s → ∀ x, a p (v.atDegree p x) = f.form p x

namespace Functional

/-- Conjugate-square transport of a single form to smaller degrees. -/
def transport (h : R.V (2 ^ s) →ₗ[F] F) : R.Forms := fun p ↦
  if p = 0 then 0 else h.comp (R.apply (SqOp.conjugate p (2 ^ s)))

theorem transport_zero (h : R.V (2 ^ s) →ₗ[F] F) (x : R.V 0) :
    transport h 0 x = 0 := by rw [transport, ite_eq_left rfl]; rfl

theorem transport_pos (h : R.V (2 ^ s) →ₗ[F] F) (hp : 0 < p) (x : R.V p) :
    transport h p x = h (R.apply (SqOp.conjugate p (2 ^ s)) x) := by
  rw [transport, ite_eq_right hp.ne', LinearMap.comp_apply]

theorem transport_compatible (h : R.V (2 ^ s) →ₗ[F] F) (hs : p + q ≤ s) (x : R.V p) :
    transport h (p + q) (R.apply (SqOp.square p q) x) = p.choose q • transport h p x := by
  by_cases hp : p = 0
  · subst p
    cases q with
    | zero => rw [transport_zero, transport_zero, smul_zero]
    | succ q =>
      rw [transport_zero, smul_zero, SqOp.square_unstable (Nat.succ_pos _), apply_zero,
        map_zero]
  rw [transport_pos h (by omega), transport_pos h (by omega), ← apply_comp,
    SqOp.conjugate_square hs, apply_nsmul, map_nsmul]

theorem approximate {f : Q.Functional} {u : P.Map Q} {v : Q.Map R}
    (he : Fills u v (2 ^ s)) (hf : Kills f u) :
    ∃ a, Approximate f v s a := by
  obtain ⟨h, hh⟩ := linear_factor (v.atDegree _) (f.form (2 ^ s)) (by
    intro x hx
    obtain ⟨y, rfl⟩ := he x hx
    exact hf _ _)
  refine ⟨transport h, transport_zero h, fun _ _ ↦ transport_compatible h, ?_⟩
  intro p hp x
  by_cases hz : p = 0
  · subst p; rw [transport_zero, f.zero]
  rw [transport_pos h (by omega), ← v.natural, hh, f.conjugate x (by omega) hp]

end Functional

end Generators

end TopologyByExample.CellLike
