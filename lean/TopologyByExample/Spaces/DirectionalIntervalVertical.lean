/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalLegs

/-!
# Moving a single coordinate in a box

The first and fourth parts of a five-piece path are vertical in projection.
We lift these segments by keeping every other coordinate fixed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

variable {ι : Type*} {B : ι → Block} {x y : ι → Point} {j k : ι} {a : ℝ}

/-- A vertical line in the plane. Keep every coordinate except the second one fixed. -/
theorem vertical_leg (hjk : j ≠ k) (hx : x ∈ box B) (ha : a ∈ accessible (B k) (x k)) :
    ∃ z : ι → Point, ∃ p : Path x z, z j = x j ∧ z k = ordinary a ∧ (∀ t, p t ∈ box B) ∧
      (∀ t, plane j k (p t) = line (plane j k x) (coord (x j), a) t) ∧
      ∀ t, p t j = x j := by
  classical
  let v := depart (x k) a ha.2
  let f (t : I) (i : ι) := if i = k then v t else x i
  have hf : Continuous f := by
    apply continuous_pi
    intro i
    by_cases h : i = k
    · subst i
      simpa only [f, ↓reduceIte] using v.continuous
    simp only [f, h, ↓reduceIte]
    exact continuous_const
  have h₀ : f 0 = x := by
    funext i
    dsimp only [f]
    split_ifs with h
    · exact v.source.trans (congrArg x h.symm)
    rfl
  let p : Path x (f 1) := ⟨⟨f, hf⟩, h₀, rfl⟩
  refine ⟨_, p, by simp [f, hjk], by simp [f], ?_, ?_, ?_⟩
  · intro t i
    change f t i ∈ (B i).carrier
    dsimp only [f]
    split_ifs with h
    · subst i
      exact (B k).depart_mem (hx k) ha _
    exact hx i
  · intro t
    change (coord (f t j), coord (f t k)) = _
    simp only [f, hjk, ↓reduceIte, v, coord_depart, plane, line, Path.segment_same]
    rfl
  intro t
  change f t j = x j
  simp [f, hjk]

/-- Reversing a lifted segment reverses its projection. -/
theorem reverse_line {p : Path x y} {m n : ℝ × ℝ}
    (hp : ∀ t, plane j k (p t) = line m n t) (t : I) :
    plane j k (p.symm t) = line n m t := by
  rw [Path.symm_apply, Function.comp_apply, hp]
  change ((Path.segment m.1 n.1).symm t, (Path.segment m.2 n.2).symm t) = _
  rw [Path.segment_symm, Path.segment_symm]
  rfl

/-- Membership in a box is preserved on concatenation. -/
theorem trans_mem {z : ι → Point} {p : Path x y} {q : Path y z}
    (hp : ∀ t, p t ∈ box B) (hq : ∀ t, q t ∈ box B) (t : I) : p.trans q t ∈ box B := by
  have hs : range (p.trans q) ⊆ box B := by
    rw [Path.trans_range]
    exact union_subset (range_subset_iff.mpr hp) (range_subset_iff.mpr hq)
  exact hs (mem_range_self _)

end TopologyByExample.DirectionalInterval
