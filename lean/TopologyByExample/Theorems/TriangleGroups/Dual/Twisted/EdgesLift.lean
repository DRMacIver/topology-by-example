/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Primitive
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Evaluation
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.LiftDual

/-!
# Lifting a twisted edge cochain

Integrate the edge cochain upstairs and lift its translation defect.
Lifting the primitive equivariantly with this defect and taking
differences gives a closed cochain with torsion-free target.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz

variable {G A B : Type} [Group G] [AddCommGroup A] [AddCommGroup B] (R : Resolution G)
  [Finite (Orbits G (R.B 2))] {a : Rep G A} [Module.Free ℤ A]

theorem lift_edge_cochain (h : LiftsDual a) (q : Orb G (R.B 1) A →ₗ[ℤ] B)
    (hq : ∀ y, q (differential R a 1 y) = 0) :
    ∃ (D : TorsionFreeCover B) (L : Ch (R.B 1) →ₗ[ℤ] A →ₗ[ℤ] D.T),
      (∀ z, L (R.d 1 z) = 0) ∧
      (∀ g z, L (push (g • ·) z) = contra a D.T g (L z)) ∧
      ∀ z, post A D.send (L z) = test a q z := by
  have ht (z) : test a q (R.d 1 z) = 0 := by
    apply LinearMap.ext
    intro x
    rw [test_apply, ← (compatible R _).transfer_put]
    exact hq _
  obtain ⟨F, c, hc, hF, he⟩ :=
    integrate_equivariant R (contra a B) (test a q) ht (test_equivariant a q)
  obtain ⟨D, e, hd, hp⟩ := h B c hc
  obtain ⟨H, hH, hπ⟩ :=
    hF.lift (post_surjective D.onto) (post_equivariant a D.send) hd hp
  refine ⟨D, (lin H).comp (R.d 0), ?_, ?_, ?_⟩
  · intro z
    rw [LinearMap.comp_apply, R.dd, map_zero]
  · intro g z
    rw [LinearMap.comp_apply, LinearMap.comp_apply, compatible R _, hH.linear,
      boundary_aug, zero_smul, zero_add]
  intro z
  have hl : (post A D.send).comp (lin H) = lin F := by
    apply on_atoms
    intro s
    rw [LinearMap.comp_apply, lin_atom, lin_atom, hπ]
  rw [LinearMap.comp_apply, ← LinearMap.comp_apply (post A D.send), hl, he]

theorem edge_saturated [Finite (Orbits G (R.B 1))] (h : LiftsDual a) :
    Saturated (differential R a 1) := by
  let q := (LinearMap.range (differential R a 1)).mkQ
  obtain ⟨D, L, hd, he, hp⟩ := lift_edge_cochain R h q fun y ↦
    (Submodule.Quotient.mk_eq_zero _).mpr ⟨y, rfl⟩
  refine saturated_by_lift (pair G L) D.send ?_ ?_
  · intro y
    suffices (pair G L).comp (differential R a 1) = 0 from DFunLike.congr_fun this y
    apply ext_single a
    intro s x
    unfold differential
    rw [LinearMap.comp_apply, (compatible R _).transfer_single,
      pair_put a he, hd, LinearMap.zero_apply, LinearMap.zero_apply]
  intro y
  suffices D.send.comp (pair G L) = q from DFunLike.congr_fun this y
  apply ext_single a
  intro s x
  rw [LinearMap.comp_apply, ← put_atom, pair_put a he,
    ← post_apply, hp, test_apply]

end TopologyByExample.TriangleGroups.Dual.Twisted
