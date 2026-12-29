/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Bend
import Mathlib.Tactic.Linarith

/-!
# Keeping the complementary pieces off the changing subarc

The chart at a chosen parameter straightens the entire arc. Even
for nearby parameter values the complementary subarcs stay out of
its open central cube. Stationary collars handle its two faces,
and the remainder is a compact set separated from the closed cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open TorusTrick Metric

variable {X T : Type} [TopologicalSpace X] [T2Space X] [TopologicalSpace T]

/-- Complementary parameters miss the open cube uniformly near
the chosen time. -/
theorem protect {σ : T → ℝ → X} {e : E → X} {V : Set ℝ} {ρ : ℝ}
    (hs : Continuous fun p : T × ℝ ↦ σ p.1 p.2) (he : IsOpenEmbedding e)
    (m : ℝ ≃o ℝ) (t : T) (ht : ∀ s, σ t s = e (axis (m.symm s)))
    (hv : IsOpen V) (hfix : ∀ u s, s ∈ V → σ u s = σ t s)
    (hl : m (-ρ) ∈ V) (hr : m ρ ∈ V) :
    ∀ᶠ u in 𝓝 t, ∀ x, ‖x‖ < ρ → ∀ s ∈ Icc (0 : ℝ) 1, ρ ≤ |m.symm s| → e x ≠ σ u s := by
  let K := (Icc (0 : ℝ) 1 ∩ {s | ρ ≤ |m.symm s|}) \ V
  have hK : IsCompact K :=
    (isCompact_Icc.inter_right (isClosed_le continuous_const m.symm.continuous.abs)).diff hv
  let B := e '' closedBall (0 : E) ρ
  have hB : IsClosed B := ((isCompact_closedBall _ _).image he.continuous).isClosed
  have hout : ∀ᶠ u in 𝓝 t, ∀ s ∈ K, σ u s ∈ Bᶜ := by
    apply hK.eventually_forall_of_forall_eventually
    intro s hs'
    apply (hs.continuousAt (x := (t, s))).eventually
    apply hB.isOpen_compl.mem_nhds
    change σ t s ∉ B
    rw [ht]
    rintro ⟨x, hx, h⟩
    have hn := mem_closedBall_zero_iff.mp hx
    rw [he.injective h, norm_axis] at hn
    have habs : |m.symm s| = ρ := le_antisymm hn hs'.1.2
    apply hs'.2
    rcases le_total 0 (m.symm s) with h₀ | h₀
    · rw [abs_of_nonneg h₀] at habs
      rwa [← habs, OrderIso.apply_symm_apply] at hr
    rw [abs_of_nonpos h₀] at habs
    rwa [← habs, neg_neg, OrderIso.apply_symm_apply] at hl
  filter_upwards [hout] with u hu
  intro x hx s hs' hr' heq
  by_cases h : s ∈ V
  · rw [hfix u s h, ht] at heq
    rw [he.injective heq, norm_axis] at hx
    exact hx.not_ge hr'
  exact hu s ⟨⟨hs', hr'⟩, h⟩ ⟨x, mem_closedBall_zero_iff.mpr hx.le, heq⟩

end TopologyByExample.FixedPointIndex.Panel
