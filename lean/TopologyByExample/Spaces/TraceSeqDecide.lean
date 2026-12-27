/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqFlip

/-!
# Forcing a coefficient to stabilise

Once a divided difference is within a fixed multiple of the distance to the centre, its
coefficient at that centre agrees eventually with the limiting coefficient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {l : Filter ℕ} {w : ℕ → ℝ} {g : ℕ → Motion} {t : ℝ} {L : ℕ → EReal}

theorem value_limit (hl : l ≤ atTop) (ht : Tendsto w l (𝓝 t))
    (hu : ∀ᶠ n in l, Tuned L n (g n) t (w n))
    {k : ℕ} {z C : ℝ} (h : ∀ᶠ n in l, |(g n).jet t k (w n) - z| ≤ C * |w n - t|) :
    Tendsto (fun n ↦ (g n).jet t k t) l (𝓝 z) := by
  have he : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1) + C * |w n - t|) l (𝓝 0) := by
    simpa using (tends_error hl).add (((ht.sub_const t).abs).const_mul C)
  rw [tendsto_iff_dist_tendsto_zero]
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds he
    (Eventually.of_forall fun _ ↦ dist_nonneg) ?_
  filter_upwards [h, hu, (eventually_ge_atTop k).filter_mono hl] with n h h' hk
  apply (dist_triangle _ ((g n).jet t k (w n)) _).trans
  rw [dist_comm, Real.dist_eq, Real.dist_eq]
  exact add_le_add (h' k hk).1.le h

theorem decide_jet [l.NeBot] (hl : l ≤ atTop) (ht : Tendsto w l (𝓝 t))
    (hu : ∀ᶠ n in l, Tuned L n (g n) t (w n))
    (hs : Tendsto (fun n ↦ (g n).seriesAt t) l (𝓝 L))
    {k : ℕ} {z C : ℝ} (h : ∀ᶠ n in l, |(g n).jet t k (w n) - z| ≤ C * |w n - t|) :
    L k = z ∧ ∀ᶠ n in l, (g n).jet t k t = z := by
  have he : L k = z := tendsto_nhds_unique (tendsto_pi_nhds.mp hs k)
    (EReal.tendsto_coe.mpr (value_limit hl ht hu h))
  refine ⟨he, ?_⟩
  filter_upwards [h, hu, (eventually_ge_atTop k).filter_mono hl, grows hl C]
    with n hh hn hk hc
  have hd := (hn k hk).2
  rw [he, EReal.toReal_coe] at hd
  exact by_contra fun hne ↦ (hd hne).not_ge
    (hh.trans (mul_le_mul_of_nonneg_right hc.le (abs_nonneg _)))

end TopologyByExample.RankedTrace
