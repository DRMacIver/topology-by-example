/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.SideCharge
import Mathlib.Tactic.Linarith

/-!
# Complementary index for a single negative transverse entry

Interchanging the first two coordinates puts the expanding entry of
the complementary map on the first axis. Its other entries are below
one, so collapse them while changing the first entry to two.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.FixedPointIndex.Cancellation

open Lefschetz

variable {X : Type}

/-- A linear coordinate change conjugates the linear part of an affine germ. -/
theorem Germ.relabel {E F : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] {e : E → X} {x : E} {A : E →ₗ[ℝ] E}
    {f : X → X} (hg : Germ f e x A) (W : E ≃L[ℝ] F) :
    Germ f (e ∘ W.symm) (W x) (recoordinate W.toLinearEquiv A) := by
  have ht : Tendsto W.symm (𝓝 (W x)) (𝓝 x) := by
    simpa only [W.symm_apply_apply] using W.symm.continuous.tendsto (W x)
  filter_upwards [ht.eventually hg] with y hy
  change f (e (W.symm y)) = e (W.symm (W x + W (A (W.symm (y - W x)))))
  rw [hy, map_add, W.symm_apply_apply, W.symm_apply_apply, map_sub W.symm,
    W.symm_apply_apply]

private def negative (d : Side) : D 1 →ₗ[ℝ] D 1 :=
  (d.diagonal (-(1 / 2))).prodMap ((1 / 2 : ℝ) • LinearMap.id)

private def swapPlane : D 1 ≃L[ℝ] D 1 :=
  (ContinuousLinearEquiv.prodComm ℝ ℝ ℝ).prodCongr (ContinuousLinearEquiv.refl ℝ (Sweep.V 1))

private theorem collapse_negative (d : Side) (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1)
    (y : D 1) (h : blend (recoordinate swapPlane.toLinearEquiv (LinearMap.id - negative d))
      (Side.left.reduced 1) t y = y) : y = 0 := by
  obtain ⟨⟨u, v⟩, w⟩ := y
  have hp : 0 < 1 / 2 + t / 2 := by linarith [ht.1]
  have hn : 0 < 2 - t := by linarith [ht.2]
  refine Prod.ext (Prod.ext ?_ ?_) ?_
  · have h₁ : (1 - t) * (u - -(1 / 2) * u) + t * (2 * u) = u :=
      congrArg (fun z ↦ z.1.1) h
    have hu : (1 / 2 + t / 2) * u = 0 := by linarith
    exact (mul_eq_zero.mp hu).resolve_left hp.ne'
  · have h₂ : (1 - t) * (v - d.ratio * v) + t * 0 = v := congrArg (fun z ↦ z.1.2) h
    cases d with
    | left =>
      change (1 - t) * (v - 2 * v) + t * 0 = v at h₂
      have hv : (2 - t) * v = 0 := by linarith
      exact (mul_eq_zero.mp hv).resolve_left hn.ne'
    | right =>
      change (1 - t) * (v - 1 / 2 * v) + t * 0 = v at h₂
      have hv : (1 / 2 + t / 2) * v = 0 := by linarith
      exact (mul_eq_zero.mp hv).resolve_left hp.ne'
  funext i
  have h₃ : (1 - t) * (w i - 1 / 2 * w i) + t * 0 = w i := congrArg (fun z ↦ z.2 i) h
  have hw : (1 / 2 + t / 2) * w i = 0 := by linarith
  exact (mul_eq_zero.mp hw).resolve_left hp.ne'

/-- One negative transverse sign gives a complementary germ of index minus one. -/
theorem Germ.single_negative [MetricSpace X] [CompactSpace X] [CWComplexSpace X] (L : Index X)
    {e : D 1 → X} {x : D 1} {f : C(X, X)} {d : Side} (he : IsOpenEmbedding e)
    (hg : Germ f e x (LinearMap.id - (d.diagonal (-(1 / 2))).prodMap
      ((1 / 2 : ℝ) • (LinearMap.id : Sweep.V 1 →ₗ[ℝ] Sweep.V 1)))) :
    L.eval {e x} f = -1 := by
  have he' := he.comp swapPlane.symm.toHomeomorph.isOpenEmbedding
  obtain ⟨g, hi, hg'⟩ :=
    (hg.relabel swapPlane).charge_step L he' (collapse_negative d)
  have h := hi.trans (hg'.reduced_charge L he')
  change L.eval {e (swapPlane.symm (swapPlane x))} f = _ at h
  rw [ContinuousLinearEquiv.symm_apply_apply] at h
  exact h

end TopologyByExample.FixedPointIndex.Cancellation
