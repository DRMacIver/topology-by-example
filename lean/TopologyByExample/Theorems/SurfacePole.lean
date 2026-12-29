/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SurfaceCayley
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Analysis.Complex.Basic

/-!
# Homeomorphisms of the circle fixing the pole

Conjugating by the real coordinate gives a continuous bijection of
the real line. Composing with inversion negates its real coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.FixedPointIndex.Surface

theorem continuous_cayley : Continuous cayley := by
  apply continuous_induced_rng.mpr
  change Continuous fun t ↦ (cayley t : ℂ)
  simp_rw [cayley_apply]
  exact Continuous.div (by fun_prop) (by fun_prop) sub_I_ne

theorem continuousAt_pole {z : ℂ} (hz : z ≠ 1) : ContinuousAt pole z := by
  have h : ContinuousAt (fun w : ℂ ↦ Complex.I * (w + 1) / (w - 1)) z :=
    ContinuousAt.div (by fun_prop) (by fun_prop) (sub_ne_zero.mpr hz)
  exact Complex.continuous_re.continuousAt.comp h

theorem continuousAt_pole_coe {z : Circle} (hz : z ≠ 1) :
    ContinuousAt (fun w : Circle ↦ pole w) z :=
  (continuousAt_pole (mt Circle.coe_eq_one.mp hz)).comp continuous_subtypeVal.continuousAt

theorem pole_inv {z : Circle} (hz : z ≠ 1) : pole (z⁻¹ : Circle) = -pole z := by
  rw [← cayley_pole hz, pole_cayley, ← cayley_neg, pole_cayley]

/-- Coordinate on the line induced by a map of circles. -/
def unroll (f : Circle → Circle) (t : ℝ) := pole (f (cayley t))

variable {f : Circle ≃ₜ Circle}

theorem unroll_apply (hf : f 1 = 1) (t : ℝ) : cayley (unroll f t) = f (cayley t) :=
  cayley_pole (by rw [← hf]; exact f.injective.ne (cayley_ne t))

theorem continuous_unroll (hf : f 1 = 1) : Continuous (unroll f) := by
  refine continuous_iff_continuousAt.mpr fun t ↦ ?_
  have h : f (cayley t) ≠ 1 := by rw [← hf]; exact f.injective.ne (cayley_ne t)
  exact ((continuousAt_pole_coe h).comp f.continuous.continuousAt).comp
    continuous_cayley.continuousAt

theorem bijective_unroll (hf : f 1 = 1) : Bijective (unroll f) := by
  refine ⟨fun x y h ↦ ?_, fun y ↦ ?_⟩
  · have he := congrArg cayley h
    rw [unroll_apply hf, unroll_apply hf] at he
    exact (show LeftInverse (fun w : Circle ↦ pole w) cayley from pole_cayley).injective
      (f.injective he)
  · obtain ⟨z, hz⟩ := f.surjective (cayley y)
    have hn : z ≠ 1 := fun he ↦ cayley_ne y (hz.symm.trans ((congrArg f he).trans hf))
    exact ⟨pole z, by rw [unroll, cayley_pole hn, hz, pole_cayley]⟩

end TopologyByExample.FixedPointIndex.Surface
