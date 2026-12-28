/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.MeagreOrder.ReadWalk
public import TopologyByExample.Forcing.Boolean.Ideal
public import TopologyByExample.Forcing.Boolean.Tukey

/-!
# Domination from inclusion of meagre sets

A single name for a counterexample witnesses the contrapositive of the
comparison, on every part of the Boolean algebra on which domination fails.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory.Order

open Point Preparation Filter BooleanRelation

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- The code asking for zero blocks whose lengths are determined by f. -/
def blocksName (f : RealName B) : MeagreCode B :=
  Code.toBoolean (blocks_named f) (Eventually.of_forall fun _ => dense_blocks _)

theorem blocks_eval (f : RealName B) :
    ∀ᶠ w in evaluations B, (blocksName f).atPoint w = blocks (real w f) :=
  Code.atPoint_toBoolean (blocks_named f) _

/-- A name for the finite extension lengths demanded by c. -/
def demandName (c : MeagreCode B) : RealName B :=
  (real_name (f := fun w => demand (c.atPoint w)) (readable_demand c)).choose

theorem demand_eval (c : MeagreCode B) :
    ∀ᶠ w in evaluations B, real w (demandName c) = demand (c.atPoint w) :=
  (real_name (f := fun w => demand (c.atPoint w)) (readable_demand c)).choose_spec

theorem domination_from_inclusion :
    Tukey (@rel B _ 2) (codeInclusion (@sectionValue B _)) := by
  refine ⟨blocksName, demandName, fun f c => ?_⟩
  obtain ⟨x, hx⟩ := real_name (f := fun w => counter (c.atPoint w) (real w f))
    (readable_counter c f)
  refine iInf_le_of_le x ?_
  change sectionValue x (blocksName f) ⇨ sectionValue x c ≤ rel 2 f (demandName c)
  rw [himp_eq]
  refine ((c.section_rep x).sup ((blocksName f).section_rep x).compl).le (dom_rep _ _) ?_
  filter_upwards [c.eventually_dense, hx, blocks_eval f, demand_eval c] with w hd he hb hd'
  rw [he, hb, hd']
  intro h
  by_contra hf
  exact h.elim (counter_outside hd hf) fun h' => h' (counter_in_blocks hd hf)

end TopologyByExample.Forcing.BooleanCategory.Order
