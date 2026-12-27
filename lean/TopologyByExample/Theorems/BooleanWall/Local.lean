/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanWall.Geometry

/-!
# Connecting nearby points in the same ball

Join nearby points in an open ball to their median with the center.
Both paths stay in the ball and close to their initial points. A sphere
of radius one third has an open ball on each side, using complementary
distances for the outer side.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.BooleanWall

variable {X : Type*} [MetricSpace X]

private theorem to_median (g : Geometry X) (x c y m : X) {δ r : ℝ}
    (hy : dist y x < δ) (hc : dist y c < r)
    (hm : dist y m + dist m c = dist y c) (hd : dist y m ≤ 2 * δ) :
    ∃ A : Set X, IsPreconnected A ∧ y ∈ A ∧ m ∈ A ∧
      A ⊆ ball x (3 * δ) ∩ ball c r := by
  obtain ⟨p, hp⟩ := g.segment y m
  refine ⟨range p, isPreconnected_range p.continuous, ⟨0, p.source⟩, ⟨1, p.target⟩, ?_⟩
  rintro _ ⟨t, rfl⟩
  constructor
  · apply mem_ball.mpr
    linarith [hp t, dist_triangle (p t) y x, dist_comm (p t) y,
      show 0 ≤ dist (p t) m from dist_nonneg]
  · apply mem_ball.mpr
    linarith [step_interval hm (hp t), show 0 ≤ dist y (p t) from dist_nonneg]

/-- Within any open ball, one can join two nearby points without
leaving a threefold enlargement of their common neighborhood. -/
theorem Geometry.connect_in_ball (g : Geometry X) (x c y z : X) {δ r : ℝ}
    (hy : y ∈ ball x δ) (hz : z ∈ ball x δ) (hyc : dist y c < r) (hzc : dist z c < r) :
    ∃ A : Set X, IsPreconnected A ∧ y ∈ A ∧ z ∈ A ∧
      A ⊆ ball x (3 * δ) ∩ ball c r := by
  obtain ⟨m, hm, hm', hm''⟩ := g.median y z c
  have hd : dist y z < 2 * δ := by
    linarith [mem_ball.mp hy, mem_ball.mp hz, dist_triangle y x z, dist_comm x z]
  obtain ⟨A, ha, hyA, hmA, hA⟩ := to_median g x c y m (mem_ball.mp hy) hyc hm'
    (by linarith [show 0 ≤ dist m z from dist_nonneg])
  obtain ⟨B, hb, hzB, hmB, hB⟩ := to_median g x c z m (mem_ball.mp hz) hzc hm''
    (by linarith [dist_comm m z, show 0 ≤ dist y m from dist_nonneg])
  exact ⟨A ∪ B, ha.union m hmA hmB hb, Or.inl hyA, Or.inr hzB, union_subset hA hB⟩

/-- Uniform control on connected subsets of both open sides of the wall. -/
theorem Geometry.local_sides (g : Geometry X) (o x : X) (U : Set X)
    (hu : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∀ y ∈ V, ∀ z ∈ V, ∀ b : Bool,
      (if b then 0 < dist y o - 1 / 3 else dist y o - 1 / 3 < 0) →
      (if b then 0 < dist z o - 1 / 3 else dist z o - 1 / 3 < 0) →
      ∃ A : Set X, IsPreconnected A ∧ y ∈ A ∧ z ∈ A ∧ A ⊆ U ∧
        ∀ a ∈ A, if b then 0 < dist a o - 1 / 3 else dist a o - 1 / 3 < 0 := by
  obtain ⟨ε, he, hε⟩ := Metric.isOpen_iff.mp hu x hx
  refine ⟨ball x (ε / 3), isOpen_ball, mem_ball_self (by linarith),
    (ball_subset_ball (by linarith)).trans hε, ?_⟩
  intro y hy z hz b
  have hs : ball x (3 * (ε / 3)) ⊆ U := (ball_subset_ball (by linarith)).trans hε
  cases b <;> simp only [Bool.false_eq_true, ↓reduceIte] <;> intro h₁ h₂
  · obtain ⟨A, ha, hyA, hzA, hA⟩ := g.connect_in_ball x o y z hy hz
      (sub_neg.mp h₁) (sub_neg.mp h₂)
    exact ⟨A, ha, hyA, hzA, fun _ h ↦ hs (hA h).1, fun _ h ↦ sub_neg.mpr
      (mem_ball.mp (hA h).2)⟩
  · obtain ⟨c, hc⟩ := g.opposite o
    obtain ⟨A, ha, hyA, hzA, hA⟩ := g.connect_in_ball x c y z (r := 2 / 3) hy hz
      (by linarith [hc y]) (by linarith [hc z])
    refine ⟨A, ha, hyA, hzA, fun _ h ↦ hs (hA h).1, fun a h ↦ ?_⟩
    linarith [mem_ball.mp (hA h).2, hc a]

end TopologyByExample.BooleanWall
