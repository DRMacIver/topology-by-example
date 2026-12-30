/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Outside
public import TopologyByExample.Theorems.HalfLineBridges.Density
public import TopologyByExample.Theorems.FeebleCompactness
import all TopologyByExample.Theorems.EuclideanCharts
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Density of the regular points

The countably many exceptions in the open circles can be avoided
inside every nonempty open set. Thus the space is quasi-regular.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

theorem real_dense {Y : Type} [TopologicalSpace Y] (h : LocalModels.Charts Y ℝ)
    {E : Set Y} (he : E.Countable) : Dense Eᶜ := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨y, hy⟩
  obtain ⟨e, hm⟩ := h.out y
  have ho := e.isOpen_image_of_subset_source (hu.inter e.open_source) inter_subset_right
  obtain ⟨z, ⟨w, hw, rfl⟩, hw'⟩ :=
    ((he.image e).dense_compl ℝ).inter_open_nonempty _ ho ⟨e y, y, ⟨hy, hm⟩, rfl⟩
  exact ⟨w, hw.1, fun hh ↦ hw' (mem_image_of_mem _ hh)⟩

variable {X : Type} [TopologicalSpace X] [T1Space X] (T : Layout X) [Countable T.leaf]

/-- Use the ordinary points on the open circles as cut points for small intervals. -/
def ordinary : Set (Space T) := (range (embed T))ᶜ ∩ (exceptions T)ᶜ

theorem regular (h : Realizes T) {y : Space T} (hy : y ∈ ordinary T) : RegularPoint y :=
  outside T h hy.1 hy.2

omit [T1Space X] in
theorem dense_ordinary (h : Realizes T) : Dense (ordinary T) := by
  refine dense_iff_inter_open.mpr fun U ho hn ↦ ?_
  have hd := real_dense (line_charts T) (exceptions_countable T)
  obtain ⟨y, ⟨hy, hy'⟩, he⟩ := hd.inter_open_nonempty _
    (ho.inter (closed_centres T).isOpen_compl)
      ((dense_remainder T h).inter_open_nonempty U ho hn)
  exact ⟨y, hy, hy', he⟩

theorem quasi_regular (h : Realizes T) : QuasiRegularSpace (Space T) := by
  intro U ho hn
  obtain ⟨y, hy, hy'⟩ := (dense_ordinary T h).inter_open_nonempty U ho hn
  obtain ⟨V, hv, hc, hs⟩ := regular T h hy' U (ho.mem_nhds hy)
  exact ⟨_, isOpen_interior, ⟨y, mem_interior_iff_mem_nhds.mpr hv⟩,
    (closure_minimal interior_subset hc).trans hs⟩

end Bands

end TopologyByExample.HalfLineBridges
