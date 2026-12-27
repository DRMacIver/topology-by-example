/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Saturation
public import Mathlib.Topology.Separation.GDelta

/-!
# Detecting closures by three real coordinates

For a fixed set one can choose a stage after which only the collapsed
coordinates and one chart height are needed. Below height one use the
chart. At height one use the closure requests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn Cardinal Filter Topology

namespace Plan

variable (e : Plan)

/-- A finite projection retaining the collapsed height and the height at stage i. -/
def project (i : Stage) (p : Point) : (ℝ × ℝ) × ℝ := (collapse p, (e.row i).z p)

-- Point has a different topology for each enumeration, with no preferred global instance.
set_option linter.concreteInstances false

variable [t : TopologicalSpace Point] (h : t = e.space)

include h

theorem continuous_project (i : Stage) : Continuous (e.project i) :=
  (e.continuous_collapse h).prodMk (e.continuous_height h i)

theorem detect (A : Set Point) :
    ∃ i : Stage, ∀ j ≥ i, ∀ p, e.project j p ∈ closure (e.project j '' A) → p ∈ closure A := by
  obtain ⟨D, hd, -, i, hi⟩ := e.saturation h A
  refine ⟨i, fun j hj p hp ↦ ?_⟩
  by_cases hm : p ∈ (e.row j).domain
  · let q (z : (ℝ × ℝ) × ℝ) := (z.1.1, z.2)
    let V := {z : (ℝ × ℝ) × ℝ | z.2 < 1}
    have hv : IsOpen V := isOpen_lt continuous_snd continuous_const
    have hq : Continuous q := continuous_fst.fst.prodMk continuous_snd
    have hm' : MapsTo q (V ∩ e.project j '' A)
        ((e.row j).coord '' ((e.row j).domain ∩ A)) := by
      rintro _ ⟨hz, p', hp', rfl⟩
      exact ⟨p', ⟨hz, hp'⟩, rfl⟩
    apply closure_mono (inter_subset_right (s := (e.row j).domain))
    exact e.transfer h j hm inter_subset_left (hm'.closure hq (hv.inter_closure ⟨hm, hp⟩))
  have hm' : MapsTo Prod.fst (e.project j '' A) (collapse '' A) := by
    rintro _ ⟨x, hx, rfl⟩
    exact mem_image_of_mem _ hx
  exact closure_mono hd (hi p (fun he ↦ hm ((e.extendsOfLE hj).sub he))
    (hm'.closure continuous_fst hp))

end Plan

end TopologyByExample.NormalSurface
