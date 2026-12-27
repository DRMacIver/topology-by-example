/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.QuadraticFiniteOrbits
import Mathlib.Tactic.Ring

/-!
# Two strictly preperiodic critical points

The parameter `-2` gives an interval and its critical point ends at
a fixed point. For `I` the critical orbit instead reaches a two-cycle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Complex

namespace TopologyByExample

/-- At the left tip, the critical value maps to the fixed point two. -/
theorem neg_two_mem_quadraticMisiurewiczSet : (-2 : ℂ) ∈ quadraticMisiurewiczSet := by
  refine mem_quadraticMisiurewiczSet_of_mapsTo (S := {-2, 2})
    ((finite_singleton _).insert _) (by simp) (by norm_num) ?_
  rintro z (rfl | hz)
  · exact Or.inr (by norm_num [quadraticMap, MLC.f])
  · obtain rfl := mem_singleton_iff.mp hz
    exact Or.inr (by norm_num [quadraticMap, MLC.f])

/-- At the parameter `I` the strict orbit is `I, I - 1, -I, I - 1, …`. -/
theorem I_mem_quadraticMisiurewiczSet : I ∈ quadraticMisiurewiczSet := by
  have hn : I - 1 ≠ 0 := sub_ne_zero.mpr fun h ↦ by
    have := congrArg Complex.re h
    simp at this
  refine mem_quadraticMisiurewiczSet_of_mapsTo (S := {I, I - 1, -I})
    (((finite_singleton _).insert _).insert _) (by simp) ?_ ?_
  · simp [Ne.symm hn, Ne.symm I_ne_zero]
  rintro z (rfl | rfl | hz)
  · exact Or.inr (Or.inl (by simp only [quadraticMap, MLC.f, I_sq]; ring))
  · refine Or.inr (Or.inr (mem_singleton_iff.mpr ?_))
    simp only [quadraticMap, MLC.f, sub_sq, I_sq]
    ring
  · obtain rfl := mem_singleton_iff.mp hz
    exact Or.inr (Or.inl (by simp only [quadraticMap, MLC.f, neg_sq, I_sq]; ring))

end TopologyByExample
