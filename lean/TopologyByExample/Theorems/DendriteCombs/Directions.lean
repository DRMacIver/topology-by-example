/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneDendrites.Rooted

/-!
# Testing the extra directions at a point of an arc

The directions off an arc can be recognized from its endpoints and
the tree betweenness relation. We will distinguish branch points with
one such direction from those with two or more.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
  {r p q a b c x y z : X}

/-- The middle of a strict-weak chain lies in the arc joining the extremes. -/
theorem via (h : Strict r x y) (g : Under r y z) : y ∈ arcHull x z :=
  (arc_via r x z g).resolve_left h.not_ge

/-- The left endpoint of a chain lies in the direction towards the root. -/
theorem back (h : Strict r x y) : x ∈ side y r := side_iff.mpr h.not_ge

/-- Two successive open arcs meeting head-to-tail determine a strict chain. -/
theorem along (h : Strict r x y) (g : Strict x y z) : Strict r y z := by
  have hy := separates (show y ∈ arcHull z x by rw [arcHull_comm]; exact g.le)
    (side_swap (back h))
  rw [arcHull_comm] at hy
  exact ⟨hy, g.ne⟩

/-- A witness in a direction apart from the two tested directions at p. -/
structure Wing (a p b x : X) : Prop where
  /-- The witness is away from the puncture. -/
  ne : x ≠ p
  /-- It is separated from the first endpoint. -/
  left : p ∈ arcHull a x
  /-- It is separated from the other endpoint. -/
  right : p ∈ arcHull b x

/-- At least two extra directions at p apart from the tested ones. -/
def Fork (a p b : X) : Prop :=
  ∃ x y, Wing a p b x ∧ Wing a p b y ∧ p ∈ arcHull x y

namespace Wing

omit [DendriteC2.Tree X] in
/-- Reverse the tested directions. -/
theorem swap (h : Wing a p b x) : Wing b p a x := ⟨h.ne, h.right, h.left⟩

/-- Moving within a direction preserves the extra-direction condition. -/
theorem move (h : Wing a p b x) (hy : y ∈ side p x) : Wing a p b y :=
  ⟨side_ne hy, separates h.left hy, separates h.right hy⟩

/-- The two reference points can be moved in their respective directions. -/
theorem change (h : Wing a p b x) (ha : y ∈ side p a) (hb : z ∈ side p b) :
    Wing y p z x := by
  refine ⟨h.ne, ?_, ?_⟩
  · rw [arcHull_comm]
    exact separates (by rw [arcHull_comm]; exact h.left) ha
  rw [arcHull_comm]
  exact separates (by rw [arcHull_comm]; exact h.right) hb

/-- The attachment is the projection of an extra-direction witness. -/
theorem median_eq (h : Wing r p z x) (hp : Under r p z) : median r z x = p :=
  (eq_median hp h.left h.right).symm

/-- The witness does not lie on the spine. -/
theorem outside (h : Wing r p z x) (hp : Under r p z) : ¬ Under r x z := by
  intro hn
  exact h.ne ((show Under r x p from (h.median_eq hp) ▸
    under_median.mpr ⟨hn, .refl _ _⟩).antisymm h.left)

omit [DendriteC2.Tree X] in
/-- An extra direction at an interior point witnesses branching. -/
theorem branch (h : Wing a p b x) (ha : a ≠ p) (hb : b ≠ p)
    (hp : p ∈ arcHull a b) : p ∈ branches X :=
  branch_of_three ha hb h.ne hp h.left h.right

/-- A branch always supplies a witness outside two prescribed directions. -/
theorem of_branch (a b : X) (h : p ∈ branches X) : ∃ x, Wing a p b x := by
  obtain ⟨x, y, hx, hy, he, hax, hay⟩ := two_away h a
  rcases arc_via _ b _ he with hb | hb
  · exact ⟨x, hx, hax, by rwa [arcHull_comm]⟩
  exact ⟨y, hy, hay, hb⟩

/-- Every off-spine point lies in an extra direction at its projection. -/
theorem of_outside (h : ¬ Under r x z) : Wing r (median r z x) z x := by
  obtain ⟨hu, hv, hw⟩ := median_mem r z x
  exact ⟨fun e ↦ h (e.symm ▸ hu), hv, hw⟩

end Wing

/-- The test is independent of the representatives of the two directions. -/
theorem Fork.change (h : Fork a p b) (ha : y ∈ side p a) (hb : z ∈ side p b) :
    Fork y p z := by
  obtain ⟨u, v, hu, hv, he⟩ := h
  exact ⟨_, _, hu.change ha hb, hv.change ha hb, he⟩

/-- Comparable points off the spine have identical projections. -/
theorem same_projection (h : ¬ Under r x z) (g : Under r x y) :
    median r z x = median r z y := by
  obtain ⟨hu, hv, -⟩ := median_mem r z x
  have hw := Wing.of_outside h
  exact ((hw.move (forward (via (r := r) ⟨hv, hw.ne.symm⟩ g) hw.ne)).median_eq hu).symm

end TopologyByExample.DendriteCombs
