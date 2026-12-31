/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Scale
public import TopologyByExample.Theorems.PlanarLipschitz.Stability
public import TopologyByExample.Theorems.PlanarLipschitz.Detour
import Mathlib.Tactic.Linarith

/-!
# Expansion at every sufficiently small scale

Strict closeness at a given distance can be tested against a slightly
smaller thickening. This gives a fixed point criterion that includes
nonexpansive maps and requires no contraction factor.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ}

/-- A fixed-point-free continuous self-map must expand some pair across
every sufficiently small prescribed distance. -/
theorem expansion (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hf : ContinuousOn f K) (hm : MapsTo f K K) (hn : ∀ x ∈ K, f x ≠ x) :
    ∃ R > 0, ∀ d > 0, d ≤ R →
      ∃ x ∈ K, ∃ y ∈ K, dist x y < d ∧ d ≤ dist (f x) (f y) := by
  obtain ⟨C⟩ := carrier hk hc ho
  obtain ⟨D⟩ := displacement C hf hm hn
  refine ⟨2 * D.R, by linarith [D.radius_pos], ?_⟩
  intro d hd hd'
  obtain ⟨r, hr, hp, hpath⟩ := stable_thickening (t := d / 2) hk hc.nonempty
    (by linarith) (a := D.a) (by linarith [D.radius_small])
  have hR : d / 2 ≤ D.R := by linarith
  obtain ⟨B⟩ := D.at_scale hp (hr.le.trans hR)
  obtain ⟨z, hz, x, hx, y, hy, hx', hy', hg⟩ := D.at_radius B le_rfl hp hr hR
  refine ⟨x, hx, y, hy, by linarith [dist_triangle_left x y z], ?_⟩
  by_contra! h
  have hw : thickening r K ⊆ thickening 1 K :=
    thickening_mono (by linarith [D.radius_small, D.radius_unit, D.pos]) _
  have hj := hpath _ (hm hx) _ (hm hy) (by linarith)
  refine hg.not_gt (B.negative_of_joined (hm hx) (hm hy) D.preconnected D.sub
    (D.remote hw) hz ?_ ?_ hj)
  · linarith [D.distant hx (hx'.trans_le hR), D.pos]
  · rw [dist_comm]
    linarith [D.far (hm hx), D.large, D.scale_lt]

/-- Preserving strict closeness at arbitrarily small scales is enough
for a fixed point. Continuity follows from the scale condition. -/
theorem fixed_of_scales (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hm : MapsTo f K K) (h : ∀ R > 0, ∃ d > 0, d ≤ R ∧
      ∀ x ∈ K, ∀ y ∈ K, dist x y < d → dist (f x) (f y) < d) :
    ∃ x ∈ K, f x = x := by
  have hf : ContinuousOn f K := by
    intro x hx
    refine Metric.continuousWithinAt_iff.mpr fun ε hε ↦ ?_
    obtain ⟨d, hd, hd', hclose⟩ := h ε hε
    exact ⟨d, hd, fun _ hy hxy ↦ (hclose _ hy _ hx hxy).trans_le hd'⟩
  by_contra! hn
  obtain ⟨R, hr, he⟩ := expansion hk hc ho hf hm hn
  obtain ⟨d, hd, hd', hclose⟩ := h R hr
  obtain ⟨x, hx, y, hy, hxy, hlarge⟩ := he _ hd hd'
  exact hlarge.not_gt (hclose _ hx _ hy hxy)

/-- In particular a map that is nonexpansive on all sufficiently close
pairs has a fixed point. -/
theorem fixed_nonexpansive (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ)
    (hm : MapsTo f K K) {ε : ℝ} (he : 0 < ε)
    (h : ∀ x ∈ K, ∀ y ∈ K, dist x y < ε → dist (f x) (f y) ≤ dist x y) :
    ∃ x ∈ K, f x = x := by
  refine fixed_of_scales hk hc ho hm fun R hR ↦
    ⟨min R ε, lt_min hR he, min_le_left _ _, ?_⟩
  intro x hx y hy hd
  exact lt_of_le_of_lt (h _ hx _ hy ((lt_min_iff.mp hd).2)) hd

end TopologyByExample.PlanarLipschitz
