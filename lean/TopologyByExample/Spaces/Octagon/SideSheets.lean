/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.Assembly
public import TopologyByExample.Spaces.Octagon.DoubleCharts

/-!
# The two sectors along a right page

A right page has exactly one neighbouring left page of each type.
Off its central face this gives two sheets of the inner attaching
map. Forgetting the copy number in the book supplies their continuous
inverses.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

/-- Neighbour of a given left type at a fixed right page. -/
def fromRight (j : Side) (b : Bool) : Side := (b, if j.1 then b ^^ j.2 else j.2)

theorem right_left (i : Side) (b : Bool) : fromRight (adjacent i b) i.1 = i := by
  revert i b
  decide

theorem left_right (j : Side) (b : Bool) : adjacent (fromRight j b) j.1 = j := by
  revert j b
  decide

theorem side_collar (i : Side) (b : Bool) (t : I) (x : Surface) :
    side i (Pages.collar id b (t, x)) = Pages.collar Prod.fst (adjacent i b) (t, x) := by
  rw [Pages.collar_apply, Pages.collar_apply]
  unfold side
  erw [Hub.reindex_line]

namespace Book

/-- Interior of a selected right page in the book. -/
def page (j : Side) : Set Book :=
  Hub.blade (walls Side) (fun j ↦ attaching j.1) j

theorem page_open (j : Side) : IsOpen (page j) := Hub.blade_open _ _ _

theorem collar_page (j k : Side) (t : I) (x : Surface) :
    Pages.collar Prod.fst k (t, x) ∈ page j ↔ 0 < t ∧ k = j :=
  Hub.line_blade (walls Side) (fun l ↦ attaching l.1) j t ⟨k, x⟩

theorem side_forget (j : Side) (b : Bool) (x : Book) (hx : x ∈ page j) :
    side (fromRight j b) (forget x) = x := by
  obtain ⟨k, t, y, rfl⟩ := Pages.collar_onto Prod.fst x
  obtain ⟨_, rfl⟩ := (collar_page j k t y).mp hx
  have h : forget (Pages.collar Prod.fst k (t, y)) = Pages.collar id k.1 (t, y) := by
    rw [Pages.collar_apply, Pages.collar_apply]
    unfold forget
    erw [Hub.reindex_line]
    rfl
  rw [h, side_collar, left_right]

theorem side_label {j i : Side} {x : Double} (hx : side i x ∈ page j) :
    fromRight j i.1 = i := by
  obtain ⟨b, t, y, rfl⟩ := Pages.collar_onto id x
  rw [side_collar, collar_page] at hx
  rw [← hx.2, right_left]

end Book

namespace Octagon

/-- A region of the central piece away from the common surface product. -/
def faceRegion (j : Side) : Set (Surface × Book) := Prod.snd ⁻¹' Book.page j

theorem faceRegion_open (j : Side) : IsOpen (faceRegion j) :=
  (Book.page_open j).preimage continuous_snd

/-- The two neighbouring sectors in the octagon. -/
def neighbours (j : Side) : TwoSheets (collect inner) (faceRegion j) where
  lift b := ⟨fun z ↦ ⟨fromRight j b, z.val.1, forget z.val.2⟩, continuous_sigmaMk.comp
    (continuous_subtypeVal.fst.prodMk (forget.continuous.comp continuous_subtypeVal.snd))⟩
  proj b z := Prod.ext rfl (Book.side_forget j b z.val.2 z.property)
  apart _ h := Bool.false_ne_true (congrArg (fun a ↦ a.1.1) h)
  full := by
    rintro ⟨z, hz⟩ ⟨i, x, y⟩ (he : (x, side i y) = z)
    subst z
    refine ⟨i.1, ?_⟩
    change (⟨fromRight j i.1, x, forget (side i y)⟩ : Σ _ : Side, Surface × Double) = _
    rw [Book.side_label (x := y) hz, forget_side]

set_option synthInstance.maxSize 2048 in
theorem right_chart (j : Side) (x : Surface) (z : Book) (hz : z ∈ Book.page j) :
    Chart 6 (Hub.base inner outer (x, z)) := by
  let a : faceRegion j := ⟨(x, z), hz⟩
  have ha := (faceRegion_open j).mem_nhds a.property
  have hc : Chart 5 ((neighbours j).lift false a) :=
    (Chart.product (Surface.chart x) (Double.chart (forget z))).push .sigmaMk
  have h := (neighbours j).chart a ha hc
  exact (neighbours j).collar_chart (family outer) a ha h

end Octagon

end TopologyByExample.CWOctagon
