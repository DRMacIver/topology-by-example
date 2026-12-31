/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.ContDiff.Operations
public import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.NormNum

/-!
# Regular changes of plane coordinates

We work with two real derivatives so the derivative itself is
differentiable for a later dimension estimate. A smooth left inverse
on a neighbourhood suffices for regularity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.FixedPointIndex.Surface

/-- A twice continuously differentiable map with injective real derivative. -/
structure Regular (f : ℂ → ℂ) (x : ℂ) : Prop where
  /-- Smoothness at the point. -/
  smooth : ContDiffAt ℝ 2 f x
  /-- The derivative has no kernel. -/
  injective : Injective (fderiv ℝ f x)

namespace Regular

variable {f g : ℂ → ℂ} {x : ℂ}

theorem of_deriv {A : ℂ →L[ℝ] ℂ} (h : ContDiffAt ℝ 2 f x) (hd : HasFDerivAt f A x)
    (hi : Injective A) : Regular f x :=
  ⟨h, by rwa [hd.fderiv]⟩

theorem deriv (h : Regular f x) : HasFDerivAt f (fderiv ℝ f x) x :=
  (h.smooth.differentiableAt (by norm_num)).hasFDerivAt

theorem congr (h : Regular f x) (hg : g =ᶠ[𝓝 x] f) : Regular g x :=
  of_deriv (h.smooth.congr_of_eventuallyEq hg) (h.deriv.congr_of_eventuallyEq hg) h.injective

theorem comp (hg : Regular g (f x)) (hf : Regular f x) : Regular (g ∘ f) x :=
  of_deriv (hg.smooth.comp x hf.smooth) (hg.deriv.comp x hf.deriv) (hg.injective.comp hf.injective)

theorem of_leftInverse (hf : ContDiffAt ℝ 2 f x) (hg : ContDiffAt ℝ 2 g (f x))
    (h : ∀ᶠ z in 𝓝 x, g (f z) = z) : Regular f x := by
  have hd := (hg.differentiableAt (by norm_num)).hasFDerivAt.comp x
    (hf.differentiableAt (by norm_num)).hasFDerivAt
  have he := (hd.congr_of_eventuallyEq (f₁ := id) (EventuallyEq.symm h)).unique
    (hasFDerivAt_id (𝕜 := ℝ) x)
  have hl : LeftInverse (fderiv ℝ g (f x)) (fderiv ℝ f x) :=
    fun z ↦ DFunLike.congr_fun he z
  exact ⟨hf, hl.injective⟩

theorem identity (x : ℂ) : Regular id x :=
  of_leftInverse contDiffAt_id contDiffAt_id (Eventually.of_forall fun _ ↦ rfl)

theorem linear (A : ℂ ≃L[ℝ] ℂ) (x : ℂ) : Regular A x :=
  of_leftInverse A.contDiff.contDiffAt A.symm.contDiff.contDiffAt
    (Eventually.of_forall A.symm_apply_apply)

end Regular

end TopologyByExample.FixedPointIndex.Surface
