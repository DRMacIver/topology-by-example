/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPanel.Bend
import Mathlib.Algebra.Order.GroupWithZero.OrderIso
import Mathlib.Tactic.Linarith

/-!
# Fitting the axis and the end slabs into prescribed open sets

An increasing affine change of the first coordinate and a single
scaling in the transverse plane suffice, by compactness of the
sets that have to fit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Panel

open TorusTrick Metric

variable {a b ρ R : ℝ}

/-- Send the standard parameter interval to a prescribed one. -/
theorem reparametrize (hρ : 0 < ρ) (hab : a < b) :
    ∃ m : ℝ ≃o ℝ, m (-ρ) = a ∧ m ρ = b := by
  let v := (b - a) / (ρ + ρ)
  have hp := add_pos hρ hρ
  have hv : 0 < v := div_pos (sub_pos.mpr hab) hp
  refine ⟨(OrderIso.addRight ρ).trans ((OrderIso.mulLeft₀ v hv).trans
    (OrderIso.addRight a)), ?_, ?_⟩
  · change v * (-ρ + ρ) + a = a
    rw [neg_add_cancel, mul_zero, zero_add]
  · change (b - a) / (ρ + ρ) * (ρ + ρ) + a = b
    rw [div_mul_cancel₀ _ hp.ne', sub_add_cancel]

private theorem end_collar {W : Set ℝ} (hW : IsOpen W) (hρ : 0 < ρ)
    (hl : -ρ ∈ W) (hr : ρ ∈ W) :
    ∃ d, 0 < d ∧ d < ρ ∧ ∀ s, d ≤ |s| → |s| ≤ ρ → s ∈ W := by
  have hx : ∀ᶠ d in 𝓝 ρ, ∀ s ∈ Icc (-ρ) ρ, d ≤ |s| → s ∈ W := by
    apply isCompact_Icc.eventually_forall_of_forall_eventually
    intro s hs
    rcases (abs_le.mpr hs).eq_or_lt with h | h
    · have hw : s ∈ W := by
        rcases le_total 0 s with h₀ | h₀
        · rw [abs_of_nonneg h₀] at h
          exact h.symm ▸ hr
        · rw [abs_of_nonpos h₀] at h
          rw [← h, neg_neg] at hl
          exact hl
      filter_upwards [continuousAt_snd.eventually (hW.mem_nhds hw)] with y hy
      exact fun _ ↦ hy
    have ht : ∀ᶠ y : ℝ × ℝ in 𝓝 (ρ, s), |y.2| < y.1 :=
      continuousAt_snd.abs.eventually_lt continuousAt_fst h
    filter_upwards [ht] with y hy
    exact fun h' ↦ (hy.not_ge h').elim
  obtain ⟨d, h, hd⟩ := ((hx.and (lt_mem_nhds hρ)).filter_mono nhdsWithin_le_nhds
    |>.and (self_mem_nhdsWithin (a := ρ) (s := Iio ρ))).exists
  exact ⟨d, h.2, hd, fun s h₁ h₂ ↦ h.1 s (abs_le.mp h₂) h₁⟩

private def stretch (m : ℝ ≃o ℝ) (t : ℝ) (p : E) : E := ![m (p 0), t * p 1, t * p 2]

private theorem maps_stretch (m : ℝ ≃o ℝ) {S U : Set E} (hS : IsCompact S)
    (hU : IsOpen U) (h : ∀ x ∈ S, axis (m (x 0)) ∈ U) :
    ∀ᶠ t in 𝓝 (0 : ℝ), MapsTo (stretch m t) S U := by
  have hc : Continuous (fun q : ℝ × E ↦ stretch m q.1 q.2) := by
    exact TorusTrick.split.symm.continuous.comp (f := fun q : ℝ × E ↦
      (m (q.2 0), q.1 * q.2 1, q.1 * q.2 2)) (by fun_prop)
  apply hS.eventually_forall_of_forall_eventually (P := fun t x ↦ stretch m t x ∈ U)
  intro x hx
  apply (hc.continuousAt (x := (0, x))).eventually
  apply hU.mem_nhds
  change stretch m 0 x ∈ U
  rw [stretch, zero_mul, zero_mul]
  exact h x hx

/-- Fit the central closed cube into `U`, and a slab around each end
of the axis in a prescribed larger cube into `W`. -/
theorem fit {U W : Set E} (hU : IsOpen U) (hW : IsOpen W) (hρ : 0 < ρ) (R : ℝ)
    (m : ℝ ≃o ℝ) (h : ∀ s, |s| ≤ ρ → axis (m s) ∈ U)
    (hl : axis (m (-ρ)) ∈ W) (hr : axis (m ρ) ∈ W) :
    ∃ (d : ℝ) (H : E ≃ₜ E), 0 < d ∧ d < ρ ∧ (∀ s, H (axis s) = axis (m s)) ∧
      (∀ x, ‖x‖ ≤ ρ → H x ∈ U) ∧
      ∀ x, ‖x‖ < R → d ≤ |x 0| → |x 0| ≤ ρ → H x ∈ W := by
  obtain ⟨d, hd, hdρ, htat⟩ := end_collar
    (hW.preimage (continuous_axis.comp m.continuous)) hρ hl hr
  let S := closedBall (0 : E) R ∩ (fun x : E ↦ |x 0|) ⁻¹' Icc d ρ
  have hS : IsCompact S :=
    (isCompact_closedBall _ _).inter_right (isClosed_Icc.preimage (by fun_prop))
  have hu := maps_stretch m (isCompact_closedBall (0 : E) ρ) hU fun x hx ↦
    h _ ((norm_le_pi_norm x 0).trans (mem_closedBall_zero_iff.mp hx))
  have hw := maps_stretch m hS hW fun x hx ↦ htat _ hx.2.1 hx.2.2
  obtain ⟨t, ⟨ht, hs⟩, hp⟩ := (((hu.and hw).filter_mono nhdsWithin_le_nhds).and
    (self_mem_nhdsWithin (a := 0) (s := Ioi (0 : ℝ)))).exists
  let f := (OrderIso.mulLeft₀ t (show 0 < t from hp)).toHomeomorph
  let H := TorusTrick.split.trans
    ((m.toHomeomorph.prodCongr (f.prodCongr f)).trans TorusTrick.split.symm)
  refine ⟨d, H, hd, hdρ, fun s ↦ ?_, fun x hx ↦ ht (mem_closedBall_zero_iff.mpr hx),
    fun x hx hy hz ↦ hs ⟨mem_closedBall_zero_iff.mpr hx.le, hy, hz⟩⟩
  apply ext3
  · rfl
  · exact mul_zero t
  · exact mul_zero t

end TopologyByExample.FixedPointIndex.Panel
