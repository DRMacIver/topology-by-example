/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer006

/-!
# Ground orders in larger transitive models

A lift keeps the conditions and the order unchanged. Membership, order,
compatibility and being an antichain therefore hold by the same proofs.
Density of a fixed set is absolute as well. The set of antichains can
change, so a chain condition needs a separate argument.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel


variable {V W U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  [TransitiveModel U] (P : ForcingPoset V) (h : V ⊆ W)

/-- Regard the ground order as an order in a larger model. -/
def lift : ForcingPoset W where
  P := P.P
  le := P.le
  one := P.one
  P_mem := h P.P_mem
  le_mem := h P.le_mem
  one_mem := h P.one_mem
  one_mem_P := P.one_mem_P
  le_subset := P.le_subset
  le_refl := P.le_refl
  le_trans := P.le_trans
  le_one := P.le_one

@[simp]
theorem lift_refl (e : V ⊆ V) : P.lift e = P := rfl

@[simp]
theorem lift_lift (e : W ⊆ U) : (P.lift h).lift e = P.lift (h.trans e) := rfl

@[simp]
theorem lift_P : (P.lift h).P = P.P := rfl

@[simp]
theorem lift_le : (P.lift h).le = P.le := rfl

@[simp]
theorem lift_one : (P.lift h).one = P.one := rfl

theorem lift_compat {p q : ZFSet.{u}} : (P.lift h).Compat p q ↔ P.Compat p q := Iff.rfl

theorem lift_antichain {A : ZFSet.{u}} :
    (P.lift h).IsAntichain A ↔ P.IsAntichain A := Iff.rfl

theorem lift_dense {D : ZFSet.{u}} : (P.lift h).IsDense D ↔ P.IsDense D := Iff.rfl

end TopologyByExample.Forcing.ForcingPoset
