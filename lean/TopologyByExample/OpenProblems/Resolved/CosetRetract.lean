/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# TBE-OP-2412: subsets of groups closed under `x y⁻¹ z`

A nonempty subset `X` of a group that is closed under `x * y⁻¹ * z` is a left coset of a subgroup,
hence homeomorphic to a topological group and in particular a retract of one.

The statement is Question 2.7(ii) of Chapter 66 of *Open Problems in Topology II* (2007) as
printed. The argument was recorded with the problem in the catalogue.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.CosetRetract

/-- **TBE-OP-2412** is true: a nonempty subset closed under `x * y⁻¹ * z` is a retract of a
topological group. -/
theorem op2412 : Opit2Ch57To70.MoscowMClosedInGroupIsRetractOfGroup := by
  intro G _ _ hG hT X hX hc
  obtain ⟨a, ha⟩ := hX
  let H : Subgroup G := {
    carrier := {g | a * g ∈ X}
    one_mem' := by
      change a * 1 ∈ X
      rwa [mul_one]
    mul_mem' := fun {g h} hg hh ↦ by
      change a * (g * h) ∈ X
      have := hc _ hg _ ha _ hh
      rwa [show a * g * a⁻¹ * (a * h) = a * (g * h) by group] at this
    inv_mem' := fun {g} hg ↦ by
      change a * g⁻¹ ∈ X
      have := hc _ ha _ hg _ ha
      rwa [show a * (a * g)⁻¹ * a = a * g⁻¹ by group] at this }
  refine ⟨H, inferInstance, inferInstance, inferInstance, inferInstance,
    fun x ↦ ⟨a⁻¹ * x.val, ?_⟩, fun h ↦ ⟨a * h.val, h.property⟩, ?_, ?_, fun x ↦ ?_⟩
  · change a * (a⁻¹ * x.val) ∈ X
    rw [mul_inv_cancel_left]
    exact x.property
  · exact (continuous_const.mul continuous_subtypeVal).subtype_mk _
  · exact (continuous_const.mul continuous_subtypeVal).subtype_mk _
  · exact Subtype.ext (mul_inv_cancel_left _ _)

end TopologyByExample.OpenProblems.Resolved.CosetRetract
