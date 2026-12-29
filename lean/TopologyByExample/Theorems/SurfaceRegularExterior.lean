/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceRegular
public import TopologyByExample.Theorems.SurfaceUnitExtension
import TauCetiPlane.Analysis.Complex.Conformal.LocalDegree
import Mathlib.Analysis.Calculus.FDeriv.RestrictScalars

/-!
# Smoothness on the exterior of a chart disc

A holomorphic injection on an open set has nowhere vanishing complex
derivative. Thus the circle extension gives regular real coordinate
changes outside a disc.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Function Topology Filter

namespace TopologyByExample.FixedPointIndex.Surface

theorem regular_holomorphic {f : ℂ → ℂ} {U : Set ℂ}
    (ho : IsOpen U) (hd : DifferentiableOn ℂ f U) (hi : InjOn f U)
    {z : ℂ} (hz : z ∈ U) : Regular f z := by
  have hn := ho.mem_nhds hz
  have hc : ContDiffAt ℂ 2 f z := (hd.analyticAt hn).contDiffAt
  have hne := TauCeti.deriv_ne_zero_of_injOn hd ho hi hz
  have hf := (hd.differentiableAt hn).hasDerivAt.hasFDerivAt.restrictScalars ℝ
  refine Regular.of_deriv (hc.restrict_scalars ℝ) hf fun v w h ↦ ?_
  change v * deriv f z = w * deriv f z at h
  exact mul_right_cancel₀ hne h

theorem regular_exterior {e : OpenPartialHomeomorph ℂ ℂ} (he : closedBall 0 1 ⊆ e.source) :
    ∃ H : ℂ ≃ₜ ℂ, EqOn H e (closedBall 0 1) ∧ ∀ z, 2 < ‖z‖ → Regular H z := by
  obtain ⟨H, hh, g, hg, hi, A, hA⟩ := unit_extension he
  refine ⟨H, hh, fun z hz ↦ ?_⟩
  have ha : A z ∈ (closedBall (0 : ℂ) 1)ᶜ := by
    rw [mem_compl_iff, mem_closedBall_zero_iff, (hA _ hz.le).1]
    exact not_le.mpr (one_lt_two.trans hz)
  have hr := regular_holomorphic isClosed_closedBall.isOpen_compl hg hi ha
  apply (hr.comp (Regular.linear A z)).congr
  filter_upwards [continuous_norm.continuousAt.eventually (lt_mem_nhds hz)] with w hw
  exact (hA _ (le_of_lt hw)).2

end TopologyByExample.FixedPointIndex.Surface
