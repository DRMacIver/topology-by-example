/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointLineTranslation
public import TopologyByExample.Theorems.FixedPointNearbyChart
public import TopologyByExample.Theorems.FixedPointSupportedSpace
import TopologyByExample.Theorems.FixedPointArcCoordinates
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Moving a compactum on chart lines off a planar set

Only the intersection needs to be in the open set where the motion
is allowed. Restrict to a compact neighbourhood of that intersection,
approximate in the coordinates of the plane and translate the resulting
finite family of lines off the plane.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P X : Type} [MetricSpace P] [CompactSpace P] [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

private theorem move_inside_plane_chart (hm : 4 ≤ m) {b : P → X} (hb : OnChartLines m b)
    {e : V → X} (he : IsOpenEmbedding e) (hbe : range b ⊆ range e)
    {v w : V} {L : Set V} (hl : IsCompact L) (hp : ∀ y ∈ L, y ∈ Submodule.span ℝ ({v, w} : Set V))
    {O : Set X} (ho : IsOpen O) (hs : range b ⊆ O) {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ x, H.map 1 (b x) ∉ e '' L := by
  have : NeZero m := ⟨by omega⟩
  obtain ⟨δ, hδ, hmove⟩ := hb.approximate_nearby hm ho hs hε
  choose a ha using fun x ↦ hbe (mem_range_self x)
  have hba : e ∘ a = b := funext ha
  have hc : Continuous a := he.isEmbedding.continuous_iff.mpr
    (hba.symm ▸ hb.embedding.continuous)
  obtain ⟨r, hr, hr'⟩ := arc_image_control he.continuous hc hδ
  obtain ⟨p, hp', hG, hn⟩ := hb.approximate hc (half_pos hr)
  obtain ⟨d, hd, h⟩ := hG.translate_off_plane hm v w (half_pos hr)
  let q (x) := e (p x + d)
  have hq : Continuous q := he.continuous.comp (hp'.add continuous_const)
  have hnear (x) : dist (q x) (b x) < δ := by
    rw [← ha]
    have hd' : dist (p x + d) (p x) < r / 2 := by
      rw [dist_eq_norm, add_sub_cancel_left]
      exact hd
    exact hr' x _ ((dist_triangle _ _ _).trans_lt ((add_lt_add hd' (hn x)).trans_eq (add_halves r)))
  have hsub : range q ⊆ (e '' L)ᶜ := by
    rintro _ ⟨x, rfl⟩ ⟨y, hy, heq⟩
    exact h _ (mem_range_self x) ((he.injective heq) ▸ hp y hy)
  obtain ⟨τ, hτ, hτ'⟩ := (isCompact_range hq).exists_cthickening_subset_open
    (hl.image he.continuous).isClosed.isOpen_compl hsub
  obtain ⟨H, hH, hO, hm⟩ := hmove _ hq hnear τ hτ
  exact ⟨H, hO, hH, fun x ↦ hτ' (mem_cthickening_of_dist_le _ _ _ _
    (mem_range_self x) (hm x).le)⟩

/-- In dimension at least four an arbitrarily small isotopy moves
a compactum on chart lines off a compact set lying in a plane in
another chart, fixing the complement of any open neighbourhood
of the intersection. -/
theorem OnChartLines.move_off_plane (hm : 4 ≤ m) {b : P → X} (hb : OnChartLines m b)
    {e : V → X} (he : IsOpenEmbedding e)
    {v w : V} {L : Set V} (hl : IsCompact L)
    (hp : ∀ y ∈ L, y ∈ Submodule.span ℝ ({v, w} : Set V))
    {O : Set X} (ho : IsOpen O) (hs : range b ∩ (e '' L) ⊆ O) {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ x, H.map 1 (b x) ∉ e '' L := by
  have hc := hb.embedding.continuous
  have hL := (hl.image he.continuous).isClosed
  have hsub : b ⁻¹' (e '' L) ⊆ b ⁻¹' (range e ∩ O) :=
    fun x hx ↦ ⟨image_subset_range _ _ hx, hs ⟨mem_range_self x, hx⟩⟩
  obtain ⟨A, ha, hA, hcl⟩ := normal_exists_closure_subset (hL.preimage hc)
    ((he.isOpen_range.inter ho).preimage hc) hsub
  have hout : b '' Aᶜ ⊆ (e '' L)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩ h
    exact hx (hA h)
  obtain ⟨δ, hδ, hnear⟩ := (ha.isClosed_compl.isCompact.image hc).exists_cthickening_subset_open
    hL.isOpen_compl hout
  let := isCompact_iff_compactSpace.mp (show IsCompact (closure A) from isClosed_closure.isCompact)
  have hK : IsClosed (closure A) := isClosed_closure
  have hb' := hb.restrict hK.isClosedEmbedding_subtypeVal
  obtain ⟨H, ht, hsmall, hmiss⟩ := move_inside_plane_chart hm hb' he
    (range_subset_iff.mpr fun x ↦ (hcl x.property).1) hl hp ho
    (range_subset_iff.mpr fun x ↦ (hcl x.property).2) (lt_min hε hδ)
  refine ⟨H, ht, fun t x ↦ (lt_min_iff.mp (hsmall t x)).1, fun x ↦ ?_⟩
  by_cases hx : x ∈ A
  · exact hmiss ⟨x, subset_closure hx⟩
  exact hnear (mem_cthickening_of_dist_le _ _ _ _ (mem_image_of_mem b hx)
    (lt_min_iff.mp (hsmall 1 (b x))).2.le)

end TopologyByExample.FixedPointIndex
