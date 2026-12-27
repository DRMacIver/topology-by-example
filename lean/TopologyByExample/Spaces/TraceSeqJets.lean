/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceImages
public import Mathlib.Analysis.Calculus.DSlope
public import Mathlib.Topology.Instances.EReal.Lemmas

/-!
# Successive analytic divided differences

After agreement of the lower coefficients a difference is divisible by a power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

namespace Motion

/-- Repeated divided difference with the analytic extension at the base point. -/
noncomputable def jet (g : Motion) (t : ℝ) : ℕ → ℝ → ℝ
  | 0 => g.val
  | k + 1 => dslope (jet g t k) t

variable {g h : Motion} {t : ℝ}

theorem jet_analytic (g : Motion) (t : ℝ) (k : ℕ) : AnalyticOnNhd ℝ (g.jet t k) univ := by
  induction k with
  | zero => exact g.property.1
  | succ n ih => exact ih.dslope t

theorem jet_order (k : ℕ) (he : ∀ i < k, g.jet t i t = h.jet t i t) (u : ℝ) :
    (u - t) ^ k * (g.jet t k u - h.jet t k u) = g.val u - h.val u := by
  induction k with
  | zero => simp [jet]
  | succ k ih =>
    have d (v : ℝ → ℝ) : (u - t) * dslope v t u = v u - v t := sub_smul_dslope v t u
    rw [jet, jet, pow_succ, mul_assoc, mul_sub, d, d, he k (lt_add_one _),
      sub_sub_sub_cancel_right]
    exact ih fun i hi ↦ he _ (Nat.lt_succ_of_lt hi)

/-- The full coefficient list, in a compact space. -/
noncomputable def seriesAt (g : Motion) (t : ℝ) : ℕ → EReal :=
  fun k ↦ g.jet t k t

theorem seriesAt_injective (t : ℝ) : Injective (fun g : Motion ↦ g.seriesAt t) := by
  intro g h hg
  have he (i : ℕ) : g.jet t i t = h.jet t i t := EReal.coe_injective (congrFun hg i)
  suffices H : ∀ᶠ u in 𝓝 t, g.val u - h.val u = 0 by
    have hr := g.property.1.eq_of_eventuallyEq h.property.1
      (H.mono fun _ h ↦ sub_eq_zero.mp h)
    exact Subtype.ext (Homeomorph.ext (congrFun hr))
  by_contra hn
  obtain ⟨k, f, hf, hi, hh⟩ := ((g.property.1.sub h.property.1) t (mem_univ _)
    |>.exists_eventuallyEq_pow_smul_ne_zero_iff).mpr hn
  have ht : Tendsto (fun u ↦ g.jet t k u - h.jet t k u) (𝓝[≠] t) (𝓝 (g.jet t k t - h.jet t k t)) :=
    (((g.jet_analytic t k _ (mem_univ _)).continuousAt.sub
      (h.jet_analytic t k _ (mem_univ _)).continuousAt).tendsto).mono_left nhdsWithin_le_nhds
  have hd : Tendsto (fun u ↦ g.jet t k u - h.jet t k u) (𝓝[≠] t) (𝓝 (f t)) := by
    refine (hf.continuousAt.tendsto.mono_left nhdsWithin_le_nhds).congr' ?_
    filter_upwards [hh.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with u hu hu'
    change g.val u - h.val u = (u - t) ^ k • f u at hu
    exact mul_left_cancel₀ (pow_ne_zero k (sub_ne_zero.mpr hu'))
      (hu.symm.trans (jet_order k (fun i _ ↦ he i) u).symm)
  exact hi ((tendsto_nhds_unique hd ht).trans (sub_eq_zero.mpr (he k)))

end Motion

end TopologyByExample.RankedTrace
