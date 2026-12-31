/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Continuous stopping times for a homotopy

Stopping each path at half the distance to the complement
of an open set keeps a homotopy inside that set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

/-- Given an open neighbourhood of the initial slice in a cylinder
over a metrizable space, choose a continuous positive time up to which
each vertical segment lies in this neighbourhood. -/
theorem short_time {M : Type*} [TopologicalSpace M] [MetrizableSpace M]
    {V : Set (I × M)} (ho : IsOpen V) (h : ∀ m, ((0 : I), m) ∈ V) :
    ∃ δ : M → I, Continuous δ ∧ (∀ m, 0 < (δ m : ℝ)) ∧
      ∀ m, ∀ s ≤ δ m, (s, m) ∈ V := by
  let := TopologicalSpace.metrizableSpaceMetric M
  by_cases hn : (Vᶜ : Set (I × M)).Nonempty
  · let d (m : M) := Metric.infDist ((0 : I), m) Vᶜ
    have hd (m) : 0 < d m := by
      apply (Metric.infDist_pos_iff_notMem_closure hn).mp
      rw [ho.isClosed_compl.closure_eq]
      exact fun hh ↦ hh (h m)
    have hc : Continuous d :=
      (Metric.continuous_infDist_pt _).comp (continuous_const.prodMk continuous_id)
    let δ (m) : I := ⟨min (d m / 2) 1, (lt_min (half_pos (hd m)) zero_lt_one).le,
      min_le_right _ _⟩
    refine ⟨δ, ((hc.div_const _).min continuous_const).subtype_mk _,
      fun m ↦ lt_min (half_pos (hd m)) zero_lt_one, fun m s hs ↦ ?_⟩
    by_contra h'
    have hd' : d m ≤ dist ((0 : I), m) (s, m) :=
      Metric.infDist_le_dist_of_mem (show (s, m) ∈ Vᶜ from h')
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Subtype.dist_eq,
      Real.dist_eq, show ((0 : I) : ℝ) = 0 from rfl, zero_sub, abs_neg,
      abs_of_nonneg s.property.1] at hd'
    exact (half_lt_self (hd m)).not_ge (hd'.trans
      ((show (s : ℝ) ≤ δ m from hs).trans (min_le_left _ _)))
  exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_lt_one, fun m s _ ↦
    by_contra fun h' ↦ hn ⟨(s, m), h'⟩⟩

end TopologyByExample.LuzinResolution
