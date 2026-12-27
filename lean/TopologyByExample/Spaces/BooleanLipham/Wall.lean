/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Recursion
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Two-sided walls in Boolean groups

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}

/-- Local hypotheses for choosing a connected subgroup with monochromatic wall traces. -/
structure Wall (f : X → ℝ) : Prop where
  /-- The group has exponent two. -/
  twice : ∀ x : X, x + x = 0
  /-- The sides are defined by a continuous real function. -/
  cont : Continuous f
  /-- The neutral element is off the wall. -/
  origin : f 0 ≠ 0
  /-- The wall is nonempty. -/
  hit : ∃ x, f x = 0
  /-- The wall is approached from both sides. -/
  signs : ∀ x, f x = 0 → ∀ U : Set X, IsOpen U → x ∈ U →
    (∃ y ∈ U, f y < 0) ∧ ∃ z ∈ U, 0 < f z
  /-- The intersection with a nontrivial translate is relatively nowhere dense. -/
  moves : ∀ x, f x = 0 → ∀ U : Set X, IsOpen U → x ∈ U → ∀ h : X, h ≠ 0 →
    ∃ y ∈ U, f y = 0 ∧ f (y + h) ≠ 0
  /-- On either strict side nearby points can be joined locally within the side. -/
  joins : ∀ x, f x = 0 → ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∀ y ∈ V, ∀ z ∈ V, ∀ b : Bool,
      Sign b (f y) → Sign b (f z) →
        ∃ A : Set X, IsPreconnected A ∧ y ∈ A ∧ z ∈ A ∧ A ⊆ U ∧ ∀ a ∈ A, Sign b (f a)
  /-- The wall has no isolated points. -/
  crowded : ∀ x, f x = 0 → ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ y ∈ U, f y = 0 ∧ y ≠ x

namespace Wall

variable (w : Wall f)
include w

theorem cancel (x y : X) : x + y + y = x := by rw [add_assoc, w.twice, add_zero]

theorem off (U : Set X) (ho : IsOpen U) (hn : U.Nonempty) : ∃ y ∈ U, f y ≠ 0 := by
  obtain ⟨x, hx⟩ := hn
  by_cases hz : f x = 0
  · obtain ⟨y, hy, h⟩ := (w.signs x hz U ho hx).1
    exact ⟨y, hy, h.ne⟩
  · exact ⟨_, hx, hz⟩

theorem side (b : Bool) : IsOpen {x | Sign b (f x)} ∧ {x | Sign b (f x)}.Nonempty := by
  obtain ⟨x, hx⟩ := w.hit
  obtain ⟨⟨y, _, hy⟩, z, _, hz⟩ := w.signs x hx univ isOpen_univ (mem_univ _)
  cases b
  · exact ⟨isOpen_lt w.cont continuous_const, y, hy⟩
  · exact ⟨isOpen_lt continuous_const w.cont, z, hz⟩

end Wall

end TopologyByExample.BooleanLipham
