/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceAtlas
public import Mathlib.Topology.OpenPartialHomeomorph.Composition

/-!
# Transporting a surface atlas into a chart

Transport the atlas along a partial homeomorphism. Compatibility
with this transported atlas gives compatibility with the original
one after changing back to the original coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Atlas

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The atlas on the source of a partial homeomorphism obtained by
using the given charts on its target. -/
def pull (A : Atlas X) (j : OpenPartialHomeomorph Y X) : Atlas Y where
  charts := (fun e ↦ j.trans e) '' A.charts
  fits := by
    rintro _ ⟨e, he, rfl⟩ _ ⟨f, hf, rfl⟩ y hy hy'
    have h := A.fits e he f hf (j y) hy.2 hy'.2
    refine ⟨hy, hy', h.change.congr ?_⟩
    filter_upwards [(e.tendsto_symm h.left).eventually (j.eventually_right_inverse' hy.1)]
      with z hz
    exact congrArg f hz

variable {A : Atlas X} {j : OpenPartialHomeomorph Y X} {y : Y} {d : Chart Y}

theorem mem_pull (hy : y ∈ j.source) (h : j y ∈ A.domain) : y ∈ (A.pull j).domain := by
  obtain ⟨e, he, h⟩ := h
  exact ⟨j.trans e, ⟨_, he, rfl⟩, hy, h⟩

theorem of_mem_pull (h : y ∈ (A.pull j).domain) : j y ∈ A.domain := by
  obtain ⟨_, ⟨e, he, rfl⟩, hy⟩ := h
  exact ⟨e, he, hy.2⟩

theorem admits_push (h : y ∈ (A.pull j).admits d) : j y ∈ A.admits (j.symm.trans d) := by
  obtain ⟨_, ⟨e, he, rfl⟩, h⟩ := h
  have hy := h.left.1
  exact ⟨e, he, h.left.2, ⟨j.map_source hy,
    show j.symm (j y) ∈ d.source by rw [j.left_inv hy]; exact h.right⟩, h.change⟩

end Atlas

end TopologyByExample.FixedPointIndex.Surface
