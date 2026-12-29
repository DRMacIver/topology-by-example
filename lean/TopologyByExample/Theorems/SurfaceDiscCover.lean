/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceCircleCover
public import TopologyByExample.Theorems.SurfaceAnnulus
public import TopologyByExample.Theorems.SurfaceFillChart
public import TopologyByExample.Theorems.SurfacePull
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Extending a smoothable region across a chart disc

After adjoining the chart circle, choose a regular level circle
around the points of the disc still missing from the atlas. Keep
the atlas outside the new closed disc and fill it by a single
compatible chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

open Metric

variable {X : Type*} [TopologicalSpace X] [T2Space X] {K : Set X} {e : ℂ → X}

/-- A compact set admitting a smooth atlas on a neighbourhood can be
enlarged by any closed unit disc in a plane chart. -/
theorem Smoothed.closed_disc (h : Smoothed K) (hk : IsCompact K) (he : IsOpenEmbedding e) :
    Smoothed (K ∪ e '' closedBall 0 1) := by
  obtain ⟨A, ha⟩ := h.circle hk he
  let j := he.toOpenPartialHomeomorph e
  have hj (z : ℂ) : z ∈ j.source := mem_univ _
  have hs : sphere 0 1 ⊆ (A.pull j).domain :=
    fun z hz ↦ Atlas.mem_pull (hj z) (ha (Or.inr (mem_image_of_mem e hz)))
  obtain ⟨_, φ, _, _, _, hl, hmiss⟩ := Atlas.annulus hs
  obtain ⟨d, hd, hd'⟩ := hl.fill_chart
  let T := φ '' closedBall 0 1
  let g := j.symm.trans d
  have ht : IsCompact (e '' T) :=
    ((isCompact_closedBall _ _).image φ.continuous).image he.continuous
  have hsub : e '' T ⊆ g.source := by
    rintro _ ⟨z, hz, rfl⟩
    refine ⟨j.map_source (hj z), ?_⟩
    change j.symm (j z) ∈ d.source
    rw [j.left_inv (hj z)]
    exact hd hz
  have hkeep (x : X) (hx : x ∈ A.domain) : x ∈ A.domain ∩ (e '' T)ᶜ ∪ g.source := by
    by_cases hm : x ∈ e '' T
    · exact Or.inr (hsub hm)
    exact Or.inl ⟨hx, hm⟩
  refine (Atlas.adjoin (A := A) (f := g) ht.isClosed.isOpen_compl ?_).mono ?_
  · intro x _ hx hxs
    have hn : j.symm x ∉ T := fun hy ↦ hx ⟨_, hy, j.right_inv hxs.1⟩
    have hu := Atlas.admits_push (hd' (j.symm x) hxs.2 hn)
    rwa [j.right_inv hxs.1] at hu
  rintro _ (hx | ⟨z, hz, rfl⟩)
  · exact hkeep _ (ha (Or.inl hx))
  by_cases hm : z ∈ (A.pull j).domain
  · exact hkeep _ (Atlas.of_mem_pull hm)
  exact Or.inr (hsub (mem_image_of_mem e
    (image_mono ball_subset_closedBall (hmiss ⟨hz, hm⟩))))

assert_standard_axioms Smoothed.closed_disc

end TopologyByExample.FixedPointIndex.Surface
