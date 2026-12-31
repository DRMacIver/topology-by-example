/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Transfer
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Dual

/-!
# Evaluating twisted chains by equivariant cochains

A linear map from the twisted orbit chains induces an equivariant
cochain on the covering complex with values in a dual action.
Conversely each equivariant cochain evaluates orbit chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

variable {G S A B : Type} [Group G] [MulAction G S] [AddCommGroup A] [AddCommGroup B]

/-- The cochain obtained by evaluating a chain with each possible coefficient. -/
def test (a : Rep G A) (f : Orb G S A →ₗ[ℤ] B) : Ch S →ₗ[ℤ] A →ₗ[ℤ] B :=
  (LinearMap.llcomp ℤ A _ B f).comp (put a)

theorem test_apply (a : Rep G A) (f : Orb G S A →ₗ[ℤ] B) (z x) :
    test a f z x = f (put a z x) := rfl

theorem test_equivariant [IsCancelSMul G S] (a : Rep G A) (f : Orb G S A →ₗ[ℤ] B)
    (g : G) (z) : test a f (push (g • ·) z) = contra a B g (test a f z) := by
  apply LinearMap.ext
  intro x
  rw [test_apply, put_translate, contra_apply, test_apply]

/-- Evaluate a covering cochain on representatives. -/
def pair (G : Type) [Group G] [MulAction G S] (L : Ch S →ₗ[ℤ] A →ₗ[ℤ] B) :
    Orb G S A →ₗ[ℤ] B := extend G fun s ↦ L (atom s)

variable [Finite (Orbits G S)] (a : Rep G A) {L : Ch S →ₗ[ℤ] A →ₗ[ℤ] B}
  (h : ∀ (g : G) z, L (push (g • ·) z) = contra a B g (L z))

include h

theorem pair_single (s : S) (x) : pair G L (single a s x) = L (atom s) x := by
  apply extend_single
  intro g t y
  rw [← push_atom (fun v ↦ g • v), h, contra_apply]

theorem pair_put (z : Ch S) (x) : pair G L (put a z x) = L z x := by
  suffices (pair G L).comp ((put a).flip x) = L.flip x from DFunLike.congr_fun this z
  apply on_atoms
  intro s
  rw [LinearMap.comp_apply, LinearMap.flip_apply, LinearMap.flip_apply,
    put_atom, pair_single a h]

end TopologyByExample.TriangleGroups.Dual.Twisted
