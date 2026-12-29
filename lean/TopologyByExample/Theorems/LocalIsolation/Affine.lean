/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Pole
public import TopologyByExample.Theorems.FixedPointCancellation.Cylinder
public import TopologyByExample.Theorems.FixedPointCancellation.Inverse
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Transport of affine germs

In the passage to cylinder coordinates only the height changes.
The inverse coordinate change doubles distances at most.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
variable {m : ℕ}

theorem affine_trans {F G : E m ≃ₜ E m} {x : E m} (hf : AffineAt F x)
    (hg : AffineAt G (F x)) : AffineAt (F.trans G) x := by
  obtain ⟨A, b, ha⟩ := hf
  obtain ⟨C, d, hc⟩ := hg
  refine ⟨C.comp A, C b + d, ?_⟩
  filter_upwards [ha, (F.continuous.tendsto x).eventually hc] with z hz hz'
  rw [Homeomorph.trans_apply, hz', hz, map_add, add_assoc, LinearMap.comp_apply]

theorem affine_change {F G : E m ≃ₜ E m} {x : E m} (hf : AffineAt F x)
    (he : F x = x) (hg : AffineAt G x) : AffineAt (change G F) (G x) := by
  have h₁ := hg.inverse (y := G x) rfl
  apply affine_trans h₁
  rw [G.symm_apply_apply]
  apply affine_trans hf
  rwa [he]

theorem affine_resize (x : E m) : AffineAt (resize m) x := by
  let A : E m →ₗ[ℝ] E m := (LinearMap.id (R := ℝ) (M := V m)).prodMap
    ((1 / 2 : ℝ) • LinearMap.id (R := ℝ) (M := ℝ))
  refine ⟨A, (0, 1 / 2), Eventually.of_forall fun z ↦ Prod.ext ?_ ?_⟩
  · exact (add_zero z.1).symm
  · change (z.2 + 1) / 2 = 1 / 2 * z.2 + 1 / 2
    ring

theorem close_resize {x y : E m} {ε : ℝ} (h : dist x y < ε) :
    dist ((resize m).symm x) ((resize m).symm y) < 2 * ε := by
  rw [Prod.dist_eq, max_lt_iff] at h
  rw [Prod.dist_eq, max_lt_iff]
  refine ⟨h.1.trans (by linarith [h.1, dist_nonneg (x := x.1) (y := y.1)]), ?_⟩
  change dist (2 * x.2 - 1) (2 * y.2 - 1) < _
  rw [Real.dist_eq, show 2 * x.2 - 1 - (2 * y.2 - 1) = 2 * (x.2 - y.2) by ring,
    abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2), ← Real.dist_eq]
  exact mul_lt_mul_of_pos_left h.2 (by norm_num)

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
