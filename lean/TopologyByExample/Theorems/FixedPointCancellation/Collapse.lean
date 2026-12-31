/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Side
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Collapsing the contracting directions

It suffices for the index calculation that the displacement be
nonzero away from the centre. The final linear segment can end at
a constant map or an expansion on just one coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Cancellation

variable {n : ℕ} {T : Sweep.V n →ₗ[ℝ] Sweep.V n} {a t : ℝ}

theorem Contracts.remove {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {A : E →ₗ[ℝ] E} (h : Contracts A) (ht : t ∈ Icc (0 : ℝ) 1)
    {x : E} (hx : (1 - t) • A x + t • (0 : E) = x) : x = 0 := by
  rw [smul_zero, add_zero] at hx
  have h₁ := congrArg (‖·‖) hx
  rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr ht.2)] at h₁
  have h₂ := mul_le_of_le_one_left (norm_nonneg (A x)) (sub_le_self 1 ht.1)
  exact norm_le_zero_iff.mp (by linarith [h x])

/-- Retain only the expanding axis at the negative end. -/
def Side.reduced (d : Side) (n : ℕ) : D n →ₗ[ℝ] D n :=
  ((scalar (if d = .left then 2 else 0)).prodMap (0 : ℝ →ₗ[ℝ] ℝ)).prodMap 0

theorem Side.collapse (d : Side) (ha : a = 1 / 2 ∨ a = -(1 / 2)) (hc : Contracts T)
    (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) (x : D n)
    (hx : blend ((d.diagonal a).prodMap T) (d.reduced n) t x = x) : x = 0 := by
  obtain ⟨⟨s, z⟩, w⟩ := x
  have hz : (1 - t) • scalar a z + t • (0 : ℝ) = z := congrArg (fun y ↦ y.1.2) hx
  have hw : (1 - t) • T w + t • (0 : Sweep.V n) = w := congrArg Prod.snd hx
  refine Prod.ext (Prod.ext ?_ ((half_contracts ha).remove ht hz)) (hc.remove ht hw)
  change s = 0
  cases d
  · have h : (1 - t) * (2 * s) + t * (2 * s) = s := congrArg (fun y ↦ y.1.1) hx
    linarith
  · have h : (1 - t) • scalar (1 / 2) s + t • ((0 : ℝ) * s) = s :=
      congrArg (fun y ↦ y.1.1) hx
    rw [zero_mul] at h
    exact (half_contracts (Or.inl rfl)).remove ht h

end TopologyByExample.FixedPointIndex.Cancellation
