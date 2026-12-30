/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.TinyBundle003
public import TopologyByExample.Spaces.TwoDenseSingletons

/-!
# Cardinal functions on the space with two dense singletons

The generic points form a single specialization class. The two endpoints
are closed and form a maximum antichain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.TwoDenseSingletons

open Cardinals.Unfloored Space

/-- A generic pair and two incomparable closed points. -/
private def table : Table (Bool ⊕ Bool) Space where
  point :=
    { toFun := Sum.elim generic endpoint
      invFun
        | generic b => .inl b
        | endpoint b => .inr b
      left_inv x := by cases x <;> rfl
      right_inv x := by cases x <;> rfl }
  rel
    | .inl _, _ => true
    | .inr i, .inr j => i == j
    | .inr _, .inl _ => false
  spec x y := by
    cases x with
    | inl i => exact iff_of_true (specializes_all i _) rfl
    | inr i =>
      change endpoint i ⤳ _ ↔ _
      rw [specializes_iff_mem_closure, (closed_endpoint i).closure_eq, Set.mem_singleton_iff]
      cases y with
      | inl j => exact iff_of_false (by intro h; cases h) Bool.false_ne_true
      | inr j =>
        change endpoint j = endpoint i ↔ (i == j) = true
        rw [endpoint.injEq, beq_iff_eq, eq_comm]

/-- The specialization quotient has three points and the closed pair witnesses the width. -/
theorem finiteProfile : Profile Space 4 3 1 2 2 2 :=
  table.profile_all ![.inl false] ![.inr false, .inr true] ![.inr false, .inr true]
    (Sum.elim (fun _ ↦ 0) (fun i ↦ if i then 1 else 0))
    ![.inl false, .inr false, .inr true] ![.inr false, .inr true]
    (by decide +kernel) (by decide +kernel)

end TopologyByExample.TwoDenseSingletons
