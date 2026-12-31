/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.SurfaceCharts
public import TopologyByExample.Spaces.Octagon.BoundarySheets
public import TopologyByExample.Spaces.Octagon.TwoCollars
public import TopologyByExample.Spaces.Octagon.Complementary
public import TopologyByExample.Spaces.Octagon.Roots

/-!
# A single page of the book

The page is a mapping cylinder, with the surface at its free end.
Away from the core circles of the spine the interior charts follow
from the two-sheet description of the boundary map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge Spine Thirds

theorem wind_surjective {p : ℕ} (hp : 0 < p) : Surjective (wind p) := by
  intro x
  obtain ⟨t, _, rfl⟩ := wrap_surj x
  exact ⟨wrap (t / p), by rw [wind_wrap, mul_div_cancel₀ _ (Nat.cast_ne_zero.mpr hp.ne')]⟩

theorem attaching_surjective (b : Bool) : Surjective (attaching b) := by
  rintro (x | ⟨i, y⟩ | ⟨t, i, x⟩)
  · exact ⟨left x, rfl⟩
  · obtain ⟨x, rfl⟩ := wind_surjective (mult_pos b i) y
    exact ⟨line attach attach (lower 1) ⟨i, x⟩,
      (boundary_lower _ _ _ _ _).trans (spoke_one _ _ _)⟩
  exact ⟨line attach attach (lower t) ⟨i, x⟩,
    (boundary_lower _ _ _ _ _).trans (line_mid _ _ _ _)⟩

theorem Surface.line_surjective (z : Surface) :
    ∃ i t x, line attach attach t ⟨i, x⟩ = z := by
  cases z with
  | left x =>
    obtain ⟨⟨i, y⟩, rfl⟩ := attach_surjective x
    exact ⟨i, 0, y, line_zero _ _ _⟩
  | right x =>
    obtain ⟨⟨i, y⟩, rfl⟩ := attach_surjective x
    exact ⟨i, 1, y, line_one _ _ _⟩
  | mid t a => exact ⟨a.1, t, a.2, line_mid _ _ _ _⟩

/-- A page before attachment to other pages. -/
abbrev Page (b : Bool) := Bridge (.id Surface) (attaching b)

namespace Page

variable (b : Bool)

set_option synthInstance.maxSize 1024 in
instance : T2Space (Page b) :=
  inferInstanceAs (T2Space (Bridge (.id Surface) (attaching b)))

set_option synthInstance.maxSize 1024 in
instance reversed : T2Space (Bridge (attaching b) (.id Surface)) :=
  inferInstanceAs (T2Space (Bridge (attaching b) (.id Surface)))

theorem chart_off_core (z : Core b) (hz : z ∈ U attach (powers (mult b))) :
    Chart 3 (right (f := .id Surface) (g := attaching b) z) := by
  let S : TwoSheets (attaching b) (U attach (powers (mult b))) := sheets (mult b) twist
  let x := (⟨z, hz⟩ : U attach (powers (mult b)))
  have h := (openU _ _).mem_nhds hz
  have hc := S.chart x h (Surface.chart _)
  exact (S.collar_chart (.id Surface) x h hc).map (reversal _ _)

/-- Collapse the page to its spine. -/
def projection : C(Page b, Core b) :=
  desc _ _ (attaching b) (.id _) ((attaching b).comp .snd) (fun _ ↦ rfl) (fun _ ↦ rfl)

@[simp] theorem projection_line (t : I) (x : Surface) :
    projection b (line _ (attaching b) t x) = attaching b x := by
  erw [projection, desc_line]
  rfl

/-- A core circle as a subset of the page. -/
def axis (i : Fin 3) (x : Turn) : Page b := right (core (mult b) i x)

theorem chart_of_axes (h : ∀ i x, Chart 3 (axis b i x))
    (z : Page b) (hz : 0 < height z) : Chart 3 z := by
  cases z with
  | left => exact (lt_irrefl _ hz).elim
  | mid t a => exact inside_chart _ _ _ (Surface.chart a)
  | right x =>
    cases x with
    | left => exact chart_off_core b _ (left_mem _ _ _)
    | mid => exact chart_off_core b _ (mid_mem _ _ _ _).1
    | right a => exact h a.1 a.2

end Page

end TopologyByExample.CWOctagon
