/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Sequences

/-!
# Countably pracompact images in Hausdorff Fréchet spaces

A point of the closure is a limit of images of points in the dense
set witnessing countable pracompactness. A cluster point of the
preimages maps to this limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountablyPracompactSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous map with dense range from a countably pracompact space
to a Hausdorff Fréchet space is onto. -/
theorem surjective_of_denseRange [T2Space Y] [FrechetUrysohnSpace Y]
    (h : CountablyPracompactSpace X) {f : X → Y} (hf : Continuous f) (hd : DenseRange f) :
    Function.Surjective f := by
  obtain ⟨D, hD, hc⟩ := h
  intro y
  obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _
    (hd.dense_image hf hD y)
  choose v hv he using hu
  obtain ⟨x, hx⟩ := hc v hv
  have hy : MapClusterPt (f x) atTop u := by
    rw [show u = f ∘ v from (funext he).symm]
    exact hx.continuousAt_comp hf.continuousAt
  exact ⟨x, eq_of_nhds_neBot (hy.clusterPt.mono ht)⟩

/-- A countably pracompact space with a Hausdorff Fréchet one-point
compactification was already compact. -/
theorem compact_of_onePoint [T2Space (OnePoint X)] [FrechetUrysohnSpace (OnePoint X)]
    (h : CountablyPracompactSpace X) : CompactSpace X := by
  by_contra hn
  have := not_compactSpace_iff.mp hn
  obtain ⟨x, hx⟩ := h.surjective_of_denseRange OnePoint.continuous_coe
    OnePoint.denseRange_coe OnePoint.infty
  exact OnePoint.coe_ne_infty x hx

end TopologyByExample.CountablyPracompactSpace
