/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.Diagram
public import TopologyByExample.Spaces.MarkedTriangle.FreeIntegral
public import TopologyByExample.Spaces.MarkedTriangle.FirstHomology

/-!
# Integral homology of an aspherical space with the marked group

Surjectivity of integral characters onto characters modulo each
integer gives torsion freeness of the middle group. In degrees
three and above the orientation class suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual

theorem periods : LiftsPeriods Gamma := by
  intro m c
  let p := (Int.castAddHom (ZMod m)).toMultiplicative
  have hp : Function.Surjective p := fun y ↦ by
    obtain ⟨n, hn⟩ := ZMod.intCast_surjective y.toAdd
    exact ⟨Multiplicative.ofAdd n, Multiplicative.toAdd.injective hn⟩
  obtain ⟨f, hf⟩ := lift_gamma c p hp
  exact ⟨f, fun g ↦ congrArg Multiplicative.toAdd (hf g)⟩

private theorem cancel {M : Type} [AddCommGroup M] (e : M ≃+ ℤ)
    (a : M) (n : ℕ) (hn : n ≠ 0) (h : n • a = 0) : a = 0 := by
  have hz := congrArg e h
  rw [map_nsmul, nsmul_eq_mul, map_zero] at hz
  apply e.injective
  rw [map_zero]
  exact (mul_eq_zero.mp hz).resolve_left (Int.ofNat_ne_zero.mpr hn)

theorem torsion_free (h : Infinite first.W) (k : Infinite second.W)
    {X : Type} [TopologicalSpace X] [PathConnectedSpace X] [AsphericalSpace X]
    (x : X) (iso : Gamma ≃* FundamentalGroup X x) : TorsionFreeHomologySpace X := by
  have := h
  have := k
  obtain ⟨e⟩ := diagram.fourth x iso cocompact
  constructor
  intro n
  match n with
  | 0 => exact cancel (pathConnectedSingularHomologyZeroEquiv (X := X) ℤ).toAddEquiv
  | 1 => exact first_free x iso
  | 2 =>
    exact diagram.second_free x iso Letters.first_realizes.exact_order
      Letters.second_realizes.exact_order cocompact periods
  | 3 => exact diagram.third_free x iso cocompact
  | 4 => exact cancel e.toAddEquiv
  | m + 5 => exact fun a _ _ _ ↦ (diagram.high x iso (m + 5) (by omega)).elim a 0

assert_standard_axioms torsion_free

end TopologyByExample.TriangleGroups.Marked
