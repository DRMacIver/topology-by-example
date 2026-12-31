/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Scale
import Mathlib.Tactic.Linarith

/-!
# A continuous test for each change of scale

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K : Set ℂ} {f : ℂ → ℂ} {δ a r b : ℝ}

/-- A sign test associated with consecutive scales. Its positive part
on the smaller exterior meets every circle in a fixed interval of radii.
On subsequent exteriors the sign is negative. -/
structure Barrier (C : Carrier K) (δ a r b : ℝ) (p : ℂ) (g : ℂ → ℝ) : Prop where
  /-- The centre belongs to the continuum. -/
  centre : p ∈ K
  /-- The test extends continuously to the plane. -/
  cont : Continuous g
  /-- A change of sign is impossible away from both the continuum and
  the test centre. -/
  nonzero : ∀ z, δ ≤ infDist z K → min a b ≤ dist z p → g z ≠ 0
  /-- Larger exteriors give the opposite sign. -/
  negative : ∀ s, b ≤ s → s ≤ 1 → ∀ z ∈ C.exterior (thickening s K), g z < 0
  /-- Circles meet the small exterior on the positive side. -/
  radial : ∀ ρ ∈ Icc (2 * a) (3 * a), ∃ z ∈ sphere p ρ,
    z ∈ C.exterior (thickening r K) ∧ 0 < g z
  /-- These circles also meet the continuum. -/
  contact : ∀ ρ ∈ Icc (2 * a) (3 * a), ∃ z ∈ sphere p ρ, z ∈ K

private theorem radial_test {E : Set ℂ} {p z o : ℂ} {ρ : ℝ} {g : ℂ → ℝ}
    (hc : IsPreconnected E) (ho : o ∈ E) (hz : z ∈ E) (hg : Continuous g)
    (h₀ : g o < 0) (h₁ : 0 < g z) (hd : ρ ≤ dist z p)
    (hn : ∀ w ∈ E, ρ ≤ dist w p → g w ≠ 0) :
    ∃ w ∈ sphere p ρ, w ∈ E ∧ 0 < g w := by
  let u (w : ℂ) := min (g w) (dist w p - ρ)
  have hu : Continuous u :=
    hg.min ((continuous_id.dist continuous_const).sub continuous_const)
  have hou : u o ≤ 0 := (min_le_left _ _).trans h₀.le
  have hzu : 0 ≤ u z := le_min h₁.le (sub_nonneg.mpr hd)
  obtain ⟨w, hw, he⟩ := hc.intermediate_value ho hz hu.continuousOn
    (show (0 : ℝ) ∈ Icc (u o) (u z) from ⟨hou, hzu⟩)
  have hh := le_min_iff.mp (show 0 ≤ min (g w) (dist w p - ρ) from he.ge)
  have hp := lt_of_le_of_ne hh.1 (hn w hw (sub_nonneg.mp hh.2)).symm
  refine ⟨w, mem_sphere.mpr ?_, hw, hp⟩
  apply le_antisymm _ (sub_nonneg.mp hh.2)
  by_contra! h
  exact (lt_min hp (sub_pos.mpr h)).ne he.symm

namespace Displacement

variable (D : Displacement K f)

