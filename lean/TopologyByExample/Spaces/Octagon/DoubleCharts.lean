/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.PageCharts
public import TopologyByExample.Spaces.Octagon.Wing
public import TopologyByExample.Spaces.Octagon.Pages

/-!
# Charts on the double of two pages

The central annular collars of the two pages supply the two sheets
over the common surface. Elsewhere charts are inherited from the
interior of the corresponding page.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

namespace Double

/-- The two sides at the common boundary surface. -/
def sheets : TwoSheets (collect (walls Bool)) univ where
  lift b := ⟨fun x ↦ ⟨b, x.val⟩, continuous_sigmaMk.comp continuous_subtypeVal⟩
  proj _ _ := rfl
  apart _ h := Bool.false_ne_true (congrArg Sigma.fst h)
  full := by
    rintro ⟨x, hx⟩ ⟨b, y⟩ (h : y = x)
    subst y
    exact ⟨b, rfl⟩

set_option synthInstance.maxSize 2048 in
theorem common_chart (x : Surface) :
    Chart 3 (Pages.face (id : Bool → Bool) x) :=
  sheets.collar_chart (family attaching) ⟨x, mem_univ _⟩ univ_mem (Surface.chart _)

set_option synthInstance.maxSize 2048 in
theorem page_chart (b : Bool) (z : Double)
    (hz : z ∈ Hub.blade (walls Bool) attaching b) : Chart 3 z :=
  Hub.blade_chart _ _ b injective_id (Page.chart b) z hz

theorem chart (x : Double) : Chart 3 x := by
  rcases x with x | ⟨b, y⟩ | ⟨t, b, z⟩
  · exact common_chart x
  · exact page_chart b _ rfl
  exact page_chart b _ rfl

end Double

namespace Pages

variable {ι : Type} (u : ι → Bool)

theorem collar_onto [Nonempty ι] (z : Pages u) : ∃ j t x, collar u j (t, x) = z := by
  rcases z with x | ⟨j, y⟩ | ⟨t, j, x⟩
  · exact ⟨Classical.arbitrary _, 0, x, collar_zero _ _ _⟩
  · obtain ⟨x, rfl⟩ := attaching_surjective (u j) y
    exact ⟨j, 1, x, collar_one _ _ _⟩
  exact ⟨j, t, x, collar_mid _ _ _ _⟩

theorem collar_height (j : ι) (t : I) (x : Surface) : height (collar u j (t, x)) = t :=
  height_line _ _

theorem collar_eq {i j : ι} {t : I} {x y : Surface} (ht : t < 1)
    (he : collar u i (t, x) = collar u j (t, y)) :
    x = y ∧ (t ≠ 0 → i = j) := by
  by_cases hz : t = 0
  · subst t
    rw [collar_zero, collar_zero, face_apply, face_apply] at he
    exact ⟨left.inj he, fun h ↦ (h rfl).elim⟩
  rw [collar_apply, collar_apply] at he
  have he' := line_injective hz ht.ne he
  exact ⟨congrArg (fun a : Σ _ : ι, Surface ↦ a.2) he', fun _ ↦ congrArg Sigma.fst he'⟩

end Pages

end TopologyByExample.CWOctagon
