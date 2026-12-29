/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceRegular
public import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import Mathlib.Tactic.NormNum

/-!
# Inverting regular coordinate changes

For a map of the plane an injective derivative is invertible. The
inverse function theorem gives a local inverse of the same class,
and regularity persists on a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.FixedPointIndex.Surface.Regular

variable {f g : ℂ → ℂ} {x : ℂ}

theorem chart (h : Regular f x) :
    ∃ e : OpenPartialHomeomorph ℂ ℂ, x ∈ e.source ∧ (e : ℂ → ℂ) = f ∧
      ContDiffAt ℝ 2 e.symm (f x) := by
  let A := (fderiv ℝ f x).toLinearMap
  have hi : Injective A := h.injective
  have hs : Surjective A := LinearMap.injective_iff_surjective.mp hi
  let L := (LinearEquiv.ofBijective A ⟨hi, hs⟩).toContinuousLinearEquiv
  have hd : HasFDerivAt f (L : ℂ →L[ℝ] ℂ) x := h.deriv
  have hn : (2 : WithTop ℕ∞) ≠ 0 := by norm_num
  exact ⟨h.smooth.toOpenPartialHomeomorph f hd hn,
    h.smooth.mem_toOpenPartialHomeomorph_source hd hn, rfl, h.smooth.to_localInverse hd hn⟩

theorem inverse (h : Regular f x) (hg : ∀ᶠ z in 𝓝 x, g (f z) = z) :
    Regular g (f x) := by
  obtain ⟨e, he, rfl, hc⟩ := h.chart
  have eq : g =ᶠ[𝓝 (e x)] e.symm := by
    rw [Filter.EventuallyEq, e.eventually_nhds _ he]
    filter_upwards [hg, e.eventually_left_inverse he] with z hz hz'
    exact hz.trans hz'.symm
  have hs : ContDiffAt ℝ 2 e (e.symm (e x)) := by rw [e.left_inv he]; exact h.smooth
  exact (of_leftInverse hc hs (e.eventually_right_inverse' he)).congr eq

theorem eventually (h : Regular f x) : ∀ᶠ y in 𝓝 x, Regular f y := by
  obtain ⟨e, he, rfl, hc⟩ := h.chart
  have hf := (e.continuousAt he).eventually (hc.eventually (by simp))
  filter_upwards [h.smooth.eventually (by simp), hf, e.open_source.mem_nhds he] with y hy hi hs
  exact of_leftInverse hy hi (e.eventually_left_inverse hs)

end TopologyByExample.FixedPointIndex.Surface.Regular
