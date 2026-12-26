/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCorners

/-!
# Paths in two chosen coordinates

Construct the three parts of a path through a product of blocks. The real
projection onto two coordinates can be prescribed on each part.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

variable {ι : Type*} (B : ι → Block)

/-- The product of a family of blocks inside the corresponding power of the line. -/
def box := {x : ι → Point | ∀ i, x i ∈ (B i).carrier}

/-- Projection onto a pair of real coordinates. -/
def plane (j k : ι) (x : ι → Point) := (coord (x j), coord (x k))

/-- The real plane projection is continuous. -/
theorem continuous_plane (j k : ι) : Continuous (plane j k) :=
  (continuous_coord.comp (continuous_apply j)).prodMk
    (continuous_coord.comp (continuous_apply k))

variable {B} {x y : ι → Point} {j k : ι} {a b : ℝ × ℝ}

/-- Move just two coordinates to an accessible pair of ordinary points. -/
theorem outer_leg (hjk : j ≠ k) (hx : x ∈ box B)
    (ha : a.1 ∈ accessible (B j) (x j) ∧ a.2 ∈ accessible (B k) (x k)) :
    ∃ z : ι → Point, ∃ p : Path x z,
      z j = ordinary a.1 ∧ z k = ordinary a.2 ∧
      (∀ t, p t ∈ box B) ∧ (∀ t, plane j k (p t) = line (plane j k x) a t) ∧
      ∀ i, i ≠ j → i ≠ k → ∀ t, p t i = x i := by
  classical
  let u := depart (x j) a.1 ha.1.2
  let v := depart (x k) a.2 ha.2.2
  let f (t : I) (i : ι) := if i = j then u t else if i = k then v t else x i
  have hf : Continuous f := by
    apply continuous_pi
    intro i
    by_cases h : i = j
    · simpa only [f, h, ↓reduceIte] using u.continuous
    by_cases h' : i = k
    · subst i
      simpa only [f, h, ↓reduceIte] using v.continuous
    simp only [f, h, h', ↓reduceIte]
    exact continuous_const
  have h₀ : f 0 = x := by
    funext i
    dsimp only [f]
    split_ifs with h h'
    · exact u.source.trans (congrArg x h.symm)
    · exact v.source.trans (congrArg x h'.symm)
    rfl
  let p : Path x (f 1) := ⟨⟨f, hf⟩, h₀, rfl⟩
  refine ⟨_, p, by simp [f], by simp [f, hjk.symm], ?_, ?_, ?_⟩
  · intro t i
    change f t i ∈ (B i).carrier
    dsimp only [f]
    split_ifs with h h'
    · subst i
      exact (B j).depart_mem (hx j) ha.1 _
    · subst i
      exact (B k).depart_mem (hx k) ha.2 _
    exact hx i
  · intro t
    change (coord (f t j), coord (f t k)) = _
    simp only [f, hjk.symm, ↓reduceIte, u, v, coord_depart, plane, line]
    rfl
  intro i h h' t
  change f t i = x i
  simp [f, h, h']

/-- The middle part follows the chosen segment in two coordinates and arbitrary
paths within their blocks in the remaining coordinates. -/
theorem middle_leg (hjk : j ≠ k) (hx : x ∈ box B) (hy : y ∈ box B)
    (haj : x j = ordinary a.1) (hak : x k = ordinary a.2)
    (hbj : y j = ordinary b.1) (hbk : y k = ordinary b.2)
    (ha : a.1 ∈ Ioo (B j).a (B j).b ∧ a.2 ∈ Ioo (B k).a (B k).b)
    (hb : b.1 ∈ Ioo (B j).a (B j).b ∧ b.2 ∈ Ioo (B k).a (B k).b) :
    ∃ q : Path x y, (∀ t, q t ∈ box B) ∧ ∀ t, plane j k (q t) = line a b t := by
  classical
  choose w hw using fun i ↦ (B i).isPathConnected.joinedIn _ (hx i) _ (hy i)
  let u := straight a.1 b.1
  let v := straight a.2 b.2
  let f (t : I) (i : ι) := if i = j then u t else if i = k then v t else w i t
  have hf : Continuous f := by
    apply continuous_pi
    intro i
    by_cases h : i = j
    · subst i
      simpa only [f, ↓reduceIte] using u.continuous
    by_cases h' : i = k
    · subst i
      simpa only [f, h, ↓reduceIte] using v.continuous
    simpa only [f, h, h', ↓reduceIte] using (w i).continuous
  have h₀ : f 0 = x := by
    funext i
    dsimp only [f]
    split_ifs with h h'
    · exact u.source.trans (haj.symm.trans (congrArg x h.symm))
    · exact v.source.trans (hak.symm.trans (congrArg x h'.symm))
    exact (w i).source
  have h₁ : f 1 = y := by
    funext i
    dsimp only [f]
    split_ifs with h h'
    · exact u.target.trans (hbj.symm.trans (congrArg y h.symm))
    · exact v.target.trans (hbk.symm.trans (congrArg y h'.symm))
    exact (w i).target
  refine ⟨⟨⟨f, hf⟩, h₀, h₁⟩, ?_, ?_⟩
  · intro t i
    change f t i ∈ (B i).carrier
    dsimp only [f]
    split_ifs with h h'
    · subst i
      exact (B j).straight_mem ha.1 hb.1 _
    · subst i
      exact (B k).straight_mem ha.2 hb.2 _
    exact hw i _
  intro t
  change (coord (f t j), coord (f t k)) = _
  simp only [f, hjk.symm, ↓reduceIte, u, v, coord_straight, line]

end TopologyByExample.DirectionalInterval
