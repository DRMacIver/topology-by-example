/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Krzempek.View

/-!
# An interval parameter distinguishing the ends

Factor the parameter through the display so that it is constant on each pair.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Krzempek

open unitInterval

/-- Separate two points in a metric space with no extra zeros or ones. -/
theorem exists_parameter {X : Type*} [MetricSpace X] {a b : X} (hne : a ≠ b) :
    ∃ f : C(X, I), (∀ x, f x = 0 ↔ x = a) ∧ ∀ x, f x = 1 ↔ x = b := by
  have hd (x : X) : 0 < dist x a + dist x b :=
    (dist_pos.mpr hne).trans_le (dist_triangle_left a b x)
  refine ⟨⟨fun x ↦ ⟨dist x a / (dist x a + dist x b), div_nonneg dist_nonneg (hd x).le,
    (div_le_one (hd x)).mpr (le_add_of_nonneg_right dist_nonneg)⟩, ?_⟩, ?_, ?_⟩
  · apply Continuous.subtype_mk
    exact (continuous_id.dist continuous_const).div
      ((continuous_id.dist continuous_const).add (continuous_id.dist continuous_const))
      fun x ↦ (hd x).ne'
  · intro x
    rw [Subtype.ext_iff]
    change dist x a / (dist x a + dist x b) = 0 ↔ x = a
    simp [div_eq_zero_iff, (hd x).ne']
  · intro x
    rw [Subtype.ext_iff]
    change dist x a / (dist x a + dist x b) = 1 ↔ x = b
    rw [div_eq_one_iff_eq (hd x).ne']
    simp

theorem screen_separator :
    ∃ f : C(Screen, I), (∀ x, f x = 0 ↔ x = display left) ∧
      ∀ x, f x = 1 ↔ x = display right := by
  let := TopologicalSpace.metrizableSpaceMetric Screen
  exact exists_parameter display_ne

/-- The common parameter on each fibre of the row display. -/
def parameter : C(Row, I) := screen_separator.choose.comp ⟨display, continuous_display⟩

theorem parameter_zero {x : Row} : parameter x = 0 ↔ x = left :=
  (screen_separator.choose_spec.1 _).trans display_left

theorem parameter_one {x : Row} : parameter x = 1 ↔ x = right :=
  (screen_separator.choose_spec.2 _).trans display_right

@[simp] theorem parameter_left : parameter left = 0 := parameter_zero.mpr rfl

@[simp] theorem parameter_right : parameter right = 1 := parameter_one.mpr rfl

theorem parameter_eq {x y : Row} (h : display x = display y) : parameter x = parameter y :=
  congrArg screen_separator.choose h

end TopologyByExample.Krzempek
