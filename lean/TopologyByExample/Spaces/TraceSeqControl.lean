/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceSeqJets

/-!
# Control of finitely many divided differences

An unequal coefficient stays large compared with the distance to the centre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

/-- Control the first n+1 divided differences relative to a proposed limiting list. -/
def Tuned (L : ℕ → EReal) (n : ℕ) (g : Motion) (t u : ℝ) : Prop :=
  ∀ k ≤ n, |g.jet t k u - g.jet t k t| < 1 / ((n : ℝ) + 1) ∧
    (g.jet t k t ≠ (L k).toReal →
      ((n : ℝ) + 1) * |u - t| < |g.jet t k u - (L k).toReal|)

theorem tuned_near (L : ℕ → EReal) (n : ℕ) (g : Motion) (t : ℝ) :
    ∀ᶠ u in 𝓝 t, Tuned L n g t u := by
  unfold Tuned
  apply (eventually_all_finite (finite_Iic n)).mpr
  intro k _
  have hc := (g.jet_analytic t k _ (mem_univ t)).continuousAt
  apply Eventually.and
  · have h := (hc.sub_const (g.jet t k t)).abs
    exact h.eventually (gt_mem_nhds
      (by simp only [sub_self, abs_zero, one_div, inv_pos]; positivity))
  · by_cases he : g.jet t k t = (L k).toReal
    · exact Eventually.of_forall fun _ h ↦ (h he).elim
    have hs : ContinuousAt (fun u : ℝ ↦ ((n : ℝ) + 1) * |u - t|) t := by fun_prop
    have hh := (hc.sub_const ((L k).toReal)).abs
    have h : ((n : ℝ) + 1) * |t - t| < |g.jet t k t - (L k).toReal| := by
      simpa only [sub_self, abs_zero, mul_zero] using abs_pos.mpr (sub_ne_zero.mpr he)
    exact (hs.eventually_lt hh h).mono fun _ hu _ ↦ hu

variable {l : Filter ℕ}

theorem tends_error (hl : l ≤ atTop) : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) l (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat.mono_left hl

theorem grows (hl : l ≤ atTop) (c : ℝ) : ∀ᶠ n : ℕ in l, c < (n : ℝ) + 1 := by
  obtain ⟨m, hm⟩ := exists_nat_gt c
  filter_upwards [(eventually_ge_atTop m).filter_mono hl] with n hn
  exact hm.trans_le ((Nat.cast_le.mpr hn).trans (le_add_of_nonneg_right zero_le_one))

end TopologyByExample.RankedTrace
