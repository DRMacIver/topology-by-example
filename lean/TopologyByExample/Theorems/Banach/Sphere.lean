/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.LevelSurface

/-!
# Spheres and convex boundaries in separable Banach spaces

At any positive radius the norm sphere in a separable infinite-dimensional
Banach space is homeomorphic to the whole space. The same is true of the
boundary of any bounded convex set with interior.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Metric Bornology

namespace TopologyByExample.Banach

open ConvexModel

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [SeparableSpace E]
  [CompleteSpace E]

/-- The unit sphere with the norm topology is homeomorphic to a countable
product of lines. -/
theorem unitSphere_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E) :
    Nonempty (↥(sphere (0 : E) 1) ≃ₜ (ℕ → ℝ)) := by
  obtain ⟨J, hj, hJ⟩ := exists_compact_normingMap E
  obtain ⟨p, hp, hc, hn, he⟩ := hJ.exists_height
  have hr := lt_add_one (p 0)
  obtain ⟨d, -, -, hd⟩ := normalize_sublevel hp hc hn hr
  obtain ⟨a⟩ := level_homeomorph_realPower hi hj hJ.injective hp hc hn hr he
  exact ⟨((d.image _).trans (.setCongr hd)).symm.trans a⟩

/-- The frontier of a bounded convex set with interior is homeomorphic to
the countable product of lines. -/
theorem frontier_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E)
    {A : Set E} (hc : Convex ℝ A) (hn : (interior A).Nonempty) (hb : IsBounded A) :
    Nonempty (↥(frontier A) ≃ₜ (ℕ → ℝ)) := by
  obtain ⟨e, -, -, he⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall hc hn hb
  exact ⟨((e.image _).trans (.setCongr he)).trans (unitSphere_homeomorph_realPower hi).some⟩

/-- A norm sphere of any positive radius in a separable infinite-dimensional
Banach space is homeomorphic to the countable product of real lines. -/
theorem sphere_homeomorph_realPower (hi : ¬ FiniteDimensional ℝ E) (x : E)
    {r : ℝ} (hr : 0 < r) : Nonempty (↥(sphere x r) ≃ₜ (ℕ → ℝ)) := by
  rw [← frontier_ball x hr.ne']
  exact frontier_homeomorph_realPower hi (convex_ball x r)
    (by rwa [isOpen_ball.interior_eq, nonempty_ball]) isBounded_ball

/-- Every positive-radius norm sphere is homeomorphic to its ambient
separable infinite-dimensional Banach space. -/
theorem sphere_homeomorph (hi : ¬ FiniteDimensional ℝ E) (x : E)
    {r : ℝ} (hr : 0 < r) : Nonempty (↥(sphere x r) ≃ₜ E) :=
  ⟨(sphere_homeomorph_realPower hi x hr).some.trans (homeomorph_realPower hi).some.symm⟩

end TopologyByExample.Banach
