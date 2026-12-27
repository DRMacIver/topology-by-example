/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveVariation
public import TopologyByExample.Spaces.JonesAdditiveParameters

/-!
# Differentials of the parameter increments

Write a variation near a given parameter as the chosen function
plus a sum of terms vanishing at that parameter. The differential
of the remaining sum only sees parameter directions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open scoped ContDiff
open Parameters

namespace Variation

variable {n : ℕ} (q : Variation n) {P : Set ℝ}

theorem flat (hq : ∀ i, Flat P (q.f i)) (t : Vec n) : Flat P (q.eval t) := by
  intro x hx
  have hd (i : Fin n) (_ : i ∈ Finset.univ) :
      HasDerivAt (fun y ↦ t i * q.f i y) 0 x := by
    have h := (diff (q.bound i) x).hasDerivAt.const_mul (t i)
    simpa only [(hq i x hx).2, mul_zero] using h
  refine ⟨Finset.sum_eq_zero fun i _ ↦ by rw [(hq i x hx).1, mul_zero], ?_⟩
  simpa using! (HasDerivAt.fun_sum hd).deriv

noncomputable section

/-- Difference from the perturbation at a fixed parameter, evaluated
on the input indexed by i. -/
def drift (t : Vec n) (i : Fin n) (p : Vec n × Vec n) : ℝ :=
  ∑ j, (p.2 j - t j) * q.f j (p.1 i)

theorem drift_eq (t : Vec n) (i : Fin n) (p : Vec n × Vec n) :
    q.drift t i p = q.eval p.2 (p.1 i) - q.eval t (p.1 i) := by
  simp only [drift, eval, sub_mul, Finset.sum_sub_distrib]

theorem smooth_drift (t : Vec n) (i : Fin n) : ContDiff ℝ ω (q.drift t i) := by
  apply ContDiff.sum
  intro j _
  exact ((param j).contDiff.sub contDiff_const).mul
    ((smooth (q.bound j)).comp (input i).contDiff)

/-- Differential of the parameter increment at the reference parameter. -/
def velocity (z : Vec n) (i : Fin n) : (Vec n × Vec n) →L[ℝ] ℝ :=
  ∑ j, q.f j (z i) • param j

theorem velocity_apply (z v w : Vec n) (i : Fin n) :
    q.velocity z i (v, w) = q.eval w (z i) := by
  rw [velocity, sum_apply, eval]
  apply Finset.sum_congr rfl
  intro j _
  exact mul_comm _ _

theorem differential (z t : Vec n) (i : Fin n) :
    HasFDerivAt (q.drift t i) (q.velocity z i) (z, t) := by
  apply HasFDerivAt.fun_sum
  intro j _
  have hi := (diff (q.bound j) (z i)).hasFDerivAt.comp (z, t) (input i).hasFDerivAt
  have hj := ((param j).hasFDerivAt.sub (hasFDerivAt_const (t j) (z, t))).mul hi
  simpa [param, input] using! hj

end

end Variation

end TopologyByExample.JonesAdditive
