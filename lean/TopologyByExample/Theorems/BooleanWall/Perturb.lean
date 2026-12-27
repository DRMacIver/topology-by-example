/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanWall.Geometry

/-!
# Small perturbations on a sphere

For two spheres of radius one third through a common point, move first
towards one center and the antipode of the other. Then move the same
distance towards both antipodes. This returns to the first sphere
while leaving the second.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.BooleanWall

variable {X : Type*} [MetricSpace X]

/-- The sphere of radius one third is nonempty. -/
theorem Geometry.exists_point (g : Geometry X) (o : X) :
    ∃ x, dist x o = 1 / 3 := by
  obtain ⟨e, he⟩ := g.opposite o
  obtain ⟨x, hx, _⟩ := g.step o e (d := 1 / 3) (by norm_num)
    (by linarith [he o, dist_self o])
  exact ⟨x, (dist_comm x o).trans hx⟩

/-- Both sides of a sphere meet every neighborhood of each wall point. -/
theorem Geometry.both_sides (g : Geometry X) (o x : X) (hx : dist x o = 1 / 3)
    (U : Set X) (hu : IsOpen U) (hxU : x ∈ U) :
    (∃ y ∈ U, dist y o < 1 / 3) ∧ ∃ z ∈ U, 1 / 3 < dist z o := by
  obtain ⟨ε, he, hε⟩ := Metric.isOpen_iff.mp hu x hxU
  obtain ⟨d, hd, hd'⟩ := exists_between (lt_min he (by norm_num : (0 : ℝ) < 1 / 3))
  obtain ⟨r, hr⟩ := g.opposite o
  obtain ⟨y, hy, hy'⟩ := g.step x o hd.le (by linarith [(lt_min_iff.mp hd').2])
  obtain ⟨z, hz, hz'⟩ := g.step x r hd.le (by linarith [(lt_min_iff.mp hd').2, hr x])
  have hs : d < ε := (lt_min_iff.mp hd').1
  exact ⟨⟨y, hε (mem_ball.mpr (by rw [dist_comm, hy]; exact hs)), by linarith⟩,
    ⟨z, hε (mem_ball.mpr (by rw [dist_comm, hz]; exact hs)), by linarith [hr x, hr z]⟩⟩

/-- A sphere of the same radius and a different center misses a point
in every relative neighborhood. -/
theorem Geometry.avoid (g : Geometry X) (o x : X) (hx : dist x o = 1 / 3)
    (U : Set X) (hu : IsOpen U) (hxU : x ∈ U) (h : X) (hne : h ≠ o) :
    ∃ y ∈ U, dist y o = 1 / 3 ∧ dist y h ≠ 1 / 3 := by
  by_cases heq : dist x h = 1 / 3
  · obtain ⟨ε, he, hε⟩ := Metric.isOpen_iff.mp hu x hxU
    obtain ⟨a, ha⟩ := g.opposite o
    obtain ⟨b, hb⟩ := g.opposite h
    obtain ⟨d, hd, hd'⟩ := exists_between (lt_min (half_pos he)
      (lt_min (half_pos (dist_pos.mpr hne.symm)) (by norm_num : (0 : ℝ) < 1 / 6)))
    have ⟨h₁, h₂⟩ := lt_min_iff.mp hd'
    have ⟨h₃, h₄⟩ := lt_min_iff.mp h₂
    obtain ⟨w, hw, hwo, hwb⟩ := g.common_step x o b hd.le (by linarith [hb o, hb x])
    obtain ⟨y, hy, hya, hyb⟩ := g.common_step w a b hd.le
      (by linarith [g.dist_le_one a b, ha w, hb x])
    have hdist : dist y x < ε := by
      rw [dist_comm]
      linarith [dist_triangle x w y]
    refine ⟨y, hε (mem_ball.mpr hdist), ?_, ?_⟩
    · linarith [ha w, ha y]
    · exact ne_of_gt (by linarith [hb y, hb x])
  exact ⟨x, hxU, hx, heq⟩

/-- The sphere has no isolated point. -/
theorem Geometry.no_isolated (g : Geometry X) (o x : X) (hx : dist x o = 1 / 3)
    (U : Set X) (hu : IsOpen U) (hxU : x ∈ U) :
    ∃ y ∈ U, dist y o = 1 / 3 ∧ y ≠ x := by
  obtain ⟨a, ha⟩ := g.opposite o
  obtain ⟨h, hh, hh'⟩ := g.step x a (d := 1 / 3) (by norm_num) (by linarith [ha x])
  have hn : h ≠ o := by
    intro he
    subst h
    linarith [ha o, ha x, dist_self o]
  obtain ⟨y, hy, hy', hn'⟩ := g.avoid o x hx U hu hxU h hn
  exact ⟨y, hy, hy', fun he ↦ hn' (he.symm ▸ hh)⟩

end TopologyByExample.BooleanWall