/-- At an exterior radius r the covering balls may be taken with
any slightly larger radius t. The same image pair supplies a test
for every upper bound on its separation. -/
theorem barrier_pair (B : Bearings D.toCarrier (thickening δ K)) {t : ℝ}
    (hδ : δ ≤ r) (hr : 0 < r) (ht : r < t) (hR : t ≤ D.R) :
    ∃ x ∈ K, ∃ y ∈ K, dist x y < 2 * t ∧
      ∀ b, r ≤ b → dist (f x) (f y) ≤ b →
        Barrier D.toCarrier δ D.a r b (f x) (B.gap (f x) (f y)) := by
  obtain ⟨z, hz, x, hx, y, hy, hx', hy', hg⟩ := D.at_radius B hδ hr ht hR
  have hd : dist x y < 2 * t := by linarith [dist_triangle_left x y z]
  refine ⟨x, hx, y, hy, hd, ?_⟩
  intro b hb h
  have hd' := (D.osc x hx y hy (by linarith)).1
  have ha : dist (f x) (f y) ≤ min D.a b := le_min hd'.le h
  have hn (w : ℂ) (hw : δ ≤ infDist w K) (hp : min D.a b ≤ dist w (f x)) :
      B.gap (f x) (f y) w ≠ 0 :=
    B.gap_ne (D.maps hx) (D.maps hy)
      (fun hm ↦ hw.not_gt ((mem_thickening_iff_infDist_lt D.conn.nonempty).mp hm))
      (ha.trans hp)
  have he (w : ℂ) (hw : w ∈ D.exterior (thickening r K)) : δ ≤ infDist w K :=
    hδ.trans (le_of_not_gt fun hm ↦ D.sub hw
      ((mem_thickening_iff_infDist_lt D.conn.nonempty).mpr hm))
  have hfar : 3 * D.a < dist z (f x) := by
    linarith [D.sep x hx, D.radius_small, D.pos, dist_triangle_left x (f x) z]
  have hp : 0 < B.gap (f x) (f y) z :=
    lt_of_le_of_ne hg (hn _ (he _ hz) (by linarith [min_le_left D.a b, D.pos])).symm
  have hcont := B.continuous_gap (D.maps hx) (D.maps hy)
  refine ⟨D.maps hx, hcont, hn, ?_, ?_, ?_⟩
  · intro s hs hs' w hw
    have hs₁ := hδ.trans (hb.trans hs)
    refine B.negative (D.maps hx) (D.maps hy) D.preconnected
      (D.sub.trans (compl_subset_compl.mpr (thickening_mono hs₁ K)))
      (D.remote (thickening_mono hs' K)) hw ?_
    intro u hu
    exact h.trans (hs.trans (le_of_not_gt fun hd' ↦
      D.sub hu (mem_thickening_iff.mpr ⟨_, D.maps hx, hd'⟩)))
  · intro ρ hρ
    have hw := thickening_mono (show r ≤ 1 by
      linarith [D.radius_small, D.pos, D.radius_unit]) K
    refine radial_test D.preconnected (D.remote hw) hz hcont
      (B.remote_gap (D.maps hx) (D.maps hy)) hp (hρ.2.trans hfar.le) ?_
    intro w hwe hwd
    exact hn _ (he _ hwe) (by linarith [hρ.1, min_le_left D.a b, D.pos])
  · intro ρ hρ
    have hd₀ : dist (f x) (f x) ≤ ρ := by rw [dist_self]; linarith [hρ.1, D.pos]
    have hd₁ : ρ ≤ dist x (f x) := by linarith [D.sep x hx, hρ.2, D.pos]
    obtain ⟨w, hw, heq⟩ := D.conn.isPreconnected.intermediate_value (D.maps hx) hx
      (show ContinuousOn (fun u ↦ dist u (f x)) K from
        (continuous_id.dist continuous_const).continuousOn) (show
          ρ ∈ Icc (dist (f x) (f x)) (dist x (f x)) from ⟨hd₀, hd₁⟩)
    exact ⟨w, mem_sphere.mpr heq, hw⟩

/-- A failed fixed point and control of the image distances at one scale
supply a barrier. All scales can use the same underlying lifts. -/
theorem barrier (B : Bearings D.toCarrier (thickening δ K))
    (hδ : δ ≤ r) (hr : 0 < r) (hR : 2 * r ≤ D.R) (hb : r ≤ b)
    (h : ∀ x ∈ K, ∀ y ∈ K, dist x y < 4 * r → dist (f x) (f y) ≤ b) :
    ∃ p g, Barrier D.toCarrier δ D.a r b p g := by
  obtain ⟨x, hx, y, hy, hd, hb'⟩ := D.barrier_pair B hδ hr (by linarith) hR
  exact ⟨_, _, hb' b hb (h x hx y hy (by linarith))⟩

end Displacement

end TopologyByExample.PlanarLipschitz
