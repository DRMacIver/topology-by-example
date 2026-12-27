/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteIsolation.Branches
public import TopologyByExample.Theorems.MonotoneDendrites.Countable

/-!
# Branching and simple directions at a point

The directions at p are pairwise disjoint open sets. In a direction
without further branches, the rooted arc order is linear.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteIsolation

namespace TopologyByExample.DendriteArms

variable {X : Type} [TopologicalSpace X] {p x y : X}

/-- A nonempty component of the complement of p. -/
abbrev Direction (p : X) := {D : Set X // ∃ x, x ≠ p ∧ D = side p x}

/-- The direction of a point distinct from p. -/
def dir (h : x ≠ p) : Direction p := ⟨side p x, x, h, rfl⟩

/-- A direction contains a branch point. -/
def Branching (D : Direction p) : Prop := ∃ x ∈ D.val, x ∈ branches X

/-- At least one direction at p contains no further branch. -/
def HasArm (p : X) : Prop := ∃ D : Direction p, ¬ Branching D

namespace Direction

variable {D E : Direction p}

/-- Every direction contains a point. -/
theorem nonempty (D : Direction p) : D.val.Nonempty := by
  obtain ⟨x, hx, e⟩ := D.property
  exact ⟨x, e.symm ▸ side_self hx⟩

/-- The puncture is not in the component. -/
theorem ne (h : x ∈ D.val) : x ≠ p := by
  obtain ⟨_, _, e⟩ := D.property
  exact side_ne (e ▸ h)

/-- Every point in a direction identifies it. -/
theorem eq_side (h : x ∈ D.val) : D.val = side p x := by
  obtain ⟨y, _, e⟩ := D.property
  exact e.trans (side_eq (e ▸ h : x ∈ side p y))

/-- Two components meeting in a point are equal. -/
theorem eq (h : x ∈ D.val) (g : x ∈ E.val) : D = E :=
  Subtype.ext ((eq_side h).trans (eq_side g).symm)

/-- A member's direction is the original direction. -/
theorem dir_eq (h : x ∈ D.val) : dir (ne h) = D := eq (side_self (ne h)) h

variable [DendriteC2.Tree X]

/-- Directions are open. -/
theorem isOpen (D : Direction p) : IsOpen D.val := by
  obtain ⟨x, hx⟩ := D.nonempty
  rw [eq_side hx]
  exact side_open p x

/-- Each point has countably many directions in a separable dendrite. -/
theorem countable [SeparableSpace X] (p : X) : Countable (Direction p) := by
  have hd : (univ : Set (Direction p)).PairwiseDisjoint Subtype.val :=
    fun _ _ _ _ hn ↦ disjoint_left.mpr fun _ hx hy ↦ hn (eq hx hy)
  exact countable_univ_iff.mp
    (hd.countable_of_isOpen (fun D _ ↦ D.isOpen) (fun D _ ↦ D.nonempty))

/-- An ancestor different from the root belongs to the same direction. -/
theorem ancestor (hy : y ∈ D.val) (hx : x ≠ p) (h : Under p x y) : x ∈ D.val := by
  rw [eq_side hy]
  exact side_swap (forward h hx)

/-- A descendant belongs to the same direction. -/
theorem descendant (hx : x ∈ D.val) (h : Under p x y) : y ∈ D.val := by
  rw [eq_side hx]
  exact forward h (ne hx)

/-- Distinct directions are separated by the root. -/
theorem separates (hd : D ≠ E) (hx : x ∈ D.val) (hy : y ∈ E.val) : p ∈ arcHull x y := by
  by_contra hn
  exact hd (eq ((eq_side hx).symm ▸ (side_iff.mpr hn : y ∈ side p x)) hy)

/-- The meet of two points of a direction is in that direction. -/
theorem meet (hx : x ∈ D.val) (hy : y ∈ D.val) : median p x y ∈ D.val := by
  obtain ⟨h, -, h'⟩ := median_mem p x y
  apply ancestor hx _ h
  intro he
  rw [eq_side hx] at hy
  exact side_iff.mp hy (he ▸ h')

/-- A direction without any branching is linearly ordered by ancestry. -/
theorem total (h : ¬ Branching D) (hx : x ∈ D.val) (hy : y ∈ D.val) :
    Under p x y ∨ Under p y x := by
  obtain ⟨ha, hb, hc⟩ := median_mem p x y
  by_cases he : x = median p x y
  · exact .inl (he.symm ▸ hb)
  by_cases hf : y = median p x y
  · exact .inr (hf.symm ▸ ha)
  have hm := meet hx hy
  exact (h ⟨_, hm, branch_of_three (ne hm).symm he hf ha hb hc⟩).elim

end Direction

end TopologyByExample.DendriteArms
