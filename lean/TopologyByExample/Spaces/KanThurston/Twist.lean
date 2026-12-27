/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Primitive
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Int.Defs

/-!
# Twisting transport around an infinite-order loop

A lift of the loop raises an integer coordinate by one. Conjugating
a product transport by powers of an invariant group element realises
that element as the change of the last coordinate around the loop.
This does not change transport at any constant section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

open Equiv

variable {H J K R A G : Type} [PartialOrder H] [PartialOrder J] [PartialOrder R] [Group G]

/-- A monotone loop whose lift increases an integer coordinate by one. -/
structure RisingLoop (J H K : Type) [PartialOrder J] [PartialOrder H] where
  /-- Start in the parameter order. -/
  l : J
  /-- End in the parameter order. -/
  r : J
  /-- Basepoint in the ambient order. -/
  b : H
  /-- The path itself. -/
  path : J →o H
  /-- It starts at the basepoint. -/
  start : path l = b
  /-- It ends at the basepoint. -/
  finish : path r = b
  /-- Transport of the auxiliary states. -/
  lift : Flat H (Perm K)
  /-- Transport along the path up to each parameter. -/
  deck : J → Perm K
  /-- The specified transport is consistent with the lift. -/
  primitive : (lift.pull path).Primitive l deck
  /-- Numbering within the orbits of the loop. -/
  height : K → ℤ
  /-- The loop advances by one. -/
  rise : ∀ k : K, height (deck r k) = height k + 1

namespace Flat

/-- Add a stationary factor to an action. -/
def stationary (T : Flat R (Perm A)) (B : Type) : Flat R (Perm (A × B)) :=
  T.prod ⟨fun _ ↦ 1, fun _ ↦ rfl, fun _ _ ↦ (one_mul _).symm⟩

/-- A change of frame at each vertex. -/
def gauge (T : Flat R (Perm A)) (u : R → Perm A) : Flat R (Perm A) where
  step {x y} h := u y * T.step h * (u x)⁻¹
  unit x := by rw [T.unit, mul_one, mul_inv_cancel]
  comp h k := by
    simp only [T.comp h k, mul_assoc, inv_mul_cancel_left]

end Flat

namespace RisingLoop

variable (E : RisingLoop J H K) (T : Flat R (Perm A)) (d : R → A → G)

/-- An invariant discrepancy on the first factor. -/
def Invariant (T : Flat R (Perm A)) (d : R → A → G) : Prop :=
  ∀ ⦃x y⦄ (h : x ≤ y) s, d y (T.step h s) = d x s

/-- Change the last coordinate by the indicated power of the discrepancy. -/
def shear (x : R) : Perm (A × K × G) where
  toFun s := (s.1, s.2.1, d x s.1 ^ E.height s.2.1 * s.2.2)
  invFun s := (s.1, s.2.1, (d x s.1 ^ E.height s.2.1)⁻¹ * s.2.2)
  left_inv s := by simp
  right_inv s := by simp

/-- The lifted transport with the discrepancy inserted. -/
def twist : Flat (R × H) (Perm (A × K × G)) :=
  ((T.pull (OrderHom.fst : R × H →o R)).prod
    ((E.lift.pull (OrderHom.snd : R × H →o H)).stationary G)).gauge
    (fun p ↦ E.shear d p.1)

theorem twist_step (hd : Invariant T d) {x y : R} {u v : H} (h : (x, u) ≤ (y, v))
    (s : A) (k : K) (g : G) :
    (E.twist T d).step h (s, k, g) =
      (T.step h.1 s, E.lift.step h.2 k,
        d x s ^ (E.height (E.lift.step h.2 k) - E.height k) * g) := by
  change (T.step h.1 s, E.lift.step h.2 k, d y (T.step h.1 s) ^ E.height (E.lift.step h.2 k) *
    ((d x s ^ E.height k)⁻¹ * g)) = _
  rw [hd h.1, zpow_sub, mul_assoc]

theorem twist_constant (hd : Invariant T d) (b : H) {x y : R} (h : x ≤ y) :
    (E.twist T d).step ((slice R b).monotone h) = (T.stationary (K × G)).step h := by
  ext ⟨s, k, g⟩ : 1
  rw [E.twist_step T d hd (show (x, b) ≤ (y, b) from ⟨h, le_rfl⟩)]
  change (T.step h s, E.lift.step (le_refl b) k,
    d x s ^ (E.height (E.lift.step (le_refl b) k) - E.height k) * g) = _
  rw [E.lift.unit, Perm.one_apply, sub_self, zpow_zero, one_mul]
  rfl

end RisingLoop

end TopologyByExample.KanThurston
