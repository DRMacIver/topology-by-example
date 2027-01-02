/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Implications
public import TopologyByExample.Theorems.AlphaTiming.Cube

/-!
# Strict finite levels inside the third gap

Any finite level can be the last successful timing rule. From the grid
onwards these are countable α₃ spaces failing α₂. Even the countable
power can remain strongly Fréchet–Urysohn.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.Alpha.Timing

open Choice CardinalCharacteristics

/-- The exact implication diagram between the finite stages. -/
theorem stage_implies_iff (h : pseudoIntersectionNumber = 𝔠) {m n : ℕ} :
    (∀ (X : Type) (_ : TopologicalSpace X) (x : X),
      Static x (· ∉ stage n) → Static x (· ∉ stage m)) ↔ m ≤ n :=
  (static_implies_iff h (law_stage m) (law_stage n)).trans stage_below_iff

/-- The prescribed level is the last successful one. The very next
ideal occurs on one disjoint array for all three row requirements. -/
theorem last_stage (h : pseudoIntersectionNumber = 𝔠) (n : ℕ) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧ Joint x (stage (n + 1)) ∧
      ¬ Space .two X ∧ ∀ m, (∀ y : X, Static y (· ∉ stage m)) ↔ m ≤ n := by
  obtain ⟨X, t, x, hx, hj, hs⟩ := Projection.represent h (law_stage (n + 1))
    (J := fun _ ↦ stage n) (fun _ ↦ law_stage n) (fun _ ↦ not_below_previous n)
  refine ⟨X, t, x, hx, hj, fun h₂ ↦ hj.failure ?_, fun m ↦ ⟨?_, ?_⟩⟩
  · exact static_of_two (law_stage _) ((space_iff_at hx.isolated _).mp h₂)
  · intro hm
    exact le_of_not_gt fun hlt ↦ hj.failure (static_stage_mono hlt (hm x))
  exact fun hm y ↦ static_stage_mono hm (hs ∅ y)

/-- α₃ does not force the cube principle, even for countable Hausdorff
spaces with strongly Fréchet–Urysohn countable power. -/
theorem three_not_cube (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Model x ∧ Space .three X ∧ ¬ Static x Cube := by
  obtain ⟨X, t, x, hx, hj, -, hs⟩ := last_stage h 1
  refine ⟨X, t, x, hx, (space_iff_at hx.isolated _).mpr (static_one.mp ((hs 1).mpr le_rfl x)), ?_⟩
  rw [cube_eq]
  exact hj.failure

/-- The cube principle itself does not force α₂. -/
theorem cube_not_two (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X),
      Model x ∧ (∀ y : X, Static y Cube) ∧ ¬ Space .two X := by
  obtain ⟨X, t, x, hx, -, hn, hs⟩ := last_stage h 2
  exact ⟨X, t, x, hx, fun y ↦ cube_eq.symm ▸ (hs 2).mpr le_rfl y, hn⟩

end TopologyByExample.Alpha.Timing
