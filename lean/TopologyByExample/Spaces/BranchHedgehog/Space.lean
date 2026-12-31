/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Coordinates

/-!
# A hedgehog with branch-dependent neighbourhoods

Embed a countable union of copies of the unit interval in a
product of real lines. The first coordinates distinguish the
arms. Each remaining coordinate monitors a single branch of
the tree of finite words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- One coordinate for each word and one for each branch. -/
abbrev Index := Word ⊕ Branch

/-- The coordinates of the point at a given height on an arm. -/
def point (w : Word) (t : I) : Index → ℝ :=
  Sum.elim (fun v ↦ if v = w then t.val else 0) (fun h ↦ along h w t)

@[simp] theorem point_zero (w : Word) : point w 0 = 0 := by
  ext i
  cases i <;> simp [point]

theorem continuous_point (w : Word) : Continuous (point w) := by
  apply continuous_pi
  rintro (v | h)
  · change Continuous (fun t : I ↦ if v = w then t.val else (0 : ℝ))
    by_cases he : v = w <;> simp only [he, ↓reduceIte] <;> fun_prop
  exact continuous_along _ _

/-- All the arms, with the topology inherited from the product. -/
abbrev Space := ↥(range (uncurry point))

/-- The point at a given height on an arm. -/
def arm (w : Word) (t : I) : Space := ⟨point w t, (w, t), rfl⟩

/-- The common zero endpoint of the arms. -/
def root : Space := arm [] 0

theorem continuous_arm (w : Word) : Continuous (arm w) :=
  (continuous_point _).subtype_mk _

@[simp] theorem root_value : root.val = 0 := point_zero _

@[simp] theorem arm_zero (w : Word) : arm w 0 = root :=
  Subtype.ext ((point_zero _).trans root_value.symm)

theorem exists_arm (x : Space) : ∃ w t, arm w t = x :=
  let ⟨⟨w, t⟩, he⟩ := x.property
  ⟨w, t, Subtype.ext he⟩

/-- The coordinate reading the height on one arm. -/
def coord (v : Word) (x : Space) : ℝ := x.val (.inl v)

/-- The coordinate belonging to a branch. -/
def watch (h : Branch) (x : Space) : ℝ := x.val (.inr h)

theorem continuous_coord (v : Word) : Continuous (coord v) :=
  (continuous_apply _).comp continuous_subtypeVal

theorem continuous_watch (h : Branch) : Continuous (watch h) :=
  (continuous_apply _).comp continuous_subtypeVal

@[simp] theorem coord_arm (v w : Word) (t : I) :
    coord v (arm w t) = if v = w then t.val else 0 := rfl

@[simp] theorem watch_arm (h : Branch) (w : Word) (t : I) :
    watch h (arm w t) = along h w t := rfl

@[simp] theorem coord_root (v : Word) : coord v root = 0 := by simp [coord]
@[simp] theorem watch_root (h : Branch) : watch h root = 0 := by simp [watch]

theorem arm_injective (w : Word) : Injective (arm w) := by
  intro s t he
  apply Subtype.ext
  simpa using congrArg (coord w) he

/-- The hedgehog has more than one point. -/
instance nontrivial : Nontrivial Space := (arm_injective []).nontrivial

theorem coord_mem (v : Word) (x : Space) : coord v x ∈ I := by
  obtain ⟨w, t, rfl⟩ := exists_arm x
  rw [coord_arm]
  split
  · exact t.property
  exact unitInterval.zero_mem

/-- A continuous retraction onto a chosen arm, expressed in height coordinates. -/
def height (v : Word) (x : Space) : I := ⟨coord v x, coord_mem v x⟩

theorem continuous_height (v : Word) : Continuous (height v) :=
  (continuous_coord v).subtype_mk _

@[simp] theorem height_arm (w : Word) (t : I) : height w (arm w t) = t :=
  Subtype.ext (by simp [height])

theorem on_arm {x : Space} {w : Word} (hx : coord w x ≠ 0) :
    arm w (height w x) = x := by
  obtain ⟨v, t, rfl⟩ := exists_arm x
  have h : w = v := by by_contra he; simp [he] at hx
  simp [h]

theorem away {x : Space} (hx : x ≠ root) : ∃ w, coord w x ≠ 0 := by
  obtain ⟨w, t, rfl⟩ := exists_arm x
  have ht : t ≠ 0 := fun e ↦ hx (e ▸ arm_zero _)
  exact ⟨w, by simpa using unitInterval.coe_ne_zero.mpr ht⟩

end TopologyByExample.BranchHedgehog
