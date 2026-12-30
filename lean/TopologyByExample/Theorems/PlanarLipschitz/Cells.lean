/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Covers
import Mathlib.Tactic.Linarith

/-!
# Preservation of intersections for connected plane neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- Each point has a small connected open neighbourhood in the plane.
If the images of overlapping neighbourhood centres again have overlapping
neighbourhoods, arbitrarily fine such families force a fixed point. -/
theorem fixed_of_connected_neighbourhoods (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : ContinuousOn f K) (hm : MapsTo f K K)
    (h : ∀ R > 0, ∃ V : ℂ → Set ℂ,
      (∀ x ∈ K, x ∈ V x ∧ IsOpen (V x) ∧ IsPreconnected (V x) ∧ V x ⊆ ball x R) ∧
      ∀ x ∈ K, ∀ y ∈ K, (V x ∩ V y).Nonempty → (V (f x) ∩ V (f y)).Nonempty) :
    ∃ x ∈ K, f x = x := by
  by_contra! hn
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  obtain ⟨V, hv, hov⟩ := h D.R D.radius_pos
  let U := ⋃ x ∈ K, V x
  have hs (x : ℂ) (hx : x ∈ K) : V x ⊆ U := fun _ h ↦ mem_iUnion₂.mpr ⟨_, hx, h⟩
  have hu : IsOpen U := isOpen_iUnion fun x ↦ isOpen_iUnion fun hx ↦ (hv x hx).2.1
  have hi : K ⊆ U := fun x hx ↦ hs x hx (hv _ hx).1
  obtain ⟨x, hx, y, hy, hxy, hx', _⟩ := D.cover_obstruction hu hi
    (V := V) (fun _ h ↦ (hv _ h).2.1) (fun _ h ↦ (hv _ h).2.2.2) (by
      intro z hz
      obtain ⟨u, hu, hz'⟩ := mem_iUnion₂.mp hz
      exact ⟨u, hu, hz'⟩)
  obtain ⟨z, hz, hz'⟩ := hov _ hx _ hy hxy
  obtain ⟨hp, _, hp', hp''⟩ := hv _ (hm hx)
  obtain ⟨hq, _, hq', hq''⟩ := hv _ (hm hy)
  refine hx' (joined_open (hu.inter isOpen_ball) ?_ (hp'.union _ hz hz' hq')
    (Or.inl hp) (Or.inr hq))
  rintro w (hw | hw)
  · exact ⟨hs _ (hm hx) hw, mem_ball.mpr (by
      linarith [mem_ball.mp (hp'' hw), D.radius_small, D.pos])⟩
  refine ⟨hs _ (hm hy) hw, mem_ball.mpr ?_⟩
  linarith [mem_ball.mp (hq'' hw), mem_ball.mp (hp'' hz), mem_ball.mp (hq'' hz'),
    D.radius_small, D.pos, dist_triangle4 w (f y) z (f x), dist_comm z (f y)]

end TopologyByExample.PlanarLipschitz
