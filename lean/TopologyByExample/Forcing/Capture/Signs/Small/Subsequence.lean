/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Probe
public import TopologyByExample.Forcing.Capture.Signs.Small.Cylinder
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic.Linarith

/-!
# From coefficientwise limits to probes

After subtracting the limit, thin so no coefficient exceeds its current
geometric threshold twice. This gives a bound on all column sums and
turns the original comparison into a single probe.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Walsh

open Filter Topology
variable {κ : Type*} {d : ℕ} {C : ℝ} {F : ℕ → Series κ}

theorem prob_sum (s : Finset ℕ) : (∑ n ∈ s, prob n) ≤ 2 := by
  have hh := summable_geometric_two.sum_le_tsum s (fun _ _ ↦ by positivity)
  rw [tsum_geometric_two] at hh
  simpa [prob, div_pow] using hh

theorem thin (hw : ∀ n, Weight (F n) d C)
    (ht : ∀ m, Tendsto (fun n ↦ F n m) atTop (𝓝 0)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ i j : ℕ, i < j → ∀ m,
      prob i < |F (φ i) m| → |F (φ j) m| ≤ prob j := by
  have hh (n : ℕ) : ∃ k : ℕ, n < k ∧ ∀ i ≤ n, ∀ m,
      prob (n+1) ≤ |F i m| → |F k m| ≤ prob (n+1) := by
    have hc : ∀ᶠ k in atTop, ∀ i ≤ n, ∀ m, prob (n+1) ≤ |F i m| →
        |F k m| ≤ prob (n+1) := by
      refine (Set.finite_Iic n).eventually_all.mpr fun i _ ↦
        ((hw i).large_finite (prob_pos (n+1))).eventually_all.mpr fun m _ ↦ ?_
      exact ((ht m).abs.eventually_lt_const (by simpa using prob_pos (n+1))).mono
        fun _ he ↦ he.le
    exact ((eventually_gt_atTop n).and hc).exists
  choose f hf hf' using hh
  let φ : ℕ → ℕ := Nat.rec 0 (fun _ a ↦ f a)
  have hφ : StrictMono φ := strictMono_nat_of_lt_succ fun _ ↦ hf _
  refine ⟨φ, hφ, fun i j hij m hm ↦ ?_⟩
  obtain _ | j := j
  · omega
  have hi : i ≤ j := by omega
  have hj : j ≤ φ j := hφ.id_le j
  exact (hf' (φ j) (φ i) (hφ.monotone hi) m ((prob_anti (by omega)).trans hm.le)).trans
    (prob_anti (by omega))

theorem make_probe (hw : ∀ n, Weight (F n) d C)
    (ht : ∀ m, Tendsto (fun n ↦ F n m) atTop (𝓝 0)) :
    ∃ p : Probe κ, ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, p.tests n = F (φ n) := by
  obtain ⟨φ, hφ, hh⟩ := thin hw ht
  have hb (m : Finset κ) (s : Finset ℕ) : ∑ i ∈ s, |F (φ i) m| ≤ 2 + C := by
    by_cases he : ∃ i ∈ s, prob i < |F (φ i) m|
    · obtain ⟨i, hi, hlarge⟩ := he
      rw [← Finset.sum_erase_add _ _ hi]
      refine add_le_add (le_trans (Finset.sum_le_sum ?_) (prob_sum _)) ((hw _).abs_le _)
      intro j hj
      rcases (Finset.mem_erase.mp hj).1.lt_or_gt with hj' | hj'
      · exact le_of_not_gt fun hl ↦ hlarge.not_ge (hh _ _ hj' _ hl)
      exact hh _ _ hj' _ hlarge
    push Not at he
    exact (Finset.sum_le_sum he).trans ((prob_sum _).trans
      (le_add_of_nonneg_right (hw 0).nonneg))
  exact ⟨⟨_, d, C, 2 + C, fun n ↦ hw (φ n), hb⟩, φ, hφ, fun _ ↦ rfl⟩

theorem Challenge.differences (c : Challenge κ) :
    ∃ p : Probe κ, ∃ φ : ℕ → ℕ, StrictMono φ ∧
      ∀ n z, value (p.tests n) z = value (c.tests (φ n)) z - value c.target z := by
  obtain ⟨d, C, hw⟩ := c.bounded
  have hg := Weight.lim (F := c.tests) (.of_forall hw) c.limit
  let R (n : ℕ) (m) := c.tests n m - c.target m
  have hr (m) : Tendsto (fun n ↦ R n m) atTop (𝓝 0) := by
    simpa only [R, sub_self] using (c.limit m).sub_const (c.target m)
  obtain ⟨p, φ, hφ, hp⟩ := make_probe (fun n ↦ (hw n).sub hg) hr
  exact ⟨p, φ, hφ, fun n z ↦ by rw [hp, (hw _).value_sub hg]⟩

theorem Challenge.probe (c : Challenge κ) :
    ∃ p : Probe κ, ∀ z, p.Met z → c.Met z := by
  obtain ⟨p, φ, hφ, hp⟩ := c.differences
  refine ⟨p, fun z hz b hb ↦ frequently_atTop.mpr fun k ↦ ?_⟩
  obtain ⟨n, hn, ht⟩ := ((hz _ (sub_pos.mpr hb)).and_eventually
    (hφ.tendsto_atTop.eventually (eventually_ge_atTop k))).exists
  rw [hp] at hn
  exact ⟨_, ht, by linarith⟩

end Walsh

end TopologyByExample.Forcing.CaptureSmall
