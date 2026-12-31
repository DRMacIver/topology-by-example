/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Codes
public import TopologyByExample.Theorems.OrderRealizationMap

/-!
# A free homeomorphism of the eighty-vertex complex

The permutation of the finite order has order five. Its realization
cannot fix a point since the greatest vertex with positive weight
would then be fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open TopologyByExample.McCord

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

theorem validTurn : sphere.isMapList turn = true := by decide +kernel

theorem respects : sphere.columnsOK turn true = true := by decide +kernel

/-- A fifth-order permutation of the partial order. -/
@[expose] def advance : sphere.Space →o sphere.Space where
  toFun := sphere.mapOfList validTurn
  monotone' := fun a b h ↦ Code.monotone_mapOfList validTurn
    (Code.columnsOK_sound validTurn respects).1 a b h

theorem advance_val (a : sphere.Space) : (advance a).val = turn.getD a.val 0 := rfl

theorem advance_five : ∀ a, advance (advance (advance (advance (advance a)))) = a := by
  decide +kernel

theorem advance_ne : ∀ a, advance a ≠ a := by decide +kernel

/-- Reverse the cyclic motion with four positive steps. -/
private def reverseTurn := advance.comp (advance.comp (advance.comp advance))

/-- Move every vertex to the next one in its cycle and extend linearly. -/
def rotation : Realization sphere.Space ≃ₜ Realization sphere.Space where
  toFun := Realization.map advance
  invFun := Realization.map reverseTurn
  left_inv := Realization.map_leftInverse advance (g := reverseTurn) advance_five
  right_inv := Realization.map_leftInverse reverseTurn (g := advance) advance_five
  continuous_toFun := (Realization.map advance).continuous
  continuous_invFun := (Realization.map reverseTurn).continuous

theorem rotation_greatestVertex (w : Realization sphere.Space) :
    (rotation w).greatestVertex = advance w.greatestVertex :=
  Realization.greatestVertex_map _ _

theorem rotation_ne (w : Realization sphere.Space) : rotation w ≠ w := by
  intro he
  exact advance_ne w.greatestVertex ((rotation_greatestVertex w).symm.trans
    (congrArg Realization.greatestVertex he))

end TopologyByExample.FinitePoset.SmallOrders.Seifert
