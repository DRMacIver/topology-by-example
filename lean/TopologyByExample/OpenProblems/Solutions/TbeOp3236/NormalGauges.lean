/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.UrysohnsLemma

/-!
# Closed normal subgroups detected by continuous real gauges

Translate a real function on the left and right and compare its translates uniformly.
The zero set of the resulting gauge is a normal subgroup.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

variable {H : Type} [Group H] [TopologicalSpace H]

/-- Elements undetectable by all two-sided translates of a real test function. -/
@[expose] def gaugeKernel (f : C(H, ℝ)) : Subgroup H where
  carrier := {g | ∀ a b : H, f (a * g * b) = f (a * b)}
  one_mem' := by simp
  mul_mem' := by
    intro x y hx hy a b
    calc
      f (a * (x * y) * b) = f ((a * x) * y * b) := by simp only [mul_assoc]
      _ = f (a * x * b) := hy (a*x) b
      _ = f (a * b) := hx a b
  inv_mem' := by
    intro x hx a b
    simpa only [inv_mul_cancel_right] using (hx (a * x⁻¹) b).symm

/-- The kernel of a two-sided real test is normal. -/
instance gaugeKernel_normal (f : C(H, ℝ)) : (gaugeKernel f).Normal where
  conj_mem n hn g a b := by
    have h := hn (a*g) (g⁻¹*b)
    simpa only [mul_assoc, mul_inv_cancel_left] using h

variable [IsTopologicalGroup H] [CompactSpace H]

private def test (f : C(H, ℝ)) : C(H, C(H × H, ℝ)) :=
  ContinuousMap.curry ⟨fun p => f (p.2.1 * p.1 * p.2.2), by fun_prop⟩

/-- A continuous nonnegative real gauge whose zero set is the test kernel. -/
def kernelGauge (f : C(H, ℝ)) (g : H) : ℝ := dist (test f g) (test f 1)

/-- Continuity of the gauge of a real test. -/
theorem continuous_kernelGauge (f : C(H, ℝ)) : Continuous (kernelGauge f) :=
  (test f).continuous.dist continuous_const

/-- The gauge takes values in the nonnegative reals. -/
theorem kernelGauge_nonneg (f : C(H, ℝ)) (g : H) : 0 ≤ kernelGauge f g := dist_nonneg

/-- The elements undetectable by a real test are exactly those of gauge zero. -/
theorem kernelGauge_eq_zero (f : C(H, ℝ)) (g : H) : kernelGauge f g = 0 ↔ g ∈ gaugeKernel f := by
  rw [kernelGauge, dist_eq_zero]
  change _ ↔ ∀ a b, f (a * g * b) = f (a*b)
  constructor
  · intro h a b
    simpa [test] using ContinuousMap.congr_fun h (a,b)
  · intro h
    ext ⟨a,b⟩
    simpa [test] using h a b

/-- The kernel of a real test is closed. -/
theorem isClosed_gaugeKernel (f : C(H, ℝ)) : IsClosed (gaugeKernel f : Set H) := by
  convert isClosed_eq (continuous_kernelGauge f) (continuous_const (y := (0 : ℝ))) using 1
  ext g
  exact (kernelGauge_eq_zero f g).symm

/-- The family of kernels separates the identity from each other group element. -/
theorem eq_one_of_mem_gaugeKernel [T2Space H] {g : H}
    (h : ∀ f : C(H, ℝ), g ∈ gaugeKernel f) : g = 1 := by
  by_contra h'
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := g)) (isClosed_singleton (x := (1 : H)))
    (disjoint_singleton.mpr h')
  have he := h f 1 1
  simp only [one_mul, mul_one] at he
  rw [hf0 rfl, hf1 rfl] at he
  exact zero_ne_one he

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
