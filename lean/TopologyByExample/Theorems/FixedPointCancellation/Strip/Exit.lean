/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Door
public import TopologyByExample.Theorems.FixedPointPatchMatch

/-!
# Local convexity in the matching chart

At the frontier of the stationary parameter set the graph sits on one
of the two flat box faces. Pull the convex neighbourhood there back to
the power of the real line used for ambient matching.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

variable {r d : ℝ}

/-- Stationary parameters in the unit interval. -/
def stationary (r : ℝ) : Set I := {s | (s : ℝ) ∉ Ioo r (1 - r)}

theorem frontier_stationary {s : I} (hs : s ∈ frontier (stationary r)) :
    (s : ℝ) = r ∨ (s : ℝ) = 1 - r := by
  have hc : IsClosed (stationary r) :=
    (isOpen_Ioo.preimage continuous_subtypeVal).isClosed_compl
  rw [frontier, hc.closure_eq] at hs
  rcases le_or_gt s.val r with hl | hl
  · refine .inl (hl.eq_or_lt.resolve_right fun h' ↦ hs.2 ?_)
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [(continuous_subtypeVal.tendsto s).eventually (gt_mem_nhds h')] with t ht
    exact fun h ↦ (not_lt.mpr (le_of_lt ht)) h.1
  have hr : 1 - r ≤ s.val := le_of_not_gt fun h' ↦ hs.1 ⟨hl, h'⟩
  refine .inr (hr.eq_or_lt.resolve_right (fun h' ↦ hs.2 ?_)).symm
  apply mem_interior_iff_mem_nhds.mpr
  filter_upwards [(continuous_subtypeVal.tendsto s).eventually (lt_mem_nhds h')] with t ht
  exact fun h ↦ (not_lt.mpr (le_of_lt ht)) h.2

local notation "V" => Fin (2 + n) → ℝ

theorem Room.convex (a : Room f e F r d) (h : Ready f e F)
    (s : I) (hs : s ∈ frontier (stationary r)) :
    ∃ T : Set V, IsOpen T ∧ upper e tent s ∈ (e ∘ splitAxes n) '' T ∧
      Convex ℝ (T ∩ (e ∘ splitAxes n) ⁻¹' (e '' boxPatch F r)) := by
  obtain ⟨T, ht, hp, hc⟩ := convex_departure h.finite (a.exit h (frontier_stationary hs))
  let L := splitAxes n
  refine ⟨L ⁻¹' T, ht.preimage L.continuous, ?_, ?_⟩
  · rw [image_comp, image_preimage_eq _ L.surjective]
    exact mem_image_of_mem e hp
  rw [preimage_comp, h.chart.injective.preimage_image, ← preimage_inter]
  exact hc.linear_preimage L.toLinearEquiv.toLinearMap

theorem Room.match_limit [CompactSpace X] (hn : 2 ≤ n)
    (hX : ∀ x : X, ∃ j : V → X, IsOpenEmbedding j ∧ j 0 = x)
    (a : Room f e F r d) (h : Ready f e F)
    (hl : AmbientLimit (e '' boxPatch F r) (f ∘ bottom e) (upper e tent)) :
    ∃ H ∈ Isotopy.supportedIn (e '' boxPatch F r),
      ∀ s, H.map 1 (f (bottom e s)) = upper e tent s := by
  have he := h.chart.comp (splitAxes n).toHomeomorph.isOpenEmbedding
  have hb := (bottom_lines h.chart).move f
  have hc := upper_lines h.chart tent_continuous
  refine OnChartLines.match_in_patch (by omega : 4 ≤ 2 + n) hX
    (h.chart.isOpenMap _ (boxPatch_open h.finite r)) he hb hc ?_
    (S := stationary r) a.coincide ?_ ?_ (a.convex h) hl
  · change range _ ⊆ range (e ∘ splitAxes n)
    rw [range_comp, (splitAxes n).surjective.range_eq, image_univ]
    exact range_subset_iff.mpr fun _ ↦ mem_range_self _
  · exact fun s ↦ (a.inside h s.property).trans not_not.symm
  exact fun s ↦ (h.top_allowed a.pos s.property).trans not_not.symm

end TopologyByExample.FixedPointIndex.Cancellation
