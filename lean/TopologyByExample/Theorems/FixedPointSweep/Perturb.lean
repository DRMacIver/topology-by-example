/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Tactic.Linarith

/-!
# Inverting an additive contraction perturbation

Adding a map of Lipschitz constant at most one half to the identity
gives a homeomorphism. The inverse has Lipschitz constant at most two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

open scoped NNReal

variable {X : Type*} [NormedAddCommGroup X] [CompleteSpace X]

theorem perturb {v : X → X} (hv : ∀ x y, dist (v x) (v y) ≤ dist x y / 2) :
    ∃ h : X ≃ₜ X, ∀ x, h x = x + v x := by
  have hl : LipschitzWith (1 / 2 : ℝ≥0) v := by
    refine LipschitzWith.of_dist_le_mul fun x y ↦ ?_
    push_cast
    linarith [hv x y]
  let f (x) := x + v x
  have hd (x y) : dist x y ≤ 2 * dist (f x) (f y) := by
    have h := dist_sub_sub_le (f x) (v x) (f y) (v y)
    simp only [f, add_sub_cancel_right] at h
    unfold f
    linarith [hv x y]
  have hi : Injective f := by
    intro x y e
    apply dist_le_zero.mp
    have h := hd x y
    rw [e, dist_self, mul_zero] at h
    exact h
  have hs : Surjective f := by
    intro y
    let g (x) := y - v x
    have hg : ContractingWith (1 / 2 : ℝ≥0) g := by
      refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun x z ↦ ?_⟩
      simpa only [g, dist_sub_left] using hl.dist_le_mul x z
    exact ⟨_, (sub_eq_iff_eq_add.mp hg.fixedPoint_isFixedPt).symm⟩
  let e := Equiv.ofBijective f ⟨hi, hs⟩
  have hc : LipschitzWith (2 : ℝ≥0) e.symm := by
    apply LipschitzWith.of_dist_le_mul
    intro x y
    have h := hd (e.symm x) (e.symm y)
    change _ ≤ 2 * dist (e _) (e _) at h
    simpa using h
  exact ⟨⟨e, continuous_id.add hl.continuous, hc.continuous⟩, fun _ ↦ rfl⟩

end TopologyByExample.FixedPointIndex.Sweep
