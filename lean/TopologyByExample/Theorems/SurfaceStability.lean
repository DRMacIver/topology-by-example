/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceTilt
import Mathlib.Analysis.Calculus.FDeriv.Mul
import Mathlib.Tactic.NormNum

/-!
# Stability of a regular level on a compact set

Perturbing by chart functions gives derivatives continuous jointly in
the point and the three parameters. Compactness gives control over
the earlier patches at each perturbation step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Surface

namespace Atlas.Patch

variable {X : Type*} [TopologicalSpace X] {A : Atlas X} (P : Patch A)
  {f : X → ℝ} {e : Chart X}

private def deriv (e : Chart X) (f : X → ℝ) (q : Parameters × X) : ℂ →L[ℝ] ℝ :=
  fderiv ℝ (f ∘ e.symm) (e q.2) +
    q.1.1 • fderiv ℝ (P.u ∘ e.symm) (e q.2) +
    q.1.2.1 • fderiv ℝ (P.v ∘ e.symm) (e q.2) +
    q.1.2.2 • fderiv ℝ (P.w ∘ e.symm) (e q.2)

private theorem deriv_eq (hf : A.Smooth f) (he : e ∈ A.charts)
    {q : Parameters × X} (hq : q.2 ∈ e.source) :
    P.deriv e f q = fderiv ℝ (P.vary f q.1 ∘ e.symm) (e q.2) := by
  have h {u : X → ℝ} (hu : A.Smooth u) :
      HasFDerivAt (u ∘ e.symm) (fderiv ℝ (u ∘ e.symm) (e q.2)) (e q.2) :=
    ((hu.chart e he _ (e.map_source hq)).differentiableAt (by norm_num)).hasFDerivAt
  exact ((((h hf).add (HasFDerivAt.const_mul (h P.hu) q.1.1)).add
    (HasFDerivAt.const_mul (h P.hv) q.1.2.1)).add
      (HasFDerivAt.const_mul (h P.hw) q.1.2.2)).fderiv.symm

private theorem continuousAt_deriv (hf : A.Smooth f) (he : e ∈ A.charts)
    {q : Parameters × X} (hq : q.2 ∈ e.source) :
    ContinuousAt (P.deriv e f) q := by
  have h {u : X → ℝ} (hu : A.Smooth u) :
      ContinuousAt (fun t : Parameters × X ↦ fderiv ℝ (u ∘ e.symm) (e t.2)) q :=
    (((hu.chart e he _ (e.map_source hq)).continuousAt_fderiv (by norm_num)).comp
      (e.continuousAt hq)).comp continuousAt_snd
  have hp : ContinuousAt Prod.fst q := continuousAt_fst
  exact (((h hf).add (hp.fst.smul (h P.hu))).add
    (hp.snd.fst.smul (h P.hv))).add (hp.snd.snd.smul (h P.hw))

theorem stable (hf : A.Smooth f) {K : Set X} (hk : IsCompact K)
    (h : ∀ x ∈ K, A.Good f x) :
    ∀ᶠ p in 𝓝 (0 : Parameters), ∀ x ∈ K, A.Good (P.vary f p) x := by
  apply hk.eventually_forall_of_forall_eventually
  intro x hx
  rcases h x hx with hn | ⟨e, he, hxe, hd⟩
  · have h0 : uncurry (P.vary f) (0, x) ≠ 1 := by
      simpa only [uncurry_apply_pair, P.vary_zero] using hn
    filter_upwards [(P.continuous hf).continuousAt.eventually_ne h0] with q hq
    exact .inl hq
  have hxq : ((0 : Parameters), x).2 ∈ e.source := hxe
  have hd' : P.deriv e f (0, x) ≠ 0 := by
    rw [P.deriv_eq hf he hxq, P.vary_zero]
    exact hd
  filter_upwards [(P.continuousAt_deriv hf he hxq).eventually_ne hd',
    continuousAt_snd.eventually (e.open_source.mem_nhds hxe)] with q hdq hq
  rw [P.deriv_eq hf he hq] at hdq
  exact .inr ⟨e, he, hq, hdq⟩

theorem close (hf : A.Smooth f) {K : Set X} (hk : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ p in 𝓝 (0 : Parameters), ∀ x ∈ K, |P.vary f p x - f x| < ε := by
  apply hk.eventually_forall_of_forall_eventually
  intro x _
  have hc : Continuous (fun q : Parameters × X ↦ |P.vary f q.1 q.2 - f q.2|) :=
    ((P.continuous hf).sub (hf.continuous.comp continuous_snd)).abs
  exact hc.continuousAt.eventually (gt_mem_nhds (by simpa only [P.vary_zero,
    sub_self, abs_zero] using hε))

end Atlas.Patch

end TopologyByExample.FixedPointIndex.Surface
