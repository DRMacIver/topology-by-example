/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.ConjugateIdentity
public import TopologyByExample.Theorems.CellLike.FreeExtension

/-!
# Functionals with values in the reduced polynomial algebra

Such a functional consists of a linear form in each degree, zero
in degree zero. Its compatibility with elementary squares is the
binomial coefficient formula. This implies compatibility with every
operation, including the conjugate squares at high dyadic degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P Q R : Generators} {p q r s : ℕ}

/-- Linear forms on the homogeneous parts. -/
abbrev Forms (P : Generators) := ∀ p, P.V p →ₗ[F] F

/-- A map to the positive-degree cohomology of the degree-one classifier. -/
structure Functional (P : Generators) where
  /-- Coefficient on the degree-p monomial. -/
  form : P.Forms
  zero : ∀ x, form 0 x = 0
  compatible : ∀ p j (x : P.V p),
    form (p + j) (P.apply (SqOp.square p j) x) = p.choose j • form p x

namespace Functional

/-- Convert a coefficient into its monomial. -/
def mono (p : ℕ) : F →ₗ[F] H (Space 1) :=
  (LinearMap.id : F →ₗ[F] F).smulRight (Space.fundamental 1 ^ p)

theorem mono_apply (p : ℕ) (c : F) : mono p c = c • Space.fundamental 1 ^ p := rfl

theorem mono_injective (p : ℕ) : Injective (mono p) := by
  intro a b h
  rcases F_cases a with rfl | rfl <;> rcases F_cases b with rfl | rfl
  · rfl
  · rw [map_zero, mono_apply, one_smul] at h
    exact (Space.power_nonzero _ h.symm).elim
  · rw [map_zero, mono_apply, one_smul] at h
    exact (Space.power_nonzero _ h).elim
  · rfl

theorem power_pure (p : ℕ) : Pure p (Space.fundamental 1 ^ p).val :=
  (LineProduct.pow (Space.pure_fundamental 1) p).pure

theorem mono_square (p j : ℕ) (c : F) :
    (SqOp.square p j).run (mono p c) = mono (p + j) (p.choose j • c) := by
  rw [mono_apply, map_smul, SqOp.apply_square _ (power_pure _),
    Sq_power (Space.pure_fundamental 1), map_nsmul, mono_apply, smul_comm]

theorem mono_id (p : ℕ) (c : F) : (SqOp.id p).run (mono p c) = mono p c := by
  rw [mono_apply, map_smul, SqOp.run_id, (power_pure _).grade_eq]

variable (f : P.Functional)

theorem natural (a : SqOp p q) (x : P.V p) :
    mono q (f.form q (P.apply a x)) = a.run (mono p (f.form p x)) := by
  induction a using SqOp.step_induction with
  | zero n => rw [apply_zero, map_zero, map_zero, SqOp.run_zero]
  | unit => rw [apply_id, mono_id]
  | add a b ha hb => rw [apply_add, map_add, map_add, ha, hb, SqOp.run_add]
  | action a j ha => rw [apply_comp, f.compatible, ← mono_square, ha, SqOp.run_comp]

theorem conjugate (x : P.V p) (hp : 0 < p) (hs : p ≤ s) :
    f.form (2 ^ s) (P.apply (SqOp.conjugate p (2 ^ s)) x) = f.form p x := by
  apply mono_injective (2 ^ s)
  rw [natural, mono_apply, map_smul, mono_apply]
  exact congrArg (fun y ↦ f.form p x • y)
    (SqOp.inverse_power (Space.pure_fundamental 1) hp hs)

/-- Pull a functional back along a map. -/
def pull (f : Q.Functional) (d : P.Map Q) : P.Functional where
  form n := (f.form n).comp (d.atDegree n)
  zero x := f.zero _
  compatible p j x := by
    rw [LinearMap.comp_apply, d.natural, f.compatible, LinearMap.comp_apply]

theorem pull_def (f : Q.Functional) (d : P.Map Q) (x : P.V p) :
    (f.pull d).form p x = f.form p (d.atDegree p x) := rfl

end Functional

end Generators

end TopologyByExample.CellLike
