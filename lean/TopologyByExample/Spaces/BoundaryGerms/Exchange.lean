/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoundaryGerms.Square
public import TopologyByExample.Theorems.BoundaryGerms.Swap
import Mathlib.Tactic.Linarith

/-!
# A fixed-point-free self-map of the doubled square

Move onto the vertical through a chosen Cantor point.
The new height is half the sum of the old height and the
horizontal distance to this vertical. It vanishes just at
the chosen point, whose copies can then be exchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

open scoped unitInterval

private def rise (a : I) (m : Base) : Base :=
  (a, ⟨(m.2.val + |m.1.val - a.val|) / 2, by
    have h : |m.1.val - a.val| ≤ 1 :=
      abs_le.mpr ⟨by linarith [m.1.property.1, a.property.2],
        by linarith [m.1.property.2, a.property.1]⟩
    exact ⟨by linarith [abs_nonneg (m.1.val - a.val), m.2.property.1],
      by linarith [m.2.property.2]⟩⟩)

private theorem zero_height (a : I) (m : Base) (h : (rise a m).2.val ≤ 0) :
    m = (a, 0) := by
  change (m.2.val + |m.1.val - a.val|) / 2 ≤ 0 at h
  have he : |m.1.val - a.val| = 0 :=
    by linarith [abs_nonneg (m.1.val - a.val), m.2.property.1]
  exact Prod.ext (Subtype.ext (sub_eq_zero.mp (abs_eq_zero.mp he)))
    (Subtype.ext (show m.2.val = 0 by linarith [m.2.property.1]))

theorem not_fixed_point : ¬ FixedPointProperty Square := by
  obtain ⟨p⟩ : Nonempty chosen.Layer := inferInstance
  let a := (square.place p).1
  refine square.no_fixed_point_property p (f := rise a) ?_ ?_ ?_ ?_
  · unfold rise
    fun_prop
  · exact Prod.ext rfl (Subtype.ext (show ((0 : ℝ) + |a.val - a.val|) / 2 = 0 by simp))
  · rintro ⟨x, y⟩ h
    have h₁ : a = x := congrArg Prod.fst h
    have h₂ : (y.val + |x.val - a.val|) / 2 = y.val :=
      congrArg (fun m : Base ↦ m.2.val) h
    rw [← h₁, sub_self, abs_zero] at h₂
    exact Prod.ext h₁.symm (Subtype.ext (show y.val = 0 by linarith))
  intro m hm
  exact above (lt_of_not_ge fun h ↦ hm (zero_height a m h))

end TopologyByExample.BoundaryGerms
