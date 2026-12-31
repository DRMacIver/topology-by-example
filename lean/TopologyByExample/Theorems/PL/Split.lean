/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.DirectionMaps

/-!
# Splitting a cone along a marked ray

A signed coordinate extends the weight of a marked vertex past zero.
On the positive side the transverse coordinates are precisely the old
weights with the marked vertex removed. The absolute value of the signed
coordinate and the transverse mass add to the original mass.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.PL.Directions

variable {P : Type*} [PartialOrder P] [Fintype P]

/-- Coordinates along and transverse to a ray, agreeing with the
simplicial coordinates on its open star. -/
structure Split (s : Set P) (a : P) (t : Set P) where
  /-- Signed position along the line extending the marked ray. -/
  pos : Directions s → ℝ
  /-- Weights in transverse directions. -/
  side : Directions s → Directions t
  /-- The signed position is continuous. -/
  continuous_pos : Continuous pos
  /-- The transverse weights are continuous. -/
  continuous_side : Continuous side
  /-- The coordinates determine the point. -/
  inj : ∀ ⦃x y⦄, pos x = pos y → side x = side y → x = y
  /-- Every combination of coordinates occurs. -/
  onto : ∀ r z, ∃ x, pos x = r ∧ side x = z
  /-- The mass splits additively. -/
  mass_eq : ∀ x, |pos x| + (side x).mass = x.mass
  /-- Only the positive half contributes to the weight of the vertex. -/
  axis : ∀ x, max (pos x) 0 = x.wt a
  /-- On the positive side the transverse weights are unchanged. -/
  keep : ∀ x, 0 < x.wt a → ∀ i, (side x).wt i = (x.erase a).wt i

namespace Split

variable {s t : Set P} {a : P} (e : Split s a t)

theorem pos_iff (x : Directions s) : 0 < e.pos x ↔ 0 < x.wt a := by
  rw [← e.axis, lt_max_iff, lt_self_iff_false, or_false]

theorem pos_of_weight {x : Directions s} (h : 0 < x.wt a) : e.pos x = x.wt a :=
  (max_eq_left ((e.pos_iff x).mpr h).le).symm.trans (e.axis x)

theorem pos_of_zero {x : Directions s} (h : x.wt a = 0) : e.pos x ≤ 0 :=
  (le_max_left _ _).trans_eq ((e.axis x).trans h)

end Split

end TopologyByExample.PL.Directions
