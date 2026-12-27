/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Convex.PartitionOfUnity
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith

/-!
# Extending a continuous function with local convex control

The values of the extension near each point of the closed set lie in the
convex hull of nearby prescribed values. The radius in the closed set is at
most four times the distance to the point in question. The same bound works
for all functions and all closed sets in a metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Metric Topology

namespace TopologyByExample

variable {Z E : Type*} [MetricSpace Z] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {S : Set Z}

/-- A function on a closed part of a metric space has a continuous extension
whose values at distance `r` from a point of that part use only convex
combinations of prescribed values within distance `4r` of that point. -/
theorem exists_controlled_extension (hs : IsClosed S) {v : Z → E} (hv : ContinuousOn v S) :
    ∃ u : Z → E, Continuous u ∧ EqOn u v S ∧
      ∀ x ∈ S, ∀ y (V : Set E), Convex ℝ V →
        (∀ a ∈ S, dist a x ≤ 4 * dist y x → v a ∈ V) → u y ∈ V := by
  classical
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact ⟨fun _ ↦ 0, continuous_const, by simp, by simp⟩
  let A (y : (Sᶜ : Set Z)) := {a ∈ S | dist y.val a < 3 * infDist y.val S}
  let T (y : (Sᶜ : Set Z)) := convexHull ℝ (v '' A y)
  have h (y : (Sᶜ : Set Z)) : ∃ c, ∀ᶠ z in 𝓝 y, c ∈ T z := by
    have hp := (hs.notMem_iff_infDist_pos hn).mp y.property
    obtain ⟨a, ha, hya⟩ := (infDist_lt_iff (x := y.val) hn).mp
      (show infDist y.val S < 3 * infDist y.val S by linarith)
    have ho : IsOpen {z : (Sᶜ : Set Z) | dist z.val a < 3 * infDist z.val S} :=
      isOpen_lt (continuous_subtypeVal.dist continuous_const)
        (continuous_const.mul ((continuous_infDist_pt S).comp continuous_subtypeVal))
    exact ⟨v a, (ho.eventually_mem hya).mono fun z hz ↦
      subset_convexHull ℝ (v '' A z) ⟨a, ⟨ha, hz⟩, rfl⟩⟩
  obtain ⟨g, hg⟩ := exists_continuous_forall_mem_convex_of_local_const
    (t := T) (fun _ ↦ convex_convexHull ℝ _) h
  let u (z : Z) := if hz : z ∈ S then v z else g ⟨z, hz⟩
  have he : EqOn u v S := fun _ hz ↦ dite_eq_left hz
  have hb (x : Z) (hx : x ∈ S) (y : Z) (V : Set E) (hc : Convex ℝ V)
      (hV : ∀ a ∈ S, dist a x ≤ 4 * dist y x → v a ∈ V) : u y ∈ V := by
    by_cases hy : y ∈ S
    · rw [he hy]
      exact hV _ hy (by linarith [dist_nonneg (x := y) (y := x)])
    have hi : v '' A ⟨y, hy⟩ ⊆ V := by
      rintro _ ⟨a, ⟨ha, hd⟩, rfl⟩
      apply hV a ha
      change dist y a < 3 * infDist y S at hd
      rw [dist_comm] at hd
      linarith [dist_triangle a y x, infDist_le_dist_of_mem (x := y) hx]
    rw [show u y = g ⟨y, hy⟩ from dite_eq_right hy]
    exact convexHull_min hi hc (hg ⟨y, hy⟩)
  refine ⟨u, continuous_iff_continuousAt.mpr fun x ↦ ?_, he, hb⟩
  by_cases hx : x ∈ S
  · rw [Metric.continuousAt_iff]
    intro ε hε
    obtain ⟨δ, hδ, hd⟩ := Metric.continuousWithinAt_iff.mp (hv x hx) ε hε
    refine ⟨δ / 4, by linarith, fun y hy ↦ ?_⟩
    rw [he hx]
    exact hb x hx y _ (convex_ball (v x) ε) fun a ha ha' ↦ hd ha (by linarith)
  have hc : ContinuousOn u Sᶜ := by
    rw [continuousOn_iff_continuous_domRestrict]
    have hu : (Sᶜ : Set Z).domRestrict u = g := funext fun y ↦ dite_eq_right y.property
    rw [hu]
    exact g.continuous
  exact hc.continuousAt (hs.isOpen_compl.mem_nhds hx)

/-- A nonnegative function on a closed set extends strictly positively off it.
An upper bound on nearby prescribed values increases by at most the distance
from the reference point. -/
theorem exists_controlled_extension_pos (hs : IsClosed S) {v : Z → ℝ}
    (hv : ContinuousOn v S) (hn : ∀ z ∈ S, 0 ≤ v z) :
    ∃ u : Z → ℝ, Continuous u ∧ EqOn u v S ∧ (∀ z ∉ S, 0 < u z) ∧
      ∀ x ∈ S, ∀ y r, (∀ a ∈ S, dist a x ≤ 4 * dist y x → v a < r) →
        u y < r + dist y x := by
  rcases S.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fun _ ↦ 1, continuous_const, by simp, by simp, by simp⟩
  obtain ⟨w, hw, he, hb⟩ := exists_controlled_extension hs hv
  refine ⟨fun z ↦ w z + infDist z S, hw.add (continuous_infDist_pt S), ?_, ?_, ?_⟩
  · intro x hx
    simp [he hx, infDist_zero_of_mem hx]
  · intro y hy
    obtain ⟨x, hx⟩ := hne
    exact add_pos_of_nonneg_of_pos
      (hb x hx y _ (convex_Ici 0) (fun a ha _ ↦ hn a ha))
      ((hs.notMem_iff_infDist_pos ⟨x, hx⟩).mp hy)
  intro x hx y r h
  exact add_lt_add_of_lt_of_le (hb x hx y _ (convex_Iio r) h) (infDist_le_dist_of_mem hx)

end TopologyByExample
