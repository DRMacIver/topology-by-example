/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanWall.MeasureAlgebra
public import TopologyByExample.Theorems.BooleanWall.Perturb
public import TopologyByExample.Theorems.BooleanWall.Local

/-!
# A Boolean Polish group with a separating sphere

The sphere of radius one third in the measure algebra has no
isolated points. On each side of it nearby points can be joined
locally. No nonzero translate contains a relatively open part of
the sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.BooleanWall

/-- A connected, locally connected Polish Boolean group with a continuous
real function whose zero set separates the group locally and meets
every nontrivial translate in a relatively nowhere dense set. -/
theorem exists_group :
    ∃ (X : Type) (_ : AddCommGroup X) (_ : TopologicalSpace X) (_ : IsTopologicalAddGroup X)
      (_ : PolishSpace X) (_ : ConnectedSpace X) (_ : LocallyConnectedSpace X) (f : X → ℝ),
      (∀ x : X, x + x = 0) ∧ Continuous f ∧ f 0 ≠ 0 ∧ (∃ x, f x = 0) ∧
      (∀ x, f x = 0 → ∀ U : Set X, IsOpen U → x ∈ U →
        (∃ y ∈ U, f y < 0) ∧ ∃ z ∈ U, 0 < f z) ∧
      (∀ x, f x = 0 → ∀ U : Set X, IsOpen U → x ∈ U →
        ∀ h : X, h ≠ 0 → ∃ y ∈ U, f y = 0 ∧ f (y + h) ≠ 0) ∧
      (∀ x, f x = 0 → ∀ U : Set X, IsOpen U → x ∈ U →
        ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ∀ y ∈ V, ∀ z ∈ V, ∀ b : Bool,
          (if b then 0 < f y else f y < 0) → (if b then 0 < f z else f z < 0) →
          ∃ A : Set X, IsPreconnected A ∧ y ∈ A ∧ z ∈ A ∧ A ⊆ U ∧
            ∀ a ∈ A, if b then 0 < f a else f a < 0) ∧
      (∀ x, f x = 0 → ∀ U : Set X, IsOpen U → x ∈ U → ∃ y ∈ U, f y = 0 ∧ y ≠ x) := by
  obtain ⟨X, _, hp, g, h⟩ := Algebra.exists_normed
  have : PathConnectedSpace X := g.pathConnectedSpace
  have : LocallyPathConnectedSpace X := g.locallyPathConnectedSpace
  let f (x : X) := dist x 0 - 1 / 3
  have hf (x : X) : f x = 0 ↔ dist x 0 = 1 / 3 := sub_eq_zero
  refine ⟨X, inferInstance, inferInstance, inferInstance, hp, inferInstance, inferInstance,
    f, h, (continuous_id.dist continuous_const).sub continuous_const, ?_, ?_, ?_, ?_,
    fun x _ ↦ g.local_sides 0 x, ?_⟩
  · norm_num [f]
  · obtain ⟨x, hx⟩ := g.exists_point 0
    exact ⟨x, (hf x).mpr hx⟩
  · intro x hx U hu hxU
    obtain ⟨⟨y, hy, hy'⟩, ⟨z, hz, hz'⟩⟩ := g.both_sides 0 x ((hf x).mp hx) U hu hxU
    exact ⟨⟨y, hy, sub_neg.mpr hy'⟩, ⟨z, hz, sub_pos.mpr hz'⟩⟩
  · intro x hx U hu hxU a ha
    obtain ⟨y, hy, hy', hn⟩ := g.avoid 0 x ((hf x).mp hx) U hu hxU a ha
    refine ⟨y, hy, (hf y).mpr hy', fun he ↦ hn ?_⟩
    have hd := dist_add_right y a a
    rw [h a] at hd
    exact hd.symm.trans ((hf _).mp he)
  · intro x hx U hu hxU
    obtain ⟨y, hy, hy', hn⟩ := g.no_isolated 0 x ((hf x).mp hx) U hu hxU
    exact ⟨y, hy, (hf y).mpr hy', hn⟩

end TopologyByExample.BooleanWall
