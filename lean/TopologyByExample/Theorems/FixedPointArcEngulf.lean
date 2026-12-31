/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointArcTracks
public import TopologyByExample.Theorems.FixedPointAmbientApprox
import Mathlib.Topology.MetricSpace.Thickening
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Placing a second arc in a chart while fixing the first

Once a homotopy keeps the initial contacts in the chart throughout,
relative avoidance and ambient approximation give an isotopy fixing
the first arc pointwise and carrying the second into the same chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Move an arc into another arc's chart while fixing the latter
pointwise. A homotopy into the chart must keep every initial contact
in the chart throughout. -/
theorem engulf_arc (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    {v : V} {i : Fin m} (hv : v i = 0) (hn : ‖v‖ < 1)
    {e : V → X} (he : IsOpenEmbedding e) {b : I → X} (hb : OnChartLines m b)
    {R : I × I → X} (hR : Continuous R) (h₀ : ∀ x, R (0, x) = b x)
    (h₁ : ∀ x, R (1, x) ∈ range e)
    (htrack : ∀ x, b x ∈ range (chartArc e v) → ∀ t, R (t, x) ∈ range e) :
    ∃ H : Isotopy X, (∀ t x, H.map t (chartArc e v x) = chartArc e v x) ∧
      ∀ x, H.map 1 (b x) ∈ range e := by
  have ht (x) (hx : R (0, x) ∈ range (chartArc e v)) : ∀ t, R (t, x) ∈ range e :=
    htrack x ((h₀ x) ▸ hx)
  obtain ⟨J, K, hk, hs, hJ, hj₀, hj₁, hj⟩ := move_tracks_off_arc hm hv hn he hR h₁ ht
  have ho := (isCompact_range (chartArc.continuous he v)).isClosed.isOpen_compl
  have hlim := hb.approximate_homotopy hm hc ho hk hs J hJ
    (fun x ↦ (hj₀ x).trans (h₀ x)) (fun x ↦ (hj x).imp_left fun h t ↦ (h t).trans (h₀ x))
  have h₁' : Continuous (J 1) := hJ.comp (continuous_const.prodMk continuous_id)
  obtain ⟨δ, hδ, hd⟩ := (isCompact_range h₁').exists_cthickening_subset_open
    he.isOpen_range (range_subset_iff.mpr hj₁)
  obtain ⟨H, hH, hnear⟩ := hlim _ hδ
  exact ⟨H, fun t x ↦ hH t _ (fun hn ↦ hn (mem_range_self x)),
    fun x ↦ hd (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self x) (hnear x).le)⟩

assert_standard_axioms engulf_arc

end TopologyByExample.FixedPointIndex
