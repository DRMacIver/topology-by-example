/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.Event

/-!
# The completed Boolean group

The cylinder metric stays translation invariant after completion. Bitwise
inversion is the identity, and the diameter is at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

open UniformSpace

namespace EventGroup

variable {B : Base}

theorem dist_add (x y z : EventGroup B) : dist (x + y) (x + z) = dist y z := by
  refine Completion.induction_on₃ x y z (isClosed_eq (by fun_prop) (by fun_prop)) ?_
  intro e f g
  rw [← Completion.coe_add, ← Completion.coe_add, Completion.dist_eq, Completion.dist_eq]
  exact Event.dist_add e f g

theorem neg_eq (x : EventGroup B) : -x = x := by
  refine Completion.induction_on x (isClosed_eq (by fun_prop) continuous_id) ?_
  intro e
  rw [← Completion.coe_neg, e.neg_eq]

theorem dist_bound (x y : EventGroup B) : dist x y ≤ 1 := by
  refine Completion.induction_on₂ x y (isClosed_le continuous_dist continuous_const) ?_
  intro e f
  rw [Completion.dist_eq]
  exact Cylinder.dist_bound e.indicator f.indicator

end EventGroup
end TopologyByExample.InjectiveGroup
