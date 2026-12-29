/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Stages
public import TopologyByExample.Forcing.LaverAlternation.Iteration
public import TopologyByExample.Forcing.MeasuredTrees.Poset
public import TopologyByExample.Forcing.SilverModels.Poset
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# The iterands for the splitting posets with slots

Besides the iterands of the Laver alternation, we allow Silver forcing, the forcing with
measured trees, totally proper posets and Miller forcing. The extra iterands preserve the tests
with values for the tagged ground family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open CreatureModel LaverAlternation MeasuredTrees ProperIteration Silver

variable {M : CTM.{u}}

/-- The Laver alternation with Silver, measured, totally proper and Miller stages. -/
@[expose] def SlottedIterand (F : SplittingPoset M) (N : CTM.{u}) (hN : M.carrier ⊆ N.carrier)
    (Q : ForcingPoset N.carrier) : Prop :=
  IsIterand F N hN Q ∨ Q = silver hN ∨ Q = measured hN ∨ RowHitting.TotallyProper N.carrier Q ∨
    Q = millerPoset N.carrier

/-- Every iterand of the iteration is of one of the allowed kinds. -/
@[expose] def SlottedStages (F : SplittingPoset M) (S : CSIterSpec M (aleph2In M.carrier)) :
    Prop :=
  AtStages S fun N Q ↦ ∀ hN : M.carrier ⊆ N.carrier, SlottedIterand F N hN Q

end TopologyByExample.Forcing.MeasuredModel
