/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Relations
public import Mathlib.Order.Heyting.Hom

/-!
# Equality of Cantor reals

Each bit records whether a Baire coordinate is nonzero. Equality of the
corresponding Cantor reals only requires agreement on those bits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Filter hiding map_inf map_top

namespace TopologyByExample.Forcing

open Preparation

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- Boolean value of equality on Cantor space. -/
def Cichon.bitsEq (x y : RealName B) : B :=
  ⨅ j, bihimp (bitValue x j false) (bitValue y j false)

namespace Point

open Cichon

theorem eventually_bitsEq (x y : RealName B) :
    ∀ᶠ w in evaluations B, w (bitsEq x y) ↔ bits (real w x) = bits (real w y) := by
  filter_upwards [eventually_iInf (fun j ↦ bihimp (bitValue x j false) (bitValue y j false)),
    eventually_countable_forall.mpr (fun j ↦ eventually_bit x j false),
    eventually_countable_forall.mpr (fun j ↦ eventually_bit y j false)] with w hw hx hy
  rw [bitsEq, hw, funext_iff]
  refine forall_congr' fun j ↦ ?_
  rw [map_bihimp, bihimp_iff_iff, hx j, hy j]
  cases bits (real w x) j <;> cases bits (real w y) j <;> decide

end Point

namespace Cichon

open Point

@[simp] theorem bitsEq_refl (x : RealName B) : bitsEq x x = ⊤ := by
  simp [bitsEq]

theorem bitsEq_symm (x y : RealName B) : bitsEq x y = bitsEq y x := by
  exact iInf_congr fun _ ↦ bihimp_comm _ _

theorem bitsEq_trans (x y z : RealName B) : bitsEq x y ⊓ bitsEq y z ≤ bitsEq x z := by
  apply le_of_eventually
  filter_upwards [eventually_bitsEq x y, eventually_bitsEq y z, eventually_bitsEq x z]
    with w hxy hyz hxz h
  rw [map_inf] at h
  exact hxz.mpr ((hxy.mp h.1).trans (hyz.mp h.2))

theorem nullSet_ext (x y z : RealName B) : nullSet x y ⊓ bitsEq y z ≤ nullSet x z := by
  apply le_of_eventually
  filter_upwards [eventually_visits x y, eventually_bitsEq y z, eventually_visits x z]
    with w hxy hyz hxz h
  rw [map_inf] at h
  exact hxz.mpr ((hyz.mp h.2) ▸ hxy.mp h.1)

end Cichon

end TopologyByExample.Forcing
