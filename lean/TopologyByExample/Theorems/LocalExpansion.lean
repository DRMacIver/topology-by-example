/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShortDistanceExpansion
import Mathlib.Topology.UniformSpace.Compact
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Local expansion on compact sets

Local strict increase of distances gives a common scale of
expansion on any compact subset. This is a version of the
Lebesgue number lemma.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric Filter Topology

namespace TopologyByExample

variable {Y : Type*} [PseudoMetricSpace Y] {G : Y → Y} {K : Set Y}

/-- A compact set on which every point has a relative neighbourhood
of strict expansion admits a positive scale of expansion. -/
theorem exists_expandsShortDistances_of_local (hk : IsCompact K)
    (h : ∀ z ∈ K, ∃ U ∈ 𝓝[K] z, ∀ x ∈ U, ∀ y ∈ U,
      0 < dist x y → dist x y < dist (G x) (G y)) :
    ∃ r > 0, ExpandsShortDistances G K r := by
  choose U hU hu using h
  obtain ⟨r, hr, hm⟩ := Metric.uniformity_basis_dist.lebesgue_number_lemma_nhdsWithin' hk hU
  refine ⟨r / 2, half_pos hr, fun x hx y hy hxy ↦ ?_⟩
  obtain ⟨z, hz⟩ := hm x hx
  refine hu z z.property x (hz ⟨?_, hx⟩) y (hz ⟨?_, hy⟩) hxy.1
  · exact (dist_self x).trans_lt hr
  · change dist y x < r
    rw [dist_comm]
    exact hxy.2.trans_lt (half_lt_self hr)

/-- For a continuous distance multiplier, it suffices to check local
expansion separately at the points where the multiplier equals one.
The values on the diagonal are specified by the multiplier, since
there the distance identity alone supplies no information. -/
theorem exists_expandsShortDistances_of_factor (hk : IsCompact K)
    {q : Y × Y → ℝ} (hq : Continuous q)
    (he : ∀ x y, dist (G x) (G y) = dist x y * q (x, y))
    (hn : ∀ z ∈ K, 1 ≤ q (z, z))
    (h : ∀ z ∈ K, q (z, z) = 1 → ∃ U ∈ 𝓝[K] z, ∀ x ∈ U, ∀ y ∈ U,
      x ≠ y → 1 < q (x, y)) :
    ∃ r > 0, ExpandsShortDistances G K r := by
  apply exists_expandsShortDistances_of_local hk
  intro z hz
  have hs : ∃ U ∈ 𝓝[K] z, ∀ x ∈ U, ∀ y ∈ U, x ≠ y → 1 < q (x, y) := by
    rcases (hn z hz).eq_or_lt with heq | hl
    · exact h z hz heq.symm
    obtain ⟨U, hu, V, hv, huv⟩ :=
      mem_nhds_prod_iff.mp ((isOpen_lt continuous_const hq).mem_nhds hl)
    exact ⟨U ∩ V, mem_nhdsWithin_of_mem_nhds (inter_mem hu hv),
      fun x hx y hy _ ↦ huv (show (x, y) ∈ U ×ˢ V from ⟨hx.1, hy.2⟩)⟩
  obtain ⟨U, hu, hU⟩ := hs
  refine ⟨U, hu, fun x hx y hy hxy ↦ ?_⟩
  rw [he]
  exact lt_mul_of_one_lt_right hxy (hU x hx y hy (by rintro rfl; simp at hxy))

end TopologyByExample
