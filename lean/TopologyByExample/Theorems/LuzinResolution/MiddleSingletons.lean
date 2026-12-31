/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.MiddleConnected
public import TopologyByExample.Theorems.LuzinResolution.MiddleLocus
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Linarith

/-!
# Singleton components in a midpoint section

Within the locus with no second countable neighbourhood, the points
with singleton component correspond to ordinary positions. Intervals
in the projection still have connected midpoint lifts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Midpoint

open Components

variable {E U J : Set ℝ}

/-- Axis membership in the locus for a midpoint. -/
theorem axis_locus (h : Thin E) (hu : Placed E U) (p : Section E) :
    p ∈ Components.locus (Section E) ↔ t p.val ∈ closure U ∧ v p.val = 0 := by
  rw [Midpoint.locus h (meets hu.bounded), locus_eq h hu, mem_axis]

/-- Every interval in the projected locus through a singleton
component is itself a singleton. -/
theorem isolated_position (h : Thin E) (hu : Placed E U)
    {p : Section E} (hp : p ∈ singletons (Section E))
    (hj : IsPreconnected J) (hs : J ⊆ closure U) (ht : t p.val ∈ J) :
    J.Subsingleton := by
  let i : Section E → Space E := Subtype.val
  let Q := i ⁻¹' line E J
  have hi : i '' Q = line E J := image_preimage_eq_of_subset (by
    rw [show range i = core E from Subtype.range_val]
    exact inter_subset_left)
  have hq : Q ⊆ Components.locus (Section E) := fun q hq ↦
    (axis_locus h hu q).mpr ⟨hs (position hq), level hq⟩
  have hc : IsPreconnected Q := by
    rw [← (show IsInducing i from IsInducing.subtypeVal).isPreconnected_image, hi]
    exact connected h hj (hs.trans hu.bound)
  have hmem : p ∈ Q := ⟨p.property, mem_axis.mpr
    ⟨ht, ((axis_locus h hu p).mp hp.1).2⟩⟩
  have hsub := ((hp.2 Q hq hc hmem).image i).image t
  rwa [hi, positions E (hs.trans hu.bound)] at hsub

/-- A singleton component cannot lie at a site, since every
site is an interior point of the projected locus. -/
theorem not_site (h : Thin E) (hu : Placed E U)
    {p : Section E} (hp : p ∈ singletons (Section E)) : t p.val ∉ E := by
  intro he
  obtain ⟨ε, hε, hs⟩ := Metric.mem_nhds_iff.mp (hu.isOpen.mem_nhds (hu.sub he))
  have hm := isolated_position h hu hp (convex_ball _ _).isPreconnected
    (hs.trans subset_closure) (Metric.mem_ball_self hε)
  have hx : t p.val + ε / 2 ∈ Metric.ball (t p.val) ε := by
    rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (half_pos hε)]
    exact half_lt_self hε
  exact (lt_add_of_pos_right _ (half_pos hε)).ne (hm (Metric.mem_ball_self hε) hx)

/-- A point detected in the midpoint section is detected also
in the full resolution. -/
theorem into_full (h : Thin E) (hu : Placed E U)
    {p : Section E} (hp : p ∈ singletons (Section E)) :
    p.val ∈ singletons (Space E) := by
  refine ⟨(Midpoint.locus h (meets hu.bounded) p).mp hp.1, ?_⟩
  intro Q hs hc hmem
  rw [locus_eq h hu] at hs
  have hi := isolated_position h hu hp (hc.image _ continuous_t.continuousOn)
    (image_subset_iff.mpr fun _ hq ↦ (mem_axis.mp (hs hq)).1) (mem_image_of_mem _ hmem)
  have he : Disjoint (t '' Q) E := disjoint_left.mpr fun _ hx he ↦
    not_site h hu hp ((hi hx (mem_image_of_mem _ hmem)) ▸ he)
  have hs' : Q ⊆ LuzinResolution.axis E (t '' Q) :=
    fun _ hq ↦ mem_axis.mpr ⟨mem_image_of_mem _ hq, (mem_axis.mp (hs hq)).2⟩
  exact fun _ ha _ hb ↦ separates he (hs' ha) (hs' hb)
    (hi (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

end Midpoint

end TopologyByExample.LuzinResolution
