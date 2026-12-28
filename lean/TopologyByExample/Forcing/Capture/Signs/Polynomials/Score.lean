/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Block
import Mathlib.Tactic.Linarith

/-!
# The score as a series

After letting the block index grow the energy term vanishes coefficient by
coefficient. The limiting score only retains the stabilized indicator and the
residual penalty, so its bounds no longer depend on the order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

open Walsh Filter Topology

variable {κ : Type*} {d l m r : ℕ} {C D η : ℝ}
  {H E B : Series κ}

/-- The test polynomial on one block, in coefficient form. -/
def testSeries (η : ℝ) (r : ℕ) (H E B : Series κ) : Series κ :=
  fun a ↦ H a - (η ^ (r * 2))⁻¹ * E a - η⁻¹ * B a

/-- Its prospective coefficientwise limit. -/
def net (η : ℝ) (H B : Series κ) : Series κ :=
  fun a ↦ H a - η⁻¹ * B a

theorem weight_net (η : ℝ) (hh : Weight H d 1) (hb : Weight B m D) :
    Weight (net η H B) (max d m) (1 + |η⁻¹| * D) :=
  (hh.mono (le_max_left _ _) le_rfl).sub ((hb.scale _).mono (le_max_right _ _) le_rfl)

theorem weight_test (η : ℝ) (r : ℕ) (hh : Weight H d 1) (he : Weight E l C)
    (hb : Weight B m D) :
    Weight (testSeries η r H E B) (max (max d l) m)
      (1 + |(η ^ (r*2))⁻¹| * C + |η⁻¹| * D) := by
  have h₁ := (hh.mono (le_max_left d l) le_rfl).sub
    ((he.scale ((η ^ (r*2))⁻¹)).mono (le_max_right d l) le_rfl)
  exact (h₁.mono (le_max_left _ _) le_rfl).sub
    ((hb.scale _).mono (le_max_right _ _) le_rfl)

theorem eval_test (η : ℝ) (r : ℕ) (hh : Weight H d 1) (he : Weight E l C)
    (hb : Weight B m D) (z : κ → Bool) :
    value (testSeries η r H E B) z = score η r H E B z := by
  have h₁ := hh.mono (le_max_left d l) le_rfl
  have h₂ := (he.scale ((η ^ (r*2))⁻¹)).mono (le_max_right d l) le_rfl
  unfold testSeries
  rw [(h₁.sub h₂).value_sub (hb.scale _), h₁.value_sub h₂,
    value_scale, value_scale, score, div_eq_inv_mul, div_eq_inv_mul]

theorem test_limit {H' E' B' : ℕ → Series κ}
    (η : ℝ) (r : ℕ) (a : Finset κ)
    (hh : ∀ᶠ k in atTop, H' k a = H a)
    (he : Tendsto (fun k ↦ E' k a) atTop (𝓝 0))
    (hb : Tendsto (fun k ↦ B' k a) atTop (𝓝 (B a))) :
    Tendsto (fun k ↦ testSeries η r (H' k) (E' k) (B' k) a) atTop (𝓝 (net η H B a)) := by
  have hm : Tendsto (fun k ↦ H' k a) atTop (𝓝 (H a)) :=
    tendsto_const_nhds.congr' (EventuallyEq.symm hh)
  have ht := (hm.sub (he.const_mul ((η ^ (r*2))⁻¹))).sub (hb.const_mul η⁻¹)
  simpa only [mul_zero, sub_zero, net, testSeries] using ht

theorem net_limit {H' B' : ℕ → Series κ} (η : ℝ) (a : Finset κ)
    (hh : ∀ᶠ k in atTop, H' k a = H a) (hb : Tendsto (fun k ↦ B' k a) atTop (𝓝 0)) :
    Tendsto (fun k ↦ net η (H' k) (B' k) a) atTop (𝓝 (H a)) := by
  have hm : Tendsto (fun k ↦ H' k a) atTop (𝓝 (H a)) :=
    tendsto_const_nhds.congr' (EventuallyEq.symm hh)
  simpa only [mul_zero, sub_zero, net] using hm.sub (hb.const_mul η⁻¹)

end TopologyByExample.Forcing.CaptureSmall
