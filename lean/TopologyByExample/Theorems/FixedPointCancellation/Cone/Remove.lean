/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Cone.Compare
public import TopologyByExample.Theorems.FixedPointSupportedSpace
import Mathlib.Analysis.Normed.Module.FiniteDimension
import TopologyByExample.Theorems.FixedPointIsotopyChart
import TopologyByExample.Theorems.FixedPointAlexander
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Removing the fixed set in a chart ball by a cone comparison

Apply the inverse comparison by postcomposition. Alexander's isotopy
in the closed ball leaves every exterior point stationary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Cone

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]
  {X : Type} [MetricSpace X] {e : V → X} {f : X → X} {Φ : V → V}

/-- Remove precisely the fixed points in the closed chart ball
whenever the limiting radial comparison is possible. -/
theorem remove (he : IsOpenEmbedding e) (hf : Continuous f) (hΦ : Continuous Φ)
    (ha : Separates e f Φ) (hb : Approximable Φ) :
    ∃ F ∈ Isotopy.supportedIn (e '' ball 0 1),
      (∀ z, F.map 1 (f z) = z ↔ f z = z ∧ z ∉ e '' closedBall 0 1) ∧
      ∀ z ∉ e '' closedBall 0 1, F.map 1 =ᶠ[𝓝 z] id := by
  obtain ⟨K, hk, h⟩ := compare he.continuous hf hΦ ha hb
  have hk' (x : V) (hx : x ∉ ball 0 1) : K.symm x = x :=
    K.symm_apply_eq.mpr (hk _ hx).symm
  obtain ⟨H, hs, heq⟩ := Isotopy.alexander (φ := K.symm) one_pos hk'
  let : FiniteDimensional ℝ V := .of_locallyCompactSpace ℝ
  let : TietzeExtension.{0, 0} V :=
    .of_homeo (Module.Basis.ofVectorSpace ℝ V).equivFun.toContinuousLinearEquiv.toHomeomorph
  obtain ⟨F, hF, hF'⟩ := extend_chart_isotopy he H hs
  have hfix (z : X) (hz : z ∉ e '' closedBall 0 1) : F.map 1 z = z :=
    hF' 1 _ (fun h' ↦ hz (image_mono ball_subset_closedBall h'))
  refine ⟨F, hF', fun z ↦ ⟨fun hz ↦ ?_, fun ⟨hz, hn⟩ ↦ ?_⟩, fun z hz ↦ ?_⟩
  · have hn : z ∉ e '' closedBall 0 1 := by
      rintro ⟨x, hx, rfl⟩
      have hv : F.map 1 (e (K x)) = e x := by
        rw [hF, heq, K.symm_apply_apply]
      exact h x (mem_closedBall_zero_iff.mp hx) ((F.map 1).injective (hz.trans hv.symm))
    exact ⟨(F.map 1).injective (hz.trans (hfix z hn).symm), hn⟩
  · rw [hz, hfix z hn]
  · have hclosed := ((isCompact_closedBall (0 : V) 1).image he.continuous).isClosed
    filter_upwards [hclosed.isOpen_compl.mem_nhds hz] with x hx using hfix x hx

assert_standard_axioms remove

end TopologyByExample.FixedPointIndex.Cancellation.Cone
