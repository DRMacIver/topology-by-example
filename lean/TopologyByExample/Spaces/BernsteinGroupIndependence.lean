/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupSpan
public import Mathlib.Algebra.Module.Submodule.Basic

/-!
# Permanent exclusions in a rational span

A forbidden second coordinate cannot lie in the final span. A putative
representation either uses only earlier first coordinates and its own,
or can be solved for a later generator with nonzero coefficient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open BernsteinRecursion Submodule

variable {V : Type} [AddCommGroup V] [Module ℚ V] (B : Set V) (x y : Index → V)

/-- Span of the initial set and both earlier coordinates. -/
noncomputable def earlier (i : Index) : Submodule ℚ V :=
  previous B i fun j _ ↦ (x j, y j)

theorem earlier_base (i : Index) : span ℚ B ≤ earlier B x y i :=
  span_mono (subset_union_left.trans subset_union_left)

theorem earlier_left {j i : Index} (h : j < i) : x j ∈ earlier B x y i :=
  subset_span (Or.inl (Or.inr ⟨⟨j, h⟩, rfl⟩))

theorem earlier_right {j i : Index} (h : j < i) : y j ∈ earlier B x y i :=
  subset_span (Or.inr ⟨⟨j, h⟩, rfl⟩)

theorem earlier_part {i : Index} {s : Finset Index} (h : ∀ j ∈ s, j < i) :
    span ℚ (B ∪ x '' (s : Set Index)) ≤ earlier B x y i := by
  refine span_le.mpr ?_
  rintro z (hz | ⟨j, hj, rfl⟩)
  · exact earlier_base B x y i (subset_span hz)
  · exact earlier_left B x y (h j hj)

variable {B x y}

/-- Each second coordinate is permanently excluded by the avoidance
conditions at its own stage and all later stages. -/
theorem excluded (h : ∀ i, x i ∉ earlier B x y i ∧
    ∀ q : ℚ, y i - q • x i ∉ earlier B x y i) (i : Index) :
    y i ∉ span ℚ (B ∪ range x) := by
  classical
  have hn : y i ∉ earlier B x y i := by simpa using (h i).2 0
  suffices he : ∀ s : Finset Index, y i ∉ span ℚ (B ∪ x '' (s : Set Index)) by
    intro hy
    obtain ⟨s, hs⟩ := finite_part hy
    exact he s hs
  intro s
  induction s using Finset.induction_on_max with
  | empty =>
    simp only [Finset.coe_empty, image_empty, union_empty]
    exact fun hy ↦ hn (earlier_base B x y i hy)
  | insert j s hs ih =>
    intro hy
    rcases lt_trichotomy j i with hj | rfl | hj
    · apply hn
      refine earlier_part B x y (s := insert j s) ?_ hy
      intro k hk
      rcases Finset.mem_insert.mp hk with rfl | hk
      · exact hj
      · exact (hs k hk).trans hj
    · rw [Finset.coe_insert, image_insert_eq, union_comm, insert_union, union_comm _ B] at hy
      obtain ⟨q, z, hz, he⟩ := mem_span_insert.mp hy
      apply (h _).2 q
      rw [he, add_sub_cancel_left]
      exact earlier_part B x y hs hz
    · rw [Finset.coe_insert, image_insert_eq, union_comm, insert_union, union_comm _ B] at hy
      obtain ⟨q, z, hz, he⟩ := mem_span_insert.mp hy
      by_cases hq : q = 0
      · subst q
        apply ih
        simpa [he] using hz
      apply (h j).1
      apply ((earlier B x y j).smul_mem_iff hq).mp
      rw [show q • x j = y i - z by rw [he, add_sub_cancel_right]]
      exact (earlier B x y j).sub_mem (earlier_right B x y hj) (earlier_part B x y hs hz)

end TopologyByExample.BernsteinGroup
