/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Survey
public import TopologyByExample.Theorems.DendriteCombs.Layout

/-!
# A dense comb representation along any arc

Every off-spine mark belongs to a side order because its projection is
a marked point. Thus the ordered comb exactly recovers the marked set
with its rooted order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

variable {X : Type} [TopologicalSpace X] {r z : X}

namespace Survey

variable [DendriteC2.Tree X] (S : Survey r z)

/-- Underlying dendrite point of a position on a side. -/
def sideVal (i : S.Site) (x : S.tooth i) : X :=
  Position.val (r := r) (A := S.sideMarks i) x

/-- Every side point belongs to an extra direction. -/
theorem wing (i : S.Site) (x : S.tooth i) : Wing r i.val z (S.sideVal i x) :=
  (show Position r (S.sideMarks i) from x).property.2

/-- Place the comb of the marked set in the original dendrite. -/
def native : Layout r z S.tooth where
  site := Site.val
  rises := fun _ _ h ↦ (S.line.lt _ _).mp h
  path i := i.path
  point := S.sideVal
  placed i := Position.placed _ _
  outside i x := (S.wing i x).outside i.path
  lower i x := (S.wing i x).left
  upper i j h x := by
    intro he
    have hm := under_median.mpr ⟨j.path, he⟩
    rw [(S.wing i x).median_eq i.path] at hm
    exact h.not_ge hm

/-- Every mark occurs in the native comb. -/
theorem covers {x : X} (hx : x ∈ S.marks) : ∃ i, S.native.eval i = x := by
  by_cases h : Under r x z
  · exact ⟨.spine ⟨x, hx, h⟩, rfl⟩
  have hw := Wing.of_outside h
  have hm : Under r (median r z x) z := (median_mem _ _ _).1
  have hs : median r z x ∈ S.marks := by
    by_cases ha : r = median r z x
    · exact ha ▸ S.root
    by_cases hb : z = median r z x
    · exact hb ▸ S.top
    exact S.branch (hw.branch ha hb hm)
  let i : S.Site := ⟨_, hs, hm⟩
  let a : Position r (S.sideMarks i) := ⟨x, hx, hw⟩
  exact ⟨.off i a, rfl⟩

/-- The native comb is a dense cut system. -/
theorem native_cuts : Cuts r S.native.eval := by
  refine ⟨S.native.placement, fun x y h ↦ ?_⟩
  obtain ⟨p, hp, hq⟩ := S.cuts.dense x y h
  obtain ⟨i, hi⟩ := S.covers p.property
  exact ⟨i, hi.symm ▸ hp, hi.symm ▸ hq⟩

/-- A branch point on the spine is always represented by a nonempty
side order, including at either endpoint. -/
theorem labelled (i : S.Site) (hi : i.val ∈ branches X) : Nonempty (S.tooth i) := by
  obtain ⟨x, hx⟩ := Wing.of_branch r z hi
  obtain ⟨a, ha, ha'⟩ := S.cuts.dense i.val x ⟨hx.left, hx.ne.symm⟩
  have hw := hx.move (side_swap (forward (via ha ha'.le) ha.ne.symm))
  exact ⟨(⟨a.val, a.property, hw⟩ : Position r (S.sideMarks i))⟩

/-- Conversely a nonempty side gives a branch away from the endpoints. -/
theorem branch_of_labelled (i : S.Site) (hr : r ≠ i.val) (hz : z ≠ i.val)
    (h : Nonempty (S.tooth i)) : i.val ∈ branches X :=
  (S.wing i h.some).branch hr hz i.path

end Survey

end TopologyByExample.DendriteCombs
