/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Act

/-!
# Composition of the completed automorphisms

Composition agrees with addition of controls by density of the simple
sequences and of the simple events.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open UniformSpace
noncomputable section

variable {B : Base}

theorem act_zero (b : Controls B) : act b 0 = 0 := by
  have he := act_sum b 0 0
  rw [add_zero, left_eq_add] at he
  exact he

theorem zero_act (x : EventGroup B.extend) : act (0 : Controls B) x = x := by
  refine Completion.induction_on x (isClosed_eq (cont_fixed _) continuous_id) ?_
  intro e
  rw [← embed_zero, act_embed, move_zero]

theorem cont_act {T : Type*} [TopologicalSpace T] {b : T → Controls B}
    {x : T → EventGroup B.extend} (hb : Continuous b) (hx : Continuous x) :
    Continuous (fun t ↦ act (b t) (x t)) :=
  by
    have h := (continuous_act (B := B)).comp (hb.prodMk hx)
    exact h

theorem act_add (b c : Controls B) (x : EventGroup B.extend) :
    act (b + c) x = act b (act c x) := by
  refine Completion.induction_on x (isClosed_eq (cont_fixed _)
    ((cont_fixed _).comp (cont_fixed _))) ?_
  intro e
  refine dense_embed.induction_on₂ (isClosed_eq
    (cont_act continuous_add continuous_const)
    (cont_act continuous_fst (cont_act continuous_snd continuous_const))) ?_ b c
  intro a d
  rw [← embed_add, act_embed, act_embed, act_embed, move_add]

theorem controls_neg (b : Controls B) : -b = b := funext fun i ↦ EventGroup.neg_eq (b i)

theorem act_act (b : Controls B) (x : EventGroup B.extend) : act b (act b x) = x := by
  rw [← act_add, show b + b = 0 by simpa only [controls_neg] using neg_add_cancel b, zero_act]

end
end TopologyByExample.InjectiveGroup
