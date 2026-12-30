/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Suslinian
public import Mathlib.Topology.Connected.HausdorffMeasure

/-!
# A countable cover by sets of finite length

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open MeasureTheory
open scoped Function ENNReal

variable {K : Set ℂ}

/-- A countable cover by sets of finite Hausdorff length rules out
uncountably many disjoint nondegenerate subcontinua. No connectedness
or closedness of the covering sets is required. -/
theorem suslinian_of_countable_length_cover (T : ℕ → Set ℂ)
    (hs : K ⊆ ⋃ n, T n) (ht : ∀ n, μH[1] (T n) ≠ ∞) : Suslinian K := by
  intro ι A ha hb
  let μ := (μH[1] : Measure ℂ)
  let ν n := μ.restrict (T n)
  have hm (i) : MeasurableSet (A i) := (hb i).2.1.isClosed.measurableSet
  have hc (n) : {i | 0 < ν n (A i)}.Countable := by
    apply Measure.countable_meas_pos_of_disjoint_of_meas_iUnion_ne_top (ν n) hm ha
    exact measure_ne_top_of_subset (subset_univ _) (by
      unfold ν
      rw [Measure.restrict_apply_univ]
      exact ht n)
  suffices h : (univ : Set ι) ⊆ ⋃ n, {i | 0 < ν n (A i)} from
    countable_univ_iff.mp ((countable_iUnion hc).mono h)
  intro i _
  obtain ⟨hK, _, hC, x, hx, y, hy, he⟩ := hb i
  have hp : 0 < μ (A i) := (edist_pos.mpr he).trans_le
    (hC.isPreconnected.edist_le_hausdorffMeasure hx hy)
  by_contra hn
  have hz (n) : μ (A i ∩ T n) = 0 := by
    rw [← Measure.restrict_apply (hm i)]
    exact nonpos_iff_eq_zero.mp (not_lt.mp fun h ↦ hn (mem_iUnion.mpr ⟨n, h⟩))
  have hsub : A i ⊆ ⋃ n, A i ∩ T n := by
    intro z hz
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hs (hK hz))
    exact mem_iUnion.mpr ⟨n, hz, hn⟩
  exact hp.ne' (measure_mono_null hsub (measure_iUnion_null hz))

/-- Sigma-finite length suffices for all continuous self-maps, regardless
of the rate at which the lengths in a chosen cover grow. -/
theorem property_of_countable_length_cover (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (T : ℕ → Set ℂ) (hs : K ⊆ ⋃ n, T n)
    (ht : ∀ n, μH[1] (T n) ≠ ∞) : FixedPointProperty K :=
  property_of_suslinian hk hc ho (suslinian_of_countable_length_cover T hs ht)

end TopologyByExample.PlanarLipschitz
