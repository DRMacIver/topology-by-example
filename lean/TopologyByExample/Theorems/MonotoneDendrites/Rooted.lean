/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Leaves

/-!
# The rooted arc order on a dendrite

The rooted arc order has chain predecessor sets. Its upper cones are
closed, its strict upper cones are open and the median is a meet.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

namespace TopologyByExample.MonotoneDendrites

variable {X : Type*} [TopologicalSpace X] {r x y z u v : X}

/-- The rooted arc order. -/
def Under (r x y : X) : Prop := x ∈ arcHull r y

/-- The strict rooted arc order. -/
def Strict (r x y : X) : Prop := Under r x y ∧ x ≠ y

/-- Every point is its own ancestor. -/
theorem Under.refl (r x : X) : Under r x x := right_mem_arcHull _ _

/-- Every rooted arc starts at the root. -/
theorem Under.root (r x : X) : Under r r x := left_mem_arcHull _ _

/-- The weak comparison underlying a strict comparison. -/
theorem Strict.le (h : Strict r x y) : Under r x y := h.1

/-- Strictly comparable points are distinct. -/
theorem Strict.ne (h : Strict r x y) : x ≠ y := h.2

variable [DendriteC2.Tree X]

/-- The rooted arc order is transitive. -/
theorem Under.trans (h : Under r x y) (g : Under r y z) : Under r x z := above_subset h g

/-- The rooted arc order is antisymmetric. -/
theorem Under.antisymm (h : Under r x y) (g : Under r y x) : x = y := above_antisymm h g

/-- Strict comparison rules out the reverse comparison. -/
theorem Strict.not_ge (h : Strict r x y) : ¬ Under r y x := fun g ↦ h.2 (h.1.antisymm g)

/-- Weak comparison followed by strict comparison. -/
theorem Under.trans_lt (h : Under r x y) (g : Strict r y z) : Strict r x z :=
  ⟨h.trans g.1, fun e ↦ g.not_ge (e ▸ h)⟩

/-- Strict comparison followed by weak comparison. -/
theorem Strict.trans_le (h : Strict r x y) (g : Under r y z) : Strict r x z :=
  ⟨h.1.trans g, fun e ↦ h.not_ge (e.symm ▸ g)⟩

/-- Strict comparison is transitive. -/
theorem Strict.trans (h : Strict r x y) (g : Strict r y z) : Strict r x z := h.trans_le g.1

/-- Two points below a common bound are comparable. -/
theorem Under.chain (h : Under r x z) (g : Under r y z) : Under r x y ∨ Under r y x := by
  by_cases he : Under r x y
  · exact .inl he
  exact .inr (before g h (side_iff.mpr he))

/-- A point on an arc between comparable points lies above the lower endpoint. -/
theorem Under.segment (h : Under r x y) (hz : z ∈ arcHull x y) : Under r x z := by
  rcases arc_via r z y h with he | he
  · exact he
  · have heq := first_last hz (left_mem_arcHull _ _) he
    exact heq ▸ Under.refl r x

/-- The upper cone of a point contains every arc joining two of its points. -/
theorem Under.convex (h : Under r x y) (g : Under r x z) (hw : u ∈ arcHull y z) :
    Under r x u := by
  rcases arc_via y x z hw with hu | hu
  · rw [arcHull_comm] at hu
    exact h.segment hu
  · exact g.segment hu

/-- A point of an arc lies below at least one of its endpoints. -/
theorem arc_under (r : X) (h : z ∈ arcHull x y) : Under r z x ∨ Under r z y := by
  rw [Under, arcHull_comm]
  exact arc_via _ r _ h

/-- The median with the root is a greatest common ancestor. -/
theorem under_median : Under r x (median r y z) ↔ Under r x y ∧ Under r x z := by
  obtain ⟨hy, hz, h⟩ := median_mem r y z
  exact ⟨fun hx ↦ ⟨hx.trans hy, hx.trans hz⟩, fun hx ↦ hx.1.convex hx.2 h⟩

/-- Each nontrivial comparable interval has an intermediate point. -/
theorem Strict.between (h : Strict r x y) : ∃ z, Strict r x z ∧ Strict r z y := by
  obtain ⟨z, hz, hx, hy⟩ := DendriteC2.exists_between h.2
  exact ⟨z, ⟨h.1.segment hz, hx.symm⟩, subarc h.1 (right_mem_arcHull _ _) hz, hy⟩

/-- Upper cones are closed. -/
theorem closed_upper (r x : X) : IsClosed {y | Under r x y} := closed_above _ _

/-- Strict upper cones are open. -/
theorem open_strict (r x : X) : IsOpen {y | Strict r x y} := by
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  exact ⟨side x y, fun _ hz ↦ ⟨separates hy.1 hz, (side_ne hz).symm⟩,
    side_open _ _, side_self hy.2.symm⟩

/-- Arc convexity implies preconnectedness. -/
theorem preconnected_of_convex {A : Set X}
    (h : ∀ x ∈ A, ∀ y ∈ A, arcHull x y ⊆ A) : IsPreconnected A :=
  isPreconnected_of_forall_pair fun x hx y hy ↦ ⟨_, h x hx y hy, left_mem_arcHull _ _,
    right_mem_arcHull _ _, (arc_connected _ _).isPreconnected⟩

end TopologyByExample.MonotoneDendrites
