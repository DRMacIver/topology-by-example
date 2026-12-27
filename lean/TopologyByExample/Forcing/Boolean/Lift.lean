/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Equality
public import TopologyByExample.Forcing.Poset.Generic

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

namespace TopologyByExample.Forcing

namespace ForcingPoset

variable {V W U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  [TransitiveModel U] (P : ForcingPoset V) (h : V ⊆ W)

/-- The data of a forcing order determine it. -/
@[ext]
theorem ext {R S : ForcingPoset V} (hP : R.P = S.P) (hl : R.le = S.le)
    (ho : R.one = S.one) : R = S :=
  ext_fields hP hl ho

/-- Regard the ground order as an order in a larger model. -/
def lift {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (T : ForcingPoset M) (h : M ⊆ N) : ForcingPoset N where
  P := T.P
  le := T.le
  one := T.one
  P_mem := h T.P_mem
  le_mem := h T.le_mem
  one_mem := h T.one_mem
  one_mem_P := T.one_mem_P
  le_subset := T.le_subset
  le_refl := T.le_refl
  le_trans := T.le_trans
  le_one := T.le_one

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

end ForcingPoset

/-- A filter which is generic over a larger model is generic over the smaller one. -/
theorem IsGeneric.of_lift {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    {R : ForcingPoset M} {h : M ⊆ N} {G : Set ZFSet.{u}} (hG : IsGeneric (R.lift h) G) :
    IsGeneric R G where
  subset := hG.subset
  one_mem := hG.one_mem
  upward := hG.upward
  directed := hG.directed
  meets_dense D hD hd := hG.meets_dense D (h hD) hd

end TopologyByExample.Forcing
