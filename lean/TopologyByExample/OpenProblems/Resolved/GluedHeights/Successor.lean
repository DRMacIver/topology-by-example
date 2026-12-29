/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.GluedHeights.Copies
import Mathlib.Tactic

/-!
# Successor heights with the same isolated cardinal

At positive height the point at infinity of the sum is never isolated.
Compactification therefore preserves the required isolated cardinal
and gives a space of the next height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GluedHeights

open Set Filter Topology
open Cardinal hiding univ

open scoped _root_.OnePoint

variable {α : Ordinal.{0}}

theorem step_size (P : Example α) (ha : 0 < α) : #(iso (Step P.X)) = ℵ₁ := by
  let e (p : ℕ × iso P.X) : Step P.X := copy p.1 p.2.val
  have hi : Function.Injective e := by
    rintro ⟨n, x⟩ ⟨m, y⟩ h
    have hxy : (n, x.val) = (m, y.val) := OnePoint.coe_injective h
    exact Prod.ext (Prod.mk.inj hxy).1 (Subtype.ext (Prod.mk.inj hxy).2)
  have hr : iso (Step P.X) = range e := by
    ext z
    constructor
    · intro hz
      have hn : z ≠ ∞ := by
        rintro rfl
        have h : 1 ≤ α := by
          simpa only [Order.succ_eq_add_one, zero_add] using (Order.succ_le_of_lt ha)
        exact hz.2 (iteratedDerivedSet_antitone _ h (infty_survives P.alive))
      obtain ⟨⟨n, x⟩, rfl⟩ := OnePoint.ne_infty_iff_exists.mp hn
      have h : x ∈ iso P.X := ⟨mem_univ _, fun hx ↦
        hz.2 ((Weiss.mem_derivative_iff (copy_open n) x 1).mpr hx)⟩
      exact ⟨(n, ⟨x, h⟩), rfl⟩
    · rintro ⟨⟨n, x⟩, rfl⟩
      exact ⟨mem_univ _, fun h ↦ x.property.2
        ((Weiss.mem_derivative_iff (copy_open n) x.val 1).mp h)⟩
  rw [hr, mk_range_eq e hi, mk_prod, lift_id, lift_id, mk_nat, P.size]
  exact Cardinal.mul_eq_right aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero

theorem successor (P : Example α) (ha : 0 < α) : Nonempty (Example (α + 1)) := by
  refine ⟨{ X := Step P.X, size := step_size P ha, stop := step_empty P.stop, alive := ?_ }⟩
  intro β hβ
  exact ⟨∞, iteratedDerivedSet_antitone _ (Order.le_of_lt_succ hβ)
    (infty_survives P.alive)⟩

end TopologyByExample.OpenProblems.Resolved.GluedHeights
