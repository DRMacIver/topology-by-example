/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.BooleanGrid.TreeRadical
public import Mathlib.Analysis.Normed.Group.Completion
public import Mathlib.Topology.MetricSpace.Polish

/-!
# A reflexively trivial Polish Boolean group

The countable tree group is dense in its completion. Strong continuity
therefore gives the same triviality property for this Polish group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open UniformSpace TopologicalSpace Multiplicative

namespace TopologyByExample.Banach.BooleanGrid.Tree

/-- The completed tree group is Polish. -/
theorem polishSpace_completion : PolishSpace (Multiplicative (Completion GroupSpace)) :=
  inferInstanceAs (PolishSpace (Completion GroupSpace))

/-- The root gives a nonzero point of the completion. -/
theorem root_ne_zero : (vertex [] : Completion GroupSpace) ≠ 0 := by
  intro he
  exact vertex_ne_zero [] (Completion.coe_injective GroupSpace (he.trans Completion.coe_zero.symm))

/-- Negation on the completed group is the identity. -/
theorem neg_eq_completion (x : Completion GroupSpace) : -x = x := by
  induction x using Completion.induction_on with
  | hp => exact isClosed_eq continuous_neg continuous_id
  | ih y =>
    rw [← Completion.coe_neg]
    exact congrArg (fun z : GroupSpace ↦ (z : Completion GroupSpace))
      (Finsupp.ext fun _ ↦ ZMod.neg_eq_self_mod_two _)

/-- Every strongly continuous isometric linear action of the completed
tree group on a reflexive real normed space is trivial. -/
theorem trivial_completion {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (hV : IsReflexive V) (π : StrongLinearAction (Multiplicative (Completion GroupSpace)) V)
    (g : Multiplicative (Completion GroupSpace)) (v : V) : π.act g v = v := by
  let f : Multiplicative GroupSpace →* Multiplicative (Completion GroupSpace) :=
    { toFun := fun x ↦ ofAdd (x.toAdd : Completion GroupSpace)
      map_one' := congrArg ofAdd Completion.coe_zero
      map_mul' := fun x y ↦ congrArg ofAdd (Completion.coe_add x.toAdd y.toAdd) }
  have h (x : Completion GroupSpace) : π.act (ofAdd x) v = v := by
    induction x using Completion.induction_on with
    | hp => exact isClosed_eq (π.continuous_act v) continuous_const
    | ih y => exact trivial hV (π.comp f (Completion.continuous_coe GroupSpace)) (ofAdd y) v
  exact h g.toAdd

end TopologyByExample.Banach.BooleanGrid.Tree
