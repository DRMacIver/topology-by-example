/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Inner

/-!
# The outer limit of the sign tests

As residual coefficients shrink, the residual penalties shrink
coefficientwise, uniformly in the orders used for the inner tests.
Moving the frozen labels off every fixed finite set leaves just the
positive constant term in the limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Walsh Filter Topology

variable {β γ κ : Type*} [Fintype β] [Fintype γ] [DecidableEq κ]
  {x : ZFSet.{u} → β → κ} {A : ℕ → Finset β} {g : ℕ → β → κ}
  {e : β → Bool} {c : ℕ → Challenge κ} {G : ℕ → Series κ} {d t a : ℕ} {C δ : ℝ}

/-- The decreasing coefficient threshold in the outer sequence. -/
def threshold (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)

theorem threshold_pos (n : ℕ) : 0 < threshold n := by unfold threshold; positivity

theorem threshold_zero : Tendsto threshold atTop (𝓝 0) := by
  exact tendsto_one_div_add_atTop_nhds_zero_nat

theorem charge_zero (δ : ℝ) (a : ℕ) (C : ℝ) :
    Tendsto (fun n ↦ charge δ a C (threshold n)) atTop (𝓝 0) := by
  simpa only [charge, mul_zero] using
    ((threshold_zero.const_mul C).const_mul (a : ℝ)).const_mul (((δ/2)^2)⁻¹)

theorem trigger_escapes
    (h : ∀ n, ∃ l ∈ ZFSet.omega, (∀ i ∈ A n, x l i = g n i) ∧ ∀ i, x l i ∉ past x n)
    (e : β → Bool) (I : Finset κ) :
    ∀ᶠ n in atTop, trigger (A n) (g n) e I = trigger ∅ (g 0) e I := by
  filter_upwards [eventually_covered x I] with n hn
  rcases I.eq_empty_or_nonempty with rfl | hi
  · rw [trigger_empty, trigger_empty]
  obtain ⟨l, hl, hg, hp⟩ := h n
  rw [trigger_zero ∅ _ _ hi (by simp)]
  exact trigger_zero _ _ _ hi fun i hi hh ↦ hp i (hn _ hl i ((hg i hi).symm ▸ hh))

theorem outer_sequence
    (h : ∀ n, ∃ l ∈ ZFSet.omega, (∀ i ∈ A n, x l i = g n i) ∧ ∀ i, x l i ∉ past x n)
    (hg : ∀ n, Weight (G n) (d + d) (charge δ a C C))
    (hb : ∀ n i, |G n i| ≤ charge δ a C (threshold n))
    (hc : ∀ n, (c n).target = net (quota (Fintype.card β) t) (trigger (A n) (g n) e) (G n)) :
    ∃ c' : Challenge κ, (∀ n, c'.tests n = (c n).target) ∧
      ∀ z, value c'.target z = prob (Fintype.card β) := by
  let c' : Challenge κ := {
    tests := fun n ↦ (c n).target
    target := trigger ∅ (g 0) e
    limit := by
      intro i
      simp_rw [hc]
      exact net_limit _ _ (trigger_escapes h e i)
        (vanish (charge_zero δ a C) (fun n ↦ hb n i))
    bounded := by
      simp_rw [hc]
      exact ⟨_, _, fun n ↦ weight_net _ (weight_trigger ..) (hg n)⟩
  }
  refine ⟨c', fun _ ↦ rfl, fun z ↦ ?_⟩
  change value (trigger ∅ (g 0) e) z = _
  rw [trigger, normalized_eq, value_scale, value_indicator]
  simp [show prob 0 = 1 by simp [prob]]

theorem outer
    (h : ∀ n, ∃ l ∈ ZFSet.omega, (∀ i ∈ A n, x l i = g n i) ∧ ∀ i, x l i ∉ past x n)
    (hg : ∀ n, Weight (G n) (d + d) (charge δ a C C))
    (hb : ∀ n i, |G n i| ≤ charge δ a C (threshold n))
    (hc : ∀ n, (c n).target = net (quota (Fintype.card β) t) (trigger (A n) (g n) e) (G n)) :
    ∃ c' : Challenge κ, ∀ z, c'.Met z → ∃ᶠ n in atTop, 0 < value (c n).target z := by
  obtain ⟨c', he, hv⟩ := outer_sequence h hg hb hc
  refine ⟨c', fun z hz ↦ ?_⟩
  exact (hz 0 (by rw [hv]; exact prob_pos _)).mono fun n hn ↦ by rwa [he] at hn

end TopologyByExample.Forcing.CaptureSmall
