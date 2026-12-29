/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceScalar
public import TopologyByExample.Theorems.SurfacePlanarRank
public import Mathlib.Topology.OpenPartialHomeomorph.Composition

/-!
# Adapted coordinates at a regular level

In a compatible chart around each level point the function minus one
is precisely the vertical coordinate. This also describes the level
set topologically in any smaller neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Atlas

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} {x : X}
  {e : Chart X} {f : X → ℝ}

/-- A chart in which the function minus one is the second coordinate. -/
structure Adapted (A : Atlas X) (f : X → ℝ) (e : Chart X) : Prop where
  /-- Compatibility with the atlas throughout the chart domain. -/
  admits : e.source ⊆ A.admits e
  /-- The second coordinate in the chart. -/
  vertical : ∀ y ∈ e.source, (e y).im = f y - 1

theorem Adapted.level (h : A.Adapted f e) (hx : x ∈ e.source) :
    f x = 1 ↔ (e x).im = 0 := by
  rw [h.vertical x hx, sub_eq_zero]

theorem Good.adapted (h : A.Good f x) (hs : A.Smooth f) (hx : f x = 1)
    {U : Set X} (hu : U ∈ 𝓝 x) :
    ∃ e : Chart X, x ∈ e.source ∧ e.source ⊆ U ∧ A.Adapted f e := by
  obtain ⟨a, ha, hxa, hd⟩ := h.resolve_left (not_ne_iff.mpr hx)
  obtain ⟨g, hg, hgv⟩ :=
    Regular.flatten (hs.chart a ha (a x) (a.map_source hxa)) hd
  obtain ⟨b, hb, rfl, _⟩ := hg.chart
  let d := a.trans b
  have had : x ∈ A.admits d := by
    refine ⟨a, ha, hxa, ⟨hxa, hb⟩, hg.congr ?_⟩
    filter_upwards [a.eventually_right_inverse' hxa] with z hz
    exact congrArg b hz
  let V := interior U ∩ A.admits d
  have hv : IsOpen V := isOpen_interior.inter (A.open_admits d)
  let e := d.restrOpen V hv
  refine ⟨e, ⟨admits_source had, mem_interior_iff_mem_nhds.mpr hu, had⟩,
    fun y hy ↦ interior_subset hy.2.1, ?_, ?_⟩
  · intro y hy
    obtain ⟨c, hc, hc'⟩ := hy.2.2
    exact ⟨c, hc, hc'.left, hy, hc'.change⟩
  · intro y hy
    change (b (a y)).im = f y - 1
    rw [hgv, comp_apply, a.left_inv hy.1.1]

end Atlas

end TopologyByExample.FixedPointIndex.Surface
